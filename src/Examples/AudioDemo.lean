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

/-- Generate a sine tone in memory, play it, and draw a small waveform. -/
def main : IO Unit := do
  setTraceLogLevel .warning
  initWindow 860 500 "ray4lean · audio"
  setTargetFPS 60
  initAudioDevice
  try
    let ready ← isAudioDeviceReady
    let mut sound : Option Sound := none
    if ready then
      let wave ← makeToneWave 440.0 30.0
      let s ← loadSoundFromWave wave
      unloadWave wave
      setSoundVolume s 0.35
      playSound s
      sound := some s

    let frameCount ← Examples.frames 360
    for frame in [:frameCount] do
      if (← windowShouldClose) then break
      let t : Float32 := frame.toFloat32 / 60.0
      let screenW ← getScreenWidth
      let screenH ← getScreenHeight
      beginDrawing
      clearBackground (Color.rgb 12 15 24)
      drawText "audio" 30 24 30 Color.rayWhite
      drawText "in-memory sine wave · 440 Hz" 30 64 18 (Color.rgb 150 164 190)

      if ready then
        for i in [:72] do
          let x := i.toFloat32 / 72.0
          let y := 0.5 + 0.32 * Float32.sin (x * 18.0 + t * 8.0)
          drawLine (30 + i.toInt32 * 11) 260 (30 + i.toInt32 * 11) (260 + (y * 140).toInt32) (Color.rgb 120 210 255)
        drawText "playing" 30 430 20 (if (sound.map isSoundPlaying).getD false then Color.green else Color.orange)
      else
        drawText "no audio device available" 30 220 22 Color.orange

      drawText s!"frame {frame}" 30 460 18 (Color.rgb 120 210 255)
      drawFPS (screenW - 92) (screenH - 42)
      endDrawing

    Examples.maybeScreenshot "audio-demo.png"

    if let some s := sound then
      unloadSound s
  finally
    closeAudioDevice
    closeWindow
