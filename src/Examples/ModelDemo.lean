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

/-- Generated mesh → model, model transforms, wireframe, and bounding box. -/
def main : IO Unit := do
  setTraceLogLevel .warning
  initWindow 1000 640 "ray4lean · models"
  setTargetFPS 60
  try
    let cubeMesh ← genMeshCube 1.4 1.4 1.4
    let cubeModel ← loadModelFromMesh cubeMesh
    let sphereMesh ← genMeshSphere 0.8 16 16
    let sphereModel ← loadModelFromMesh sphereMesh
    let box ← getModelBoundingBox cubeModel
    let frameCount ← Examples.frames 300
    for frame in [:frameCount] do
      if (← windowShouldClose) then break
      let t : Float32 := frame.toFloat32 / 60.0
      let angle : Float32 := t * 35.0
      let screenW ← getScreenWidth
      let screenH ← getScreenHeight
      let camera : Camera3D :=
        { position := { x := 5.5 * Float32.cos (t * 0.3), y := 3.4, z := 5.5 * Float32.sin (t * 0.3) }
          target := { x := 0, y := 0.6, z := 0 }
          up := { y := 1 }
          fovy := 45
          projection := CameraProjection.perspective }

      beginDrawing
      clearBackground (Color.rgb 10 13 22)
      beginMode3D camera
      drawGrid 20 1.0
      drawModelEx cubeModel { x := -1.4, y := 0.7, z := 0 } { y := 1 } angle
        { x := 1, y := 1, z := 1 } Color.rayWhite
      drawModelWiresEx cubeModel { x := -1.4, y := 0.7, z := 0 } { y := 1 } angle
        { x := 1.01, y := 1.01, z := 1.01 } (Color.rgba 255 184 76 220)
      drawModel sphereModel { x := 1.2, y := 0.8 + 0.12 * Float32.sin (t * 2.0), z := 0 }
        1.0 (Color.rgb 120 210 255)
      drawBoundingBox box (Color.rgba 120 210 255 160)
      endMode3D

      drawRectangle 0 0 screenW 58 (Color.rgba 12 16 26 220)
      drawText "models" 28 16 30 Color.rayWhite
      drawText "generated mesh · transform · wireframe · bounding box" 96 25 18
        (Color.rgb 150 164 190)
      drawText s!"frame {frame}" 28 (screenH - 42) 18 (Color.rgb 120 210 255)
      drawFPS (screenW - 92) (screenH - 42)
      endDrawing

    Examples.maybeScreenshot "model-demo.png"
  finally
    closeWindow
