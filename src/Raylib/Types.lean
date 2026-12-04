import Raylib.Enums

/-!
# raylib value types and small helpers

raylib passes most small structures (`Vector2`, `Color`, `Rectangle`, `Camera2D`,
`Camera3D`, ...) by value.  The C shim flattens those arguments into scalar FFI
parameters, so these Lean structures stay ordinary, inspectable Lean values.
-/
namespace Raylib

structure Vector2 where
  x : Float32 := 0
  y : Float32 := 0
  deriving Repr, DecidableEq, Inhabited

namespace Vector2

def zero : Vector2 := {}
def one : Vector2 := { x := 1, y := 1 }
def add (a b : Vector2) : Vector2 := { x := a.x + b.x, y := a.y + b.y }
def sub (a b : Vector2) : Vector2 := { x := a.x - b.x, y := a.y - b.y }
def scale (v : Vector2) (s : Float32) : Vector2 := { x := v.x * s, y := v.y * s }
def dot (a b : Vector2) : Float32 := a.x * b.x + a.y * b.y
def lengthSqr (v : Vector2) : Float32 := dot v v
def length (v : Vector2) : Float32 := Float32.sqrt (lengthSqr v)
def distance (a b : Vector2) : Float32 := length (sub a b)
def normalize (v : Vector2) : Vector2 :=
  let l := length v
  if l == 0 then zero else scale v (1 / l)
def lerp (a b : Vector2) (t : Float32) : Vector2 :=
  add a (scale (sub b a) t)
def rotate (v : Vector2) (angle : Float32) : Vector2 :=
  let c := Float32.cos angle
  let s := Float32.sin angle
  { x := v.x * c - v.y * s, y := v.x * s + v.y * c }

end Vector2

structure Vector3 where
  x : Float32 := 0
  y : Float32 := 0
  z : Float32 := 0
  deriving Repr, DecidableEq, Inhabited

namespace Vector3

def zero : Vector3 := {}
def one : Vector3 := { x := 1, y := 1, z := 1 }
def add (a b : Vector3) : Vector3 := { x := a.x + b.x, y := a.y + b.y, z := a.z + b.z }
def sub (a b : Vector3) : Vector3 := { x := a.x - b.x, y := a.y - b.y, z := a.z - b.z }
def scale (v : Vector3) (s : Float32) : Vector3 := { x := v.x * s, y := v.y * s, z := v.z * s }
def dot (a b : Vector3) : Float32 := a.x * b.x + a.y * b.y + a.z * b.z
def cross (a b : Vector3) : Vector3 :=
  { x := a.y * b.z - a.z * b.y
    y := a.z * b.x - a.x * b.z
    z := a.x * b.y - a.y * b.x }
def lengthSqr (v : Vector3) : Float32 := dot v v
def length (v : Vector3) : Float32 := Float32.sqrt (lengthSqr v)
def distance (a b : Vector3) : Float32 := length (sub a b)
def normalize (v : Vector3) : Vector3 :=
  let l := length v
  if l == 0 then zero else scale v (1 / l)

end Vector3

structure Vector4 where
  x : Float32 := 0
  y : Float32 := 0
  z : Float32 := 0
  w : Float32 := 0
  deriving Repr, DecidableEq, Inhabited

structure Rectangle where
  x : Float32 := 0
  y : Float32 := 0
  width : Float32 := 0
  height : Float32 := 0
  deriving Repr, DecidableEq, Inhabited

namespace Rectangle

def contains (r : Rectangle) (p : Vector2) : Bool :=
  p.x >= r.x && p.x <= r.x + r.width && p.y >= r.y && p.y <= r.y + r.height

def overlaps (a b : Rectangle) : Bool :=
  a.x < b.x + b.width && a.x + a.width > b.x &&
  a.y < b.y + b.height && a.y + a.height > b.y

end Rectangle

structure Color where
  r : UInt8
  g : UInt8
  b : UInt8
  a : UInt8 := 255
  deriving Repr, DecidableEq, Inhabited

namespace Color

def rgb (r g b : UInt8) : Color := { r, g, b, a := 255 }
def rgba (r g b a : UInt8) : Color := { r, g, b, a }

def toU32 (c : Color) : UInt32 :=
  (c.r.toUInt32 <<< 24) ||| (c.g.toUInt32 <<< 16) |||
  (c.b.toUInt32 <<< 8) ||| c.a.toUInt32

def fromU32 (c : UInt32) : Color :=
  { r := (c >>> 24).toUInt8
    g := (c >>> 16).toUInt8
    b := (c >>> 8).toUInt8
    a := c.toUInt8 }

def withAlpha (c : Color) (a : UInt8) : Color := { c with a }
def fade (c : Color) (alpha : Float32) : Color :=
  { c with a := (c.a.toFloat32 * alpha).toInt32.toNatClampNeg.toUInt8 }

def lightGray  : Color := rgb 200 200 200
def gray       : Color := rgb 130 130 130
def darkGray   : Color := rgb 80 80 80
def yellow     : Color := rgb 253 249 0
def gold       : Color := rgb 255 203 0
def orange     : Color := rgb 255 161 0
def pink       : Color := rgb 255 109 194
def red        : Color := rgb 230 41 55
def maroon     : Color := rgb 190 33 55
def green      : Color := rgb 0 228 48
def lime       : Color := rgb 0 158 47
def darkGreen  : Color := rgb 0 117 44
def skyBlue    : Color := rgb 102 191 255
def blue       : Color := rgb 0 121 241
def darkBlue   : Color := rgb 0 82 172
def purple     : Color := rgb 200 122 255
def violet     : Color := rgb 135 60 190
def darkPurple : Color := rgb 112 31 126
def beige      : Color := rgb 211 176 131
def brown      : Color := rgb 127 106 79
def darkBrown  : Color := rgb 76 63 47
def white      : Color := rgb 255 255 255
def black      : Color := rgb 0 0 0
def blank      : Color := rgba 0 0 0 0
def magenta    : Color := rgb 255 0 255
def rayWhite   : Color := rgb 245 245 245

end Color

structure Camera2D where
  offset : Vector2 := {}
  target : Vector2 := {}
  rotation : Float32 := 0
  zoom : Float32 := 1
  deriving Repr, Inhabited

structure Camera3D where
  position : Vector3 := {}
  target : Vector3 := {}
  up : Vector3 := { y := 1 }
  fovy : Float32 := 45
  projection : CameraProjection := CameraProjection.perspective
  deriving Repr, Inhabited

structure Texture2D where
  id : UInt32 := 0
  width : Int32 := 0
  height : Int32 := 0
  mipmaps : Int32 := 1
  format : Int32 := 7
  deriving Repr, DecidableEq, Inhabited

namespace Texture2D

def isValid (t : Texture2D) : Bool := t.id != 0 && t.width > 0 && t.height > 0

end Texture2D

/-- A raylib `Image` owned by the C side.  Release it with `unloadImage`. -/
structure Image where
  ptr : USize := 0
  deriving Repr, Inhabited

namespace Image

def isValid (img : Image) : Bool := img.ptr != 0

end Image

/-- A raylib `RenderTexture` owned by the C side. -/
structure RenderTexture where
  ptr : USize := 0
  deriving Repr, Inhabited

/-- A raylib `Wave` owned by the C side. -/
structure Wave where
  ptr : USize := 0
  deriving Repr, Inhabited

/-- A raylib `Sound` owned by the C side. -/
structure Sound where
  ptr : USize := 0
  deriving Repr, Inhabited

/-- A raylib `Music` owned by the C side. -/
structure Music where
  ptr : USize := 0
  deriving Repr, Inhabited

structure BoundingBox where
  min : Vector3 := {}
  max : Vector3 := {}
  deriving Repr, DecidableEq, Inhabited

structure Ray where
  position : Vector3 := {}
  direction : Vector3 := { z := 1 }
  deriving Repr, DecidableEq, Inhabited

end Raylib
