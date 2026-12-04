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

end Raylib
