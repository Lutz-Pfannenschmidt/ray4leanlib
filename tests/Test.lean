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

  -- Matrix / quaternion math
  let m := Matrix.translate 3 4 5
  check "Matrix.translate" ((m.m12, m.m13, m.m14) == (3, 4, 5))
  check "Matrix.identity multiply" (Matrix.multiply Matrix.identity m == m)
  check "Matrix.transpose" ((Matrix.transpose m).m3 == 3 && (Matrix.transpose m).m11 == 5)
  check "Matrix.trace" (Matrix.trace Matrix.identity == 4)
  let rot := Matrix.rotate { x := 0, y := 0, z := 1 } (3.14159265 / 2)
  let rp := Vector3.transform { x := 1, y := 0, z := 0 } rot
  check "Matrix.rotate/Vector3.transform"
    (Float32.abs rp.x < 0.001 && Float32.abs (rp.y - 1) < 0.001 && Float32.abs rp.z < 0.001)
  let q := Quaternion.fromAxisAngle { x := 0, y := 0, z := 1 } (3.14159265 / 2)
  let qp := Quaternion.transform q { x := 1, y := 0, z := 0 }
  check "Quaternion.transform"
    (Float32.abs qp.x < 0.001 && Float32.abs (qp.y - 1) < 0.001 && Float32.abs qp.z < 0.001)
  check "Quaternion.normalize length"
    (Float32.abs ((Quaternion.scale q 3).normalize.length - 1) < 0.001)

  -- Camera and ray/box collision math
  check "checkCollisionBoxes"
    (checkCollisionBoxes { min := { x := 0, y := 0, z := 0 }, max := { x := 2, y := 2, z := 2 } }
      { min := { x := 1, y := 1, z := 1 }, max := { x := 3, y := 3, z := 3 } })
  check "checkCollisionBoxes separate"
    (!checkCollisionBoxes { min := { x := 0, y := 0, z := 0 }, max := { x := 1, y := 1, z := 1 } }
      { min := { x := 4, y := 4, z := 4 }, max := { x := 5, y := 5, z := 5 } })
  check "checkCollisionBoxSphere"
    (checkCollisionBoxSphere { min := { x := 0, y := 0, z := 0 }, max := { x := 2, y := 2, z := 2 } }
      { x := 1, y := 1, z := 1 } 0.5)
  let hitBox ← getRayCollisionBox
    { position := { x := -2, y := 1, z := 1 }, direction := { x := 1, y := 0, z := 0 } }
    { min := { x := 0, y := 0, z := 0 }, max := { x := 2, y := 2, z := 2 } }
  check "getRayCollisionBox" (hitBox.hit && Float32.abs (hitBox.distance - 2) < 0.001)
  let hitSphere ← getRayCollisionSphere
    { position := { x := -2, y := 0, z := 0 }, direction := { x := 1, y := 0, z := 0 } }
    { x := 0, y := 0, z := 0 } 1
  check "getRayCollisionSphere" (hitSphere.hit && Float32.abs (hitSphere.distance - 1) < 0.001)

  -- Error-safe loaders
  let missingImage ← loadImage? "ray4lean-file-that-does-not-exist.png"
  check "loadImage? missing" missingImage.isNone
  let missingModel ← loadModel? "ray4lean-file-that-does-not-exist.obj"
  check "loadModel? missing" missingModel.isNone

  IO.println "all ray4lean tests passed"
