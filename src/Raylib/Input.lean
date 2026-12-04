import Raylib.Raw
import Raylib.Types

/-! # Keyboard, mouse and cursor input -/
namespace Raylib

def isKeyDown (key : Key) : Bool := isKeyDownRaw key
def isKeyPressed (key : Key) : Bool := isKeyPressedRaw key
def isKeyPressedRepeat (key : Key) : Bool := isKeyPressedRepeatRaw key
def isKeyReleased (key : Key) : Bool := isKeyReleasedRaw key
def isKeyUp (key : Key) : Bool := isKeyUpRaw key
/-- Key code of the next key pressed in the current frame, or `Key.nullKey`. -/
def getKeyPressed : IO Key := getKeyPressedRaw
/-- Unicode codepoint of the next character pressed in the current frame. -/
def getCharPressed : IO UInt32 := getCharPressedRaw

def isMouseButtonDown (button : MouseButton) : Bool := isMouseButtonDownRaw button
def isMouseButtonPressed (button : MouseButton) : Bool := isMouseButtonPressedRaw button
def isMouseButtonReleased (button : MouseButton) : Bool := isMouseButtonReleasedRaw button
def isMouseButtonUp (button : MouseButton) : Bool := isMouseButtonUpRaw button
def getMouseX : IO Int32 := getMouseXRaw
def getMouseY : IO Int32 := getMouseYRaw
def getMousePosition : IO Vector2 := do
  let x ← getMouseX
  let y ← getMouseY
  return { x := x.toFloat32, y := y.toFloat32 }
def getMouseWheelMove : IO Float32 := getMouseWheelMoveRaw
def setMousePosition (x y : Int32) : IO Unit := setMousePositionRaw x y
def setMouseCursor (cursor : Int32) : IO Unit := setMouseCursorRaw cursor
def showCursor : IO Unit := showCursorRaw
def hideCursor : IO Unit := hideCursorRaw
def isCursorHidden : IO Bool := isCursorHiddenRaw

/-! ## Gamepad -/

def isGamepadAvailable (gamepad : Int32) : Bool := isGamepadAvailableRaw gamepad
def isGamepadButtonDown (gamepad : Int32) (button : GamepadButton) : Bool :=
  isGamepadButtonDownRaw gamepad button
def isGamepadButtonPressed (gamepad : Int32) (button : GamepadButton) : Bool :=
  isGamepadButtonPressedRaw gamepad button
def isGamepadButtonReleased (gamepad : Int32) (button : GamepadButton) : Bool :=
  isGamepadButtonReleasedRaw gamepad button
def isGamepadButtonUp (gamepad : Int32) (button : GamepadButton) : Bool :=
  isGamepadButtonUpRaw gamepad button
def getGamepadButtonPressed : Int32 := getGamepadButtonPressedRaw ()
def getGamepadAxisCount (gamepad : Int32) : Int32 := getGamepadAxisCountRaw gamepad
def getGamepadAxisMovement (gamepad : Int32) (axis : GamepadAxis) : Float32 :=
  getGamepadAxisMovementRaw gamepad axis
def setGamepadMappings (mappings : String) : Int32 := setGamepadMappingsRaw mappings
def getGamepadName (gamepad : Int32) : IO String := do
  return String.fromUTF8! (← getGamepadNameRaw gamepad)
def getKeyName (key : Key) : IO String := do
  return String.fromUTF8! (← getKeyNameRaw key)

/-! ## Touch -/

def getTouchX : IO Int32 := getTouchXRaw
def getTouchY : IO Int32 := getTouchYRaw
private def readF32 (bytes : ByteArray) (offset : Nat) : Float32 :=
  Float32.ofBits ((bytes.get! offset).toUInt32 |||
    ((bytes.get! (offset + 1)).toUInt32 <<< 8) |||
    ((bytes.get! (offset + 2)).toUInt32 <<< 16) |||
    ((bytes.get! (offset + 3)).toUInt32 <<< 24))

def getTouchPosition (index : Int32) : IO Vector2 := do
  let bytes ← getTouchPositionRaw index
  if bytes.size < 8 then return {}
  return { x := readF32 bytes 0, y := readF32 bytes 4 }
def getTouchPointId (index : Int32) : Int32 := getTouchPointIdRaw index
def getTouchPointCount : IO Int32 := getTouchPointCountRaw

/-! ## Gestures -/

def setGesturesEnabled (flags : Gesture) : IO Unit := setGesturesEnabledRaw flags
def isGestureDetected (gesture : Gesture) : Bool := isGestureDetectedRaw gesture
def getGestureDetected : IO Int32 := getGestureDetectedRaw
def getGestureHoldDuration : IO Float32 := getGestureHoldDurationRaw
def getGestureDragVector : IO Vector2 := do
  let bytes ← getGestureDragVectorRaw ()
  if bytes.size < 8 then return {}
  return { x := readF32 bytes 0, y := readF32 bytes 4 }
def getGestureDragAngle : IO Float32 := getGestureDragAngleRaw
def getGesturePinchVector : IO Vector2 := do
  let bytes ← getGesturePinchVectorRaw ()
  if bytes.size < 8 then return {}
  return { x := readF32 bytes 0, y := readF32 bytes 4 }
def getGesturePinchAngle : IO Float32 := getGesturePinchAngleRaw

end Raylib
