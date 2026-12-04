import Raylib

open Raylib

private def check (name : String) (ok : Bool) : IO Unit := do
  if ok then
    IO.println s!"ok   {name}"
  else
    throw (IO.userError s!"FAIL {name}")

def main : IO Unit := do
  -- Value types and pure math need no window or GPU context.
  let c := Color.rgba 12 34 56 78
  check "Color.toU32/fromU32 roundtrip" (Color.fromU32 c.toU32 == c)
  check "Color.withAlpha" (((Color.rgb 1 2 3).withAlpha 9).a == 9)

  let a : Vector2 := { x := 1, y := 2 }
  let b : Vector2 := { x := 3, y := 4 }
  check "Vector2.add" (a.add b == { x := 4, y := 6 })
  check "Vector2.sub" (b.sub a == { x := 2, y := 2 })
  check "Vector2.dot" (a.dot b == 11)
  check "Vector2.length" (Float32.abs (a.length - 2.236068) < 0.001)
  check "Vector2.normalize length" (Float32.abs ((a.normalize).length - 1.0) < 0.001)

  let r : Rectangle := { x := 10, y := 20, width := 30, height := 40 }
  check "Rectangle.contains inside" (r.contains { x := 20, y := 30 })
  check "Rectangle.contains outside" (!r.contains { x := 0, y := 0 })
  check "Rectangle.overlaps" (r.overlaps { x := 30, y := 40, width := 30, height := 40 })
  check "Rectangle.no overlap" (!r.overlaps { x := 50, y := 70, width := 5, height := 5 })

  check "CheckCollisionRecs overlap"
    (checkCollisionRecs { x := 0, y := 0, width := 10, height := 10 }
      { x := 5, y := 5, width := 10, height := 10 })
  check "CheckCollisionRecs separate"
    (!checkCollisionRecs { x := 0, y := 0, width := 10, height := 10 }
      { x := 20, y := 20, width := 10, height := 10 })
  check "CheckCollisionPointRec"
    (checkCollisionPointRec { x := 5, y := 5 } { x := 0, y := 0, width := 10, height := 10 })

  let hit ← getCollisionRec { x := 0, y := 0, width := 10, height := 10 }
    { x := 5, y := 5, width := 10, height := 10 }
  check "GetCollisionRec"
    (hit == { x := 5, y := 5, width := 5, height := 5 })

  let img ← genImageColor 16 16 (Color.rgb 10 20 30)
  check "Image handle is valid" (isImageValid img)
  imageDrawPixel img 0 0 (Color.rgb 255 255 255)
  imageDrawLine img 0 0 15 15 (Color.rgb 255 0 0)
  imageDrawRectangle img 4 4 8 8 (Color.rgb 0 255 0)
  imageDrawCircleV img { x := 8, y := 8 } 4 (Color.rgb 0 0 255)
  imageDrawText img "hi" 1 1 8 Color.white
  imageFlipVertical img
  imageFlipHorizontal img
  imageResize img 8 8
  imageCrop img { x := 0, y := 0, width := 4, height := 4 }
  imageColorTint img (Color.rgb 200 100 50)
  imageColorInvert img
  imageColorGrayscale img
  imageColorContrast img 1.2
  imageColorBrightness img 10
  check "Image operations keep the handle valid" (isImageValid img)
  unloadImage img

  IO.println "all ray4lean tests passed"
