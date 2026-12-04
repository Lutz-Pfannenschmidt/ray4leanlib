/-!
# raylib enumerations and flag constants

raylib exposes its enums as C `int`/`unsigned int` values.  The Lean bindings keep
that representation (so they are zero-cost at the FFI boundary) while providing
namespaced, documented constants for the values used by the high-level API.
-/
namespace Raylib

/-- Keyboard key code (raylib `KeyboardKey`, US layout). -/
abbrev Key := Int32

namespace Key
def nullKey         : Key := 0
def apostrophe      : Key := 39
def comma           : Key := 44
def minus           : Key := 45
def period          : Key := 46
def slash           : Key := 47
def zero            : Key := 48
def one             : Key := 49
def two             : Key := 50
def three           : Key := 51
def four            : Key := 52
def five            : Key := 53
def six             : Key := 54
def seven           : Key := 55
def eight           : Key := 56
def nine            : Key := 57
def semicolon       : Key := 59
def equal           : Key := 61
def a               : Key := 65
def b               : Key := 66
def c               : Key := 67
def d               : Key := 68
def e               : Key := 69
def f               : Key := 70
def g               : Key := 71
def h               : Key := 72
def i               : Key := 73
def j               : Key := 74
def k               : Key := 75
def l               : Key := 76
def m               : Key := 77
def n               : Key := 78
def o               : Key := 79
def p               : Key := 80
def q               : Key := 81
def r               : Key := 82
def s               : Key := 83
def t               : Key := 84
def u               : Key := 85
def v               : Key := 86
def w               : Key := 87
def x               : Key := 88
def y               : Key := 89
def z               : Key := 90
def leftBracket     : Key := 91
def backslash       : Key := 92
def rightBracket    : Key := 93
def grave           : Key := 96
def space           : Key := 32
def escape          : Key := 256
def enter           : Key := 257
def tab             : Key := 258
def backspace       : Key := 259
def insert          : Key := 260
def delete          : Key := 261
def right           : Key := 262
def left            : Key := 263
def down            : Key := 264
def up              : Key := 265
def pageUp          : Key := 266
def pageDown        : Key := 267
def home            : Key := 268
def endKey          : Key := 269
def capsLock        : Key := 280
def scrollLock      : Key := 281
def numLock         : Key := 282
def printScreen     : Key := 283
def pause           : Key := 284
def f1              : Key := 290
def f2              : Key := 291
def f3              : Key := 292
def f4              : Key := 293
def f5              : Key := 294
def f6              : Key := 295
def f7              : Key := 296
def f8              : Key := 297
def f9              : Key := 298
def f10             : Key := 299
def f11             : Key := 300
def f12             : Key := 301
def leftShift       : Key := 340
def leftControl     : Key := 341
def leftAlt         : Key := 342
def leftSuper       : Key := 343
def rightShift      : Key := 344
def rightControl    : Key := 345
def rightAlt        : Key := 346
def rightSuper      : Key := 347
def kbMenu          : Key := 348
def kp0             : Key := 320
def kp1             : Key := 321
def kp2             : Key := 322
def kp3             : Key := 323
def kp4             : Key := 324
def kp5             : Key := 325
def kp6             : Key := 326
def kp7             : Key := 327
def kp8             : Key := 328
def kp9             : Key := 329
def kpDecimal       : Key := 330
def kpDivide        : Key := 331
def kpMultiply      : Key := 332
def kpSubtract      : Key := 333
def kpAdd           : Key := 334
def kpEnter         : Key := 335
def kpEqual         : Key := 336
end Key

/-- Mouse button (raylib `MouseButton`). -/
abbrev MouseButton := Int32

namespace MouseButton
def left    : MouseButton := 0
def right   : MouseButton := 1
def middle  : MouseButton := 2
def side    : MouseButton := 3
def extra   : MouseButton := 4
def forward : MouseButton := 5
def back    : MouseButton := 6
end MouseButton

/-- Window configuration flags (raylib `ConfigFlags`). -/
abbrev ConfigFlags := UInt32

namespace ConfigFlags
def vsyncHint             : ConfigFlags := 0x00000040
def fullscreenMode         : ConfigFlags := 0x00000002
def windowResizable        : ConfigFlags := 0x00000004
def windowUndecorated      : ConfigFlags := 0x00000008
def windowHidden           : ConfigFlags := 0x00000080
def windowMinimized        : ConfigFlags := 0x00000200
def windowMaximized        : ConfigFlags := 0x00000400
def windowUnfocused        : ConfigFlags := 0x00000800
def windowTopmost          : ConfigFlags := 0x00001000
def windowAlwaysRun        : ConfigFlags := 0x00000100
def windowTransparent      : ConfigFlags := 0x00000010
def windowHighDpi          : ConfigFlags := 0x00002000
def windowMousePassthrough  : ConfigFlags := 0x00004000
def borderlessWindowedMode : ConfigFlags := 0x00008000
def msaa4xHint            : ConfigFlags := 0x00000020
def interlacedHint         : ConfigFlags := 0x00010000
end ConfigFlags

/-- Trace log level (raylib `TraceLogLevel`). -/
abbrev TraceLogLevel := Int32

namespace TraceLogLevel
def all     : TraceLogLevel := 0
def trace   : TraceLogLevel := 1
def debug   : TraceLogLevel := 2
def info    : TraceLogLevel := 3
def warning : TraceLogLevel := 4
def error   : TraceLogLevel := 5
def fatal   : TraceLogLevel := 6
def none    : TraceLogLevel := 7
end TraceLogLevel

/-- Texture filtering mode (raylib `TextureFilter`). -/
abbrev TextureFilter := Int32

namespace TextureFilter
def point          : TextureFilter := 0
def bilinear       : TextureFilter := 1
def trilinear      : TextureFilter := 2
def anisotropic4x  : TextureFilter := 3
def anisotropic8x  : TextureFilter := 4
def anisotropic16x : TextureFilter := 5
end TextureFilter

/-- Texture blending mode (raylib `BlendMode`). -/
abbrev BlendMode := Int32

namespace BlendMode
def alpha            : BlendMode := 0
def additive         : BlendMode := 1
def multiplied       : BlendMode := 2
def addColors        : BlendMode := 3
def subtractColors   : BlendMode := 4
def alphaPremultiply : BlendMode := 5
def custom           : BlendMode := 6
def customSeparate   : BlendMode := 7
end BlendMode

/-- Camera projection (raylib `CameraProjection`). -/
abbrev CameraProjection := Int32

namespace CameraProjection
def perspective  : CameraProjection := 0
def orthographic : CameraProjection := 1
end CameraProjection

/-- Camera system mode (raylib `CameraMode`). -/
abbrev CameraMode := Int32

namespace CameraMode
def custom      : CameraMode := 0
def free        : CameraMode := 1
def orbital     : CameraMode := 2
def firstPerson : CameraMode := 3
def thirdPerson : CameraMode := 4
end CameraMode

/-- Gamepad buttons (raylib `GamepadButton`). -/
abbrev GamepadButton := Int32

namespace GamepadButton
def unknown         : GamepadButton := 0
def leftFaceUp       : GamepadButton := 1
def leftFaceRight    : GamepadButton := 2
def leftFaceDown     : GamepadButton := 3
def leftFaceLeft     : GamepadButton := 4
def rightFaceUp      : GamepadButton := 5
def rightFaceRight   : GamepadButton := 6
def rightFaceDown    : GamepadButton := 7
def rightFaceLeft    : GamepadButton := 8
def leftTrigger1     : GamepadButton := 9
def leftTrigger2     : GamepadButton := 10
def rightTrigger1    : GamepadButton := 11
def rightTrigger2    : GamepadButton := 12
def middleLeft       : GamepadButton := 13
def middle           : GamepadButton := 14
def middleRight      : GamepadButton := 15
def leftThumb        : GamepadButton := 16
def rightThumb       : GamepadButton := 17
end GamepadButton

/-- Gamepad axes (raylib `GamepadAxis`). -/
abbrev GamepadAxis := Int32

namespace GamepadAxis
def leftX        : GamepadAxis := 0
def leftY        : GamepadAxis := 1
def rightX       : GamepadAxis := 2
def rightY       : GamepadAxis := 3
def leftTrigger  : GamepadAxis := 4
def rightTrigger : GamepadAxis := 5
end GamepadAxis

/-- Gesture flags (raylib `Gesture`). -/
abbrev Gesture := UInt32

namespace Gesture
def none        : Gesture := 0
def tap         : Gesture := 1
def doubleTap   : Gesture := 2
def hold        : Gesture := 4
def drag        : Gesture := 8
def swipeRight  : Gesture := 16
def swipeLeft   : Gesture := 32
def swipeUp     : Gesture := 64
def swipeDown   : Gesture := 128
def pinchIn     : Gesture := 256
def pinchOut    : Gesture := 512
end Gesture

end Raylib
