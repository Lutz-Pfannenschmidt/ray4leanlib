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

/--
A compact tour of raylib's 2D drawing: gradients, shapes, text, timing, and a
screenshot.  Set `RAY4LEAN_FRAMES` to change the run length.
-/
def main : IO Unit := do
  setTraceLogLevel .warning
  initWindow 960 540 "ray4lean · basic window"
  setTargetFPS 60
  try
    let frameCount ← Examples.frames 300
    for frame in [:frameCount] do
      if (← windowShouldClose) then break
      let t : Float32 := frame.toFloat32 / 60.0
      let screenW ← getScreenWidth
      let screenH ← getScreenHeight
      let fps ← getFPS
      let w := screenW.toFloat32
      let h := screenH.toFloat32

      beginDrawing
      clearBackground (Color.rgb 14 17 26)

      -- A soft vertical gradient built from strips.
      for band in [:36] do
        let f := band.toFloat32 / 36.0
        let r := (18.0 + 20.0 * f).toInt32.toNatClampNeg.toUInt8
        let g := (22.0 + 36.0 * f).toInt32.toNatClampNeg.toUInt8
        let b := (38.0 + 72.0 * f).toInt32.toNatClampNeg.toUInt8
        let bandH : Int32 := screenH / 36
        drawRectangle 0 (band.toInt32 * bandH) screenW (bandH + 1)
          (Color.rgb r g b)

      -- Foreground panel.
      drawRectangleRounded { x := 48, y := 48, width := w - 96, height := h - 96 }
        0.04 12 (Color.rgba 9 12 20 190)
      drawRectangleRoundedLines { x := 48, y := 48, width := w - 96, height := h - 96 }
        0.04 12 1.5 (Color.rgba 120 210 255 90)

      -- A pulsing sun and orbiting dots.
      let cx := w * 0.5
      let cy := h * 0.46
      let pulse := 1.0 + 0.10 * Float32.sin (t * 2.2)
      drawCircleV { x := cx, y := cy } (86.0 * pulse) (Color.rgb 255 184 76)
      drawCircleV { x := cx, y := cy } (62.0 * pulse) (Color.rgb 255 226 140)
      for i in [:12] do
        let a : Float32 := t * 0.8 + i.toFloat32 * 0.5235988
        let rr : Float32 := 132.0 + 8.0 * Float32.sin (t * 1.7 + i.toFloat32)
        drawCircleV { x := cx + rr * Float32.cos a, y := cy + rr * Float32.sin a }
          9 (Color.rgb 120 210 255)

      drawText "ray4lean" 84 82 44 Color.rayWhite
      drawText "Lean 4 + raylib 6.2" 86 134 22 (Color.rgb 120 210 255)
      drawText "2D shapes · text · timing · screenshots" 86 170 18 (Color.rgb 170 182 204)
      drawText s!"frame {frame}" 86 (screenH - 98) 18 (Color.rgb 130 145 170)
      drawText s!"{fps} FPS" 86 (screenH - 72) 18 (Color.rgb 130 145 170)
      drawText "SDL2 / Wayland" (screenW - 190) (screenH - 72) 18
        (Color.rgb 130 145 170)
      drawFPS (screenW - 92) (screenH - 42)
      endDrawing

    Examples.maybeScreenshot "basic-window.png"
  finally
    closeWindow
