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

private def vertexShader : String :=
  "#version 330\n" ++
  "in vec3 vertexPosition;\n" ++
  "in vec2 vertexTexCoord;\n" ++
  "out vec2 fragTexCoord;\n" ++
  "uniform mat4 mvp;\n" ++
  "void main() {\n" ++
  "  fragTexCoord = vertexTexCoord;\n" ++
  "  gl_Position = mvp * vec4(vertexPosition, 1.0);\n" ++
  "}\n"

private def fragmentShader : String :=
  "#version 330\n" ++
  "in vec2 fragTexCoord;\n" ++
  "out vec4 finalColor;\n" ++
  "uniform float time;\n" ++
  "void main() {\n" ++
  "  float wave = 0.5 + 0.5 * sin(fragTexCoord.x * 14.0 + time * 2.0);\n" ++
  "  float glow = 0.5 + 0.5 * cos(fragTexCoord.y * 9.0 - time * 1.4);\n" ++
  "  finalColor = vec4(0.15 + 0.7 * wave, 0.35 + 0.35 * glow, 0.95, 1.0);\n" ++
  "}\n"

/-- Inline GLSL shader with a time uniform. -/
def main : IO Unit := do
  setTraceLogLevel .warning
  initWindow 960 600 "ray4lean · shader"
  setTargetFPS 60
  try
    let shader ← loadShaderFromMemory vertexShader fragmentShader
    if !isShaderValid shader then
      throw (IO.userError "shader compilation failed")
    let timeLoc := getShaderLocation shader "time"
    let frameCount ← Examples.frames 300
    for frame in [:frameCount] do
      if (← windowShouldClose) then break
      let t : Float32 := frame.toFloat32 / 60.0
      let screenW ← getScreenWidth
      let screenH ← getScreenHeight

      beginDrawing
      clearBackground (Color.rgb 10 13 22)
      beginShaderMode shader
      setShaderValueFloat shader timeLoc t
      drawRectangle 70 110 (screenW - 140) 360 Color.white
      endShaderMode
      drawRectangleLinesEx { x := 70, y := 110, width := screenW.toFloat32 - 140, height := 360 }
        1 (Color.rgba 255 255 255 40)
      drawText "shader" 30 28 30 Color.rayWhite
      drawText "inline GLSL · time uniform · shader mode" 30 68 18 (Color.rgb 150 164 190)
      drawText s!"frame {frame}" 30 (screenH - 42) 18 (Color.rgb 120 210 255)
      drawFPS (screenW - 92) (screenH - 42)
      endDrawing

    Examples.maybeScreenshot "shader-demo.png"
  finally
    closeWindow
