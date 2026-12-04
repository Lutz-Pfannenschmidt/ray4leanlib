import Raylib
namespace Examples

def envNat (name : String) (fallback : Nat) : IO Nat := do
  match ← IO.getEnv name with
  | some value => return value.toNat?.getD fallback
  | none => return fallback

def frames (fallback : Nat := 300) : IO Nat := envNat "RAY4LEAN_FRAMES" fallback

def screenshotEnabled : IO Bool := do
  match ← IO.getEnv "RAY4LEAN_SCREENSHOT" with
  | some "0" => return false
  | _ => return true

def maybeScreenshot (name : String) : IO Unit := do
  if (← screenshotEnabled) then
    Raylib.takeScreenshot name

end Examples

open Raylib

/-- CPU image manipulation, GPU textures, and an offscreen render texture. -/
def main : IO Unit := do
  setTraceLogLevel .warning
  initWindow 960 600 "ray4lean · textures"
  setTargetFPS 60

  let image ← genImageChecked 256 256 16 16 (Color.rgb 32 38 56) (Color.rgb 44 54 78)
  imageDrawRectangle image 0 0 256 32 (Color.rgb 255 184 76)
  imageDrawRectangle image 0 224 256 32 (Color.rgb 120 210 255)
  imageDrawCircleV image { x := 128, y := 128 } 54 (Color.rgb 230 80 90)
  imageDrawText image "CPU IMAGE" 34 116 20 Color.rayWhite
  let _ ← exportImage image "generated-checker.png"
  let texture ← loadTextureFromImage image
  unloadImage image

  let target ← loadRenderTexture 420 300
  beginTextureMode target
  clearBackground (Color.rgb 18 22 34)
  for i in [:18] do
    let f := i.toFloat32 / 18.0
    drawRectangle 0 (i.toInt32 * 17) 420 17
      (Color.rgb (20 + 30 * f).toInt32.toNatClampNeg.toUInt8 (30 + 60 * f).toInt32.toNatClampNeg.toUInt8 (60 + 110 * f).toInt32.toNatClampNeg.toUInt8)
  drawCircleV { x := 210, y := 150 } 82 (Color.rgb 255 184 76)
  drawCircleV { x := 210, y := 150 } 58 (Color.rgb 255 226 140)
  drawText "RENDER TEXTURE" 112 142 18 (Color.rgb 30 38 56)
  endTextureMode
  let targetTexture ← getRenderTextureTexture target

  try
    let frameCount ← Examples.frames 300
    for frame in [:frameCount] do
      if (← windowShouldClose) then break
      let t : Float32 := frame.toFloat32 / 60.0
      let screenW ← getScreenWidth
      let screenH ← getScreenHeight
      beginDrawing
      clearBackground (Color.rgb 12 15 24)

      drawText "textures" 36 28 30 Color.rayWhite
      drawText "generated image → GPU texture" 36 68 18 (Color.rgb 150 164 190)
      drawTextureEx texture { x := 48, y := 108 } 0 1.0 Color.white
      drawRectangleLinesEx { x := 48, y := 108, width := 256, height := 256 } 1
        (Color.rgba 120 210 255 90)

      drawText "offscreen render target" 380 68 18 (Color.rgb 150 164 190)
      drawTextureRec targetTexture { x := 0, y := 0, width := 420, height := -300 }
        { x := 380, y := 108 } Color.white
      drawRectangleLinesEx { x := 380, y := 108, width := 420, height := 300 } 1
        (Color.rgba 255 184 76 90)

      drawText "rotated GPU texture" 36 410 18 (Color.rgb 150 164 190)
      drawTexturePro texture
        { x := 0, y := 0, width := 256, height := 256 }
        { x := 92, y := 450, width := 128, height := 128 }
        { x := 64, y := 64 } (t * 22.0) (Color.rgba 255 255 255 235)

      drawText "image export: generated-checker.png" 320 520 18 (Color.rgb 130 145 170)
      drawText s!"frame {frame}" 320 548 18 (Color.rgb 120 210 255)
      drawFPS (screenW - 92) (screenH - 42)
      endDrawing

    Examples.maybeScreenshot "texture-demo.png"
  finally
    unloadTexture texture
    unloadTexture targetTexture
    unloadRenderTexture target
    closeWindow
