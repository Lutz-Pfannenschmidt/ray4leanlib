import Raylib.Raw
import Raylib.Types

/-!
# Window, frame and timing API

A small, idiomatic wrapper over raylib's core module.  All drawing calls must be
made between `beginDrawing` and `endDrawing`.
-/
namespace Raylib

/-- Initialise a raylib window and its OpenGL context. -/
def initWindow (width height : Int32) (title : String) : IO Unit :=
  initWindowRaw width height title

/-- Close the window and unload its OpenGL context. -/
def closeWindow : IO Unit := closeWindowRaw

/-- True when the user asked to close the window (or pressed the exit key). -/
def windowShouldClose : IO Bool := windowShouldCloseRaw

/-- Set the target frame rate.  Use `0` to run as fast as possible. -/
def setTargetFPS (fps : Int32) : IO Unit := setTargetFPSRaw fps

/-- Current frames per second, as measured by raylib. -/
def getFPS : IO Int32 := getFPSRaw

/-- Time in seconds for the last frame. -/
def getFrameTime : IO Float32 := getFrameTimeRaw

/-- Time in seconds since `initWindow`. -/
def getTime : IO Float := getTimeRaw

/-- Begin drawing the current frame. -/
def beginDrawing : IO Unit := beginDrawingRaw

/-- End drawing and swap the frame buffers. -/
def endDrawing : IO Unit := endDrawingRaw

/-- Clear the current render target with `color`. -/
def clearBackground (color : Color) : IO Unit := clearBackgroundRaw color.toU32

/-- Save the current framebuffer to `fileName`.

raylib resolves relative paths against the executable's directory, so this binding
does the same and documents the behaviour instead of hiding it.
-/
def takeScreenshot (fileName : String) : IO Unit := takeScreenshotRaw fileName

def setWindowTitle (title : String) : IO Unit := setWindowTitleRaw title
def setWindowSize (width height : Int32) : IO Unit := setWindowSizeRaw width height
def setWindowPosition (x y : Int32) : IO Unit := setWindowPositionRaw x y
def setWindowState (flags : ConfigFlags) : IO Unit := setWindowStateRaw flags
def setConfigFlags (flags : ConfigFlags) : IO Unit := setConfigFlagsRaw flags
def isWindowReady : IO Bool := isWindowReadyRaw
def isWindowFullscreen : IO Bool := isWindowFullscreenRaw
def isWindowHidden : IO Bool := isWindowHiddenRaw
def isWindowMinimized : IO Bool := isWindowMinimizedRaw
def isWindowMaximized : IO Bool := isWindowMaximizedRaw
def isWindowFocused : IO Bool := isWindowFocusedRaw
def isWindowResized : IO Bool := isWindowResizedRaw
def toggleFullscreen : IO Unit := toggleFullscreenRaw
def maximizeWindow : IO Unit := maximizeWindowRaw
def minimizeWindow : IO Unit := minimizeWindowRaw
def restoreWindow : IO Unit := restoreWindowRaw
def setWindowOpacity (opacity : Float32) : IO Unit := setWindowOpacityRaw opacity
def getScreenWidth : IO Int32 := getScreenWidthRaw
def getScreenHeight : IO Int32 := getScreenHeightRaw
def getRenderWidth : IO Int32 := getRenderWidthRaw
def getRenderHeight : IO Int32 := getRenderHeightRaw
def getMonitorCount : IO Int32 := getMonitorCountRaw
def getMonitorWidth (monitor : Int32) : IO Int32 := getMonitorWidthRaw monitor
def getMonitorHeight (monitor : Int32) : IO Int32 := getMonitorHeightRaw monitor
def getMonitorRefreshRate (monitor : Int32) : IO Int32 := getMonitorRefreshRateRaw monitor
def setTraceLogLevel (level : TraceLogLevel) : IO Unit := setTraceLogLevelRaw level
def setExitKey (key : Key) : IO Unit := setExitKeyRaw key

/-- Run `body` with an initialised window and always close it afterwards. -/
def withWindow {α : Type} (width height : Int32) (title : String) (body : IO α) : IO α := do
  initWindow width height title
  try
    body
  finally
    closeWindow

/-! ## Window, monitor, clipboard and random extras -/

private def readU32 (bytes : ByteArray) (offset : Nat) : UInt32 :=
  (bytes.get! offset).toUInt32 |||
  ((bytes.get! (offset + 1)).toUInt32 <<< 8) |||
  ((bytes.get! (offset + 2)).toUInt32 <<< 16) |||
  ((bytes.get! (offset + 3)).toUInt32 <<< 24)

private def readF32 (bytes : ByteArray) (offset : Nat) : Float32 :=
  Float32.ofBits (readU32 bytes offset)

private def vec2OfBytes (bytes : ByteArray) : Vector2 :=
  if bytes.size < 8 then {} else
  { x := readF32 bytes 0, y := readF32 bytes 4 }

private def stringOfBytes (bytes : ByteArray) : String :=
  String.fromUTF8! bytes

def getWindowPosition : IO Vector2 := do
  return vec2OfBytes (← getWindowPositionRaw)

def getCurrentMonitor : IO Int32 := getCurrentMonitorRaw
def getMonitorPosition (monitor : Int32) : IO Vector2 := do
  return vec2OfBytes (← getMonitorPositionRaw monitor)
def getMonitorPhysicalWidth (monitor : Int32) : IO Int32 := getMonitorPhysicalWidthRaw monitor
def getMonitorPhysicalHeight (monitor : Int32) : IO Int32 := getMonitorPhysicalHeightRaw monitor
def getMonitorName (monitor : Int32) : IO String := do
  return stringOfBytes (← getMonitorNameRaw monitor)

def setWindowMinSize (width height : Int32) : IO Unit := setWindowMinSizeRaw width height
def setWindowMaxSize (width height : Int32) : IO Unit := setWindowMaxSizeRaw width height
def setWindowFocused : IO Unit := setWindowFocusedRaw
def clearWindowState (flags : ConfigFlags) : IO Unit := clearWindowStateRaw flags
def isWindowState (flags : ConfigFlags) : Bool := isWindowStateRaw flags
def setWindowIcon (image : Image) : IO Unit := setWindowIconRaw image.ptr

def getClipboardText : IO String := do
  return stringOfBytes (← getClipboardTextRaw)
def setClipboardText (text : String) : IO Unit := setClipboardTextRaw text
def getClipboardImage : IO Image := do
  return { ptr := ← getClipboardImageRaw }

def setRandomSeed (seed : UInt32) : IO Unit := setRandomSeedRaw seed
def getRandomValue (min max : Int32) : Int32 := getRandomValueRaw min max
def openURL (url : String) : IO Unit := openURLRaw url
def getApplicationDirectory : IO String := do
  return stringOfBytes (← getApplicationDirectoryRaw)
def isFileDropped : IO Bool := isFileDroppedRaw

end Raylib
