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

/-- A small 3D scene with an orbiting camera and raylib primitives. -/
def main : IO Unit := do
  setTraceLogLevel .warning
  initWindow 1000 640 "ray4lean · 3D"
  setTargetFPS 60
  try
    let frameCount ← Examples.frames 360
    for frame in [:frameCount] do
      if (← windowShouldClose) then break
      let t : Float32 := frame.toFloat32 / 60.0
      let angle : Float32 := t * 0.35
      let screenW ← getScreenWidth
      let screenH ← getScreenHeight
      let camera : Camera3D :=
        { position := { x := 8.0 * Float32.cos angle, y := 5.2, z := 8.0 * Float32.sin angle }
          target := { x := 0, y := 0.7, z := 0 }
          up := { y := 1 }
          fovy := 45
          projection := CameraProjection.perspective }

      beginDrawing
      clearBackground (Color.rgb 10 13 22)
      beginMode3D camera
      drawGrid 24 1.0
      drawCube { x := 0, y := 0.5, z := 0 } 1.4 1.4 1.4 (Color.rgb 255 184 76)
      drawCubeWires { x := 0, y := 0.5, z := 0 } 1.4 1.4 1.4 (Color.rgb 255 226 140)
      drawSphereEx { x := -2.4, y := 0.8 + 0.15 * Float32.sin (t * 2.0), z := 0.6 }
        0.7 16 16 (Color.rgb 120 210 255)
      drawCylinderEx { x := 2.4, y := 0, z := -0.6 } { x := 2.4, y := 1.8, z := -0.6 }
        0.55 0.55 20 (Color.rgb 230 80 90)
      drawCylinderWiresEx { x := 2.4, y := 0, z := -0.6 } { x := 2.4, y := 1.8, z := -0.6 }
        0.55 0.55 20 (Color.rgb 255 170 170)
      drawLine3D { x := -4, y := 0.02, z := 3 } { x := 4, y := 0.02, z := 3 }
        (Color.rgb 70 90 130)
      drawLine3D { x := 0, y := 0.02, z := -4 } { x := 0, y := 0.02, z := 4 }
        (Color.rgb 70 90 130)
      endMode3D

      drawRectangle 0 0 screenW 58 (Color.rgba 12 16 26 220)
      drawText "3D" 28 16 30 Color.rayWhite
      drawText "perspective camera · grid · cube · sphere · cylinder" 82 24 18
        (Color.rgb 150 164 190)
      drawText s!"frame {frame}" 28 (screenH - 42) 18 (Color.rgb 120 210 255)
      drawFPS (screenW - 92) (screenH - 42)
      endDrawing

    Examples.maybeScreenshot "three-d.png"
  finally
    closeWindow
