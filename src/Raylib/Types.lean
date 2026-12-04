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

private def readU32At (bytes : ByteArray) (offset : Nat) : UInt32 :=
  (bytes.get! offset).toUInt32 |||
  ((bytes.get! (offset + 1)).toUInt32 <<< 8) |||
  ((bytes.get! (offset + 2)).toUInt32 <<< 16) |||
  ((bytes.get! (offset + 3)).toUInt32 <<< 24)

private def readI32At (bytes : ByteArray) (offset : Nat) : Int32 :=
  (readU32At bytes offset).toInt32

private def readF32At (bytes : ByteArray) (offset : Nat) : Float32 :=
  Float32.ofBits (readU32At bytes offset)

namespace Camera3D

/-- Decode the 44-byte C `Camera3D` representation returned by the shim. -/
def ofBytes (bytes : ByteArray) : Camera3D :=
  if bytes.size < 44 then {} else
  { position := { x := readF32At bytes 0, y := readF32At bytes 4, z := readF32At bytes 8 }
    target := { x := readF32At bytes 12, y := readF32At bytes 16, z := readF32At bytes 20 }
    up := { x := readF32At bytes 24, y := readF32At bytes 28, z := readF32At bytes 32 }
    fovy := readF32At bytes 36
    projection := readI32At bytes 40 }

end Camera3D

structure Matrix where
  m0 : Float32 := 1
  m4 : Float32 := 0
  m8 : Float32 := 0
  m12 : Float32 := 0
  m1 : Float32 := 0
  m5 : Float32 := 1
  m9 : Float32 := 0
  m13 : Float32 := 0
  m2 : Float32 := 0
  m6 : Float32 := 0
  m10 : Float32 := 1
  m14 : Float32 := 0
  m3 : Float32 := 0
  m7 : Float32 := 0
  m11 : Float32 := 0
  m15 : Float32 := 1
  deriving Repr, DecidableEq, Inhabited

structure Quaternion where
  x : Float32 := 0
  y : Float32 := 0
  z : Float32 := 0
  w : Float32 := 1
  deriving Repr, DecidableEq, Inhabited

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

structure RayCollision where
  hit : Bool := false
  distance : Float32 := 0
  point : Vector3 := {}
  normal : Vector3 := {}
  deriving Repr, DecidableEq, Inhabited

namespace RayCollision

/-- Decode the 32-byte C `RayCollision` representation returned by the shim. -/
def ofBytes (bytes : ByteArray) : RayCollision :=
  if bytes.size < 32 then {} else
  { hit := (bytes.get! 0) != 0
    distance := readF32At bytes 4
    point := { x := readF32At bytes 8, y := readF32At bytes 12, z := readF32At bytes 16 }
    normal := { x := readF32At bytes 20, y := readF32At bytes 24, z := readF32At bytes 28 } }

end RayCollision

/-- A raylib `Font` owned by the C side. -/
structure Font where
  ptr : USize := 0
  deriving Repr, Inhabited

/-- A raylib `Mesh` owned by the C side. -/
structure Mesh where
  ptr : USize := 0
  deriving Repr, Inhabited

/-- A raylib `Model` owned by the C side. -/
structure Model where
  ptr : USize := 0
  deriving Repr, Inhabited

/-- A raylib `Shader` owned by the C side. -/
structure Shader where
  ptr : USize := 0
  deriving Repr, Inhabited

end Raylib
