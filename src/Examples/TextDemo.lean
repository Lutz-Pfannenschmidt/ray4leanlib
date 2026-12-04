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

/-- Default font, measured text, and rotated `drawTextPro` output. -/
def main : IO Unit := do
  setTraceLogLevel .warning
  initWindow 960 560 "ray4lean · fonts & text"
  setTargetFPS 60
  try
    let font ← getFontDefault
    let title := "Fonts & text"
    let titleSize ← measureTextEx font title 52 1.0
    let frameCount ← Examples.frames 300
    for frame in [:frameCount] do
      if (← windowShouldClose) then break
      let t : Float32 := frame.toFloat32 / 60.0
      let screenW ← getScreenWidth
      let screenH ← getScreenHeight

      beginDrawing
      clearBackground (Color.rgb 13 16 25)

      drawText "default raylib font" 36 34 18 (Color.rgb 120 210 255)
      drawTextEx font title { x := 36, y := 74 } 52 1.0 Color.rayWhite
      drawRectangle 36 142 320 2 (Color.rgba 120 210 255 120)
      drawTextEx font "drawTextEx: measured, spaced, tinted." { x := 36, y := 168 }
        24 1.5 (Color.rgb 170 182 204)
      drawTextEx font s!"measured width: {titleSize.x.toInt32}px" { x := 36, y := 208 }
        20 1.0 (Color.rgb 130 145 170)

      drawTextPro font "rotated text" { x := screenW.toFloat32 * 0.62, y := 196 }
        { x := 120, y := 20 } (Float32.sin (t * 0.7) * 10.0) 38 1.0
        (Color.rgb 255 184 76)

      drawText "plain DrawText still uses the default font." 36 276 20
        (Color.rgb 180 192 214)
      drawText "Use measureTextEx for layout; drawTextEx for spacing/tint." 36 308 20
        (Color.rgb 130 145 170)
      drawText s!"frame {frame}" 36 (screenH - 42) 18 (Color.rgb 120 210 255)
      drawFPS (screenW - 92) (screenH - 42)
      endDrawing

    Examples.maybeScreenshot "text-demo.png"
  finally
    closeWindow
