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

/-- Keyboard and mouse input with a small live readout. -/
def main : IO Unit := do
  setTraceLogLevel .warning
  initWindow 820 520 "ray4lean · input"
  setTargetFPS 60
  try
    let frameCount ← Examples.frames 600
    for frame in [:frameCount] do
      if (← windowShouldClose) then break
      let mouse ← getMousePosition
      let wheel ← getMouseWheelMove
      let pressed ← getKeyPressed
      let ch ← getCharPressed
      let screenW ← getScreenWidth
      let screenH ← getScreenHeight

      beginDrawing
      clearBackground (Color.rgb 15 18 28)
      drawRectangle 0 0 screenW 54 (Color.rgb 24 29 44)
      drawText "input" 24 16 26 Color.rayWhite
      drawText "move the mouse · click · type · scroll" 112 20 18 (Color.rgb 150 164 190)

      drawText "MOUSE" 36 92 16 (Color.rgb 120 210 255)
      drawText s!"x {mouse.x.toInt32}   y {mouse.y.toInt32}" 36 116 22 Color.rayWhite
      drawText s!"wheel {wheel}" 36 146 18 (Color.rgb 180 192 214)
      drawText (if isMouseButtonDown .left then "left down" else "left up") 36 174 18
        (if isMouseButtonDown .left then Color.green else (Color.rgb 130 145 170))
      drawText (if isMouseButtonDown .right then "right down" else "right up") 36 198 18
        (if isMouseButtonDown .right then Color.orange else (Color.rgb 130 145 170))

      drawText "KEYBOARD" 420 92 16 (Color.rgb 120 210 255)
      drawText (if isKeyDown .space then "space down" else "space up") 420 116 18
        (if isKeyDown .space then Color.green else (Color.rgb 130 145 170))
      drawText (if isKeyDown .leftShift then "shift down" else "shift up") 420 140 18
        (if isKeyDown .leftShift then Color.green else (Color.rgb 130 145 170))
      drawText (if isKeyDown .a then "A down" else "A up") 420 164 18
        (if isKeyDown .a then Color.green else (Color.rgb 130 145 170))
      drawText s!"last key {pressed}" 420 188 18 (Color.rgb 180 192 214)
      drawText s!"char {ch}" 420 212 18 (Color.rgb 180 192 214)

      -- Crosshair follows the mouse.
      drawCircleV mouse 12 (Color.rgba 120 210 255 70)
      drawCircleV mouse 4 Color.rayWhite
      drawLine (mouse.x.toInt32 - 20) mouse.y.toInt32 (mouse.x.toInt32 + 20) mouse.y.toInt32
        (Color.rgba 120 210 255 120)
      drawLine mouse.x.toInt32 (mouse.y.toInt32 - 20) mouse.x.toInt32 (mouse.y.toInt32 + 20)
        (Color.rgba 120 210 255 120)

      drawRectangleRounded { x := 24, y := 300, width := 360, height := 170 } 0.08 8
        (Color.rgba 9 12 20 200)
      drawText "Try the arrow keys, space, shift and A." 44 324 18 (Color.rgb 170 182 204)
      drawText "Press Escape or close the window to exit." 44 352 18 (Color.rgb 130 145 170)
      drawText s!"frame {frame}" 44 392 18 (Color.rgb 120 210 255)
      drawFPS (screenW - 92) (screenH - 42)
      endDrawing

    Examples.maybeScreenshot "input-demo.png"
  finally
    closeWindow
