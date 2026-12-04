import Raylib

namespace Examples

def envNat (name : String) (fallback : Nat) : IO Nat := do
  match ← IO.getEnv name with
  | some value => return value.toNat?.getD fallback
  | none => return fallback

def frames (fallback : Nat := 360) : IO Nat := envNat "RAY4LEAN_FRAMES" fallback

def screenshotEnabled : IO Bool := do
  match ← IO.getEnv "RAY4LEAN_SCREENSHOT" with
  | some "0" => return false
  | _ => return true

def maybeScreenshot (name : String) : IO Unit := do
  if (← screenshotEnabled) then
    Raylib.takeScreenshot name

end Examples

open Raylib

/-- Load and stream the generated `assets/tone.wav` with a progress display. -/
def main : IO Unit := do
  setTraceLogLevel .warning
  initWindow 900 520 "ray4lean · music"
  setTargetFPS 60
  initAudioDevice
  try
    let ready ← isAudioDeviceReady
    let mut music : Option Music := none
    if ready then
      let m ← loadMusicStream "assets/tone.wav"
      playMusicStream m
      setMusicVolume m 0.7
      music := some m

    let frameCount ← Examples.frames 360
    for frame in [:frameCount] do
      if (← windowShouldClose) then break
      let t : Float32 := frame.toFloat32 / 60.0
      let screenW ← getScreenWidth
      let screenH ← getScreenHeight
      if let some m := music then
        updateMusicStream m

      beginDrawing
      clearBackground (Color.rgb 11 14 23)
      drawText "music" 30 26 30 Color.rayWhite
      drawText "streamed WAV · seek · volume · progress" 30 66 18 (Color.rgb 150 164 190)

      if ready then
        let m := music.getD default
        let length := getMusicTimeLength m
        let played := getMusicTimePlayed m
        let progress := if length <= 0 then 0 else played / length
        for i in [:56] do
          let x := i.toFloat32 / 56.0
          let y := 0.5 + 0.32 * Float32.sin (x * 22.0 + t * 4.0) * (0.5 + 0.5 * progress)
          drawLine (40 + i.toInt32 * 14) 260 (40 + i.toInt32 * 14) (260 + (y * 120).toInt32)
            (Color.rgb 120 210 255)
        drawRectangle 40 408 820 14 (Color.rgba 120 210 255 45)
        drawRectangle 40 408 (progress * 820).toInt32 14 (Color.rgb 255 184 76)
        drawText s!"{played.toInt32}s / {length.toInt32}s" 40 438 18 (Color.rgb 170 182 204)
        drawText "playing" 700 438 18 (if isMusicStreamPlaying m then Color.green else Color.orange)
      else
        drawText "no audio device available" 30 240 22 Color.orange

      drawText s!"frame {frame}" 30 (screenH - 42) 18 (Color.rgb 120 210 255)
      drawFPS (screenW - 92) (screenH - 42)
      endDrawing

    Examples.maybeScreenshot "music-demo.png"

    if let some m := music then
      unloadMusicStream m
  finally
    closeAudioDevice
    closeWindow
