import Raylib.Raw
import Raylib.Types

/-! # Audio device, waves, sounds and music -/
namespace Raylib

def initAudioDevice : IO Unit := initAudioDeviceRaw
def closeAudioDevice : IO Unit := closeAudioDeviceRaw
def isAudioDeviceReady : IO Bool := isAudioDeviceReadyRaw
def setMasterVolume (volume : Float32) : IO Unit := setMasterVolumeRaw volume

/-- Create a mono sine-wave `Wave` in memory. -/
def makeToneWave (frequency duration : Float32) (sampleRate : UInt32 := 44100) : IO Wave := do
  return { ptr := ← makeToneWaveRaw frequency duration sampleRate }

def loadWave (fileName : String) : IO Wave := do
  return { ptr := ← loadWaveRaw fileName }

def unloadWave (wave : Wave) : IO Unit := unloadWaveRaw wave.ptr

def loadSound (fileName : String) : IO Sound := do
  return { ptr := ← loadSoundRaw fileName }

/-- Load a sound, returning `none` if raylib reports it invalid. -/
def loadSound? (fileName : String) : IO (Option Sound) := do
  let sound ← loadSound fileName
  if isSoundValidRaw sound.ptr then
    return some sound
  else
    unloadSoundRaw sound.ptr
    return none

/-- Run `body` with a valid sound and always unload it. -/
def withSound {α : Type} (fileName : String) (body : Sound → IO α) : IO (Option α) := do
  match ← loadSound? fileName with
  | none => return none
  | some sound =>
    try
      return some (← body sound)
    finally
      unloadSoundRaw sound.ptr

def loadSoundFromWave (wave : Wave) : IO Sound := do
  return { ptr := ← loadSoundFromWaveRaw wave.ptr }

def isSoundValid (sound : Sound) : Bool := isSoundValidRaw sound.ptr
def unloadSound (sound : Sound) : IO Unit := unloadSoundRaw sound.ptr
def playSound (sound : Sound) : IO Unit := playSoundRaw sound.ptr
def stopSound (sound : Sound) : IO Unit := stopSoundRaw sound.ptr
def pauseSound (sound : Sound) : IO Unit := pauseSoundRaw sound.ptr
def resumeSound (sound : Sound) : IO Unit := resumeSoundRaw sound.ptr
def isSoundPlaying (sound : Sound) : Bool := isSoundPlayingRaw sound.ptr
def setSoundVolume (sound : Sound) (volume : Float32) : IO Unit :=
  setSoundVolumeRaw sound.ptr volume
def setSoundPitch (sound : Sound) (pitch : Float32) : IO Unit :=
  setSoundPitchRaw sound.ptr pitch
def setSoundPan (sound : Sound) (pan : Float32) : IO Unit :=
  setSoundPanRaw sound.ptr pan

def loadMusicStream (fileName : String) : IO Music := do
  return { ptr := ← loadMusicStreamRaw fileName }

/-- Load a music stream and always unload it afterwards. -/
def withMusic {α : Type} (fileName : String) (body : Music → IO α) : IO α := do
  let music ← loadMusicStream fileName
  try
    body music
  finally
    unloadMusicStreamRaw music.ptr

def unloadMusicStream (music : Music) : IO Unit := unloadMusicStreamRaw music.ptr
def playMusicStream (music : Music) : IO Unit := playMusicStreamRaw music.ptr
def updateMusicStream (music : Music) : IO Unit := updateMusicStreamRaw music.ptr
def stopMusicStream (music : Music) : IO Unit := stopMusicStreamRaw music.ptr
def pauseMusicStream (music : Music) : IO Unit := pauseMusicStreamRaw music.ptr
def resumeMusicStream (music : Music) : IO Unit := resumeMusicStreamRaw music.ptr
def isMusicStreamPlaying (music : Music) : Bool := isMusicStreamPlayingRaw music.ptr
def setMusicVolume (music : Music) (volume : Float32) : IO Unit :=
  setMusicVolumeRaw music.ptr volume
def setMusicPitch (music : Music) (pitch : Float32) : IO Unit :=
  setMusicPitchRaw music.ptr pitch
def setMusicPan (music : Music) (pan : Float32) : IO Unit :=
  setMusicPanRaw music.ptr pan
def getMusicTimeLength (music : Music) : Float32 := getMusicTimeLengthRaw music.ptr
def getMusicTimePlayed (music : Music) : Float32 := getMusicTimePlayedRaw music.ptr

end Raylib
