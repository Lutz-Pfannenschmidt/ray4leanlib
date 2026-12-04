import Raylib.Types

namespace Raylib

/-- Linear interpolation between two `Float32` values. -/
def lerp (a b t : Float32) : Float32 := a + (b - a) * t

/-- Clamp a `Float32` into `[lo, hi]`. -/
def clamp (x lo hi : Float32) : Float32 :=
  if x < lo then lo else if x > hi then hi else x

/-- Convert degrees to radians. -/
def degToRad (degrees : Float32) : Float32 := degrees * (3.14159265358979323846 / 180)

/-- Convert radians to degrees. -/
def radToDeg (radians : Float32) : Float32 := radians * (180 / 3.14159265358979323846)

/-! ## Matrices -/

namespace Matrix

def identity : Matrix := {}

def multiply (a b : Matrix) : Matrix :=
  { m0  := a.m0*b.m0 + a.m4*b.m1 + a.m8*b.m2  + a.m12*b.m3
    m4  := a.m0*b.m4 + a.m4*b.m5 + a.m8*b.m6  + a.m12*b.m7
    m8  := a.m0*b.m8 + a.m4*b.m9 + a.m8*b.m10 + a.m12*b.m11
    m12 := a.m0*b.m12 + a.m4*b.m13 + a.m8*b.m14 + a.m12*b.m15
    m1  := a.m1*b.m0 + a.m5*b.m1 + a.m9*b.m2  + a.m13*b.m3
    m5  := a.m1*b.m4 + a.m5*b.m5 + a.m9*b.m6  + a.m13*b.m7
    m9  := a.m1*b.m8 + a.m5*b.m9 + a.m9*b.m10 + a.m13*b.m11
    m13 := a.m1*b.m12 + a.m5*b.m13 + a.m9*b.m14 + a.m13*b.m15
    m2  := a.m2*b.m0 + a.m6*b.m1 + a.m10*b.m2 + a.m14*b.m3
    m6  := a.m2*b.m4 + a.m6*b.m5 + a.m10*b.m6 + a.m14*b.m7
    m10 := a.m2*b.m8 + a.m6*b.m9 + a.m10*b.m10 + a.m14*b.m11
    m14 := a.m2*b.m12 + a.m6*b.m13 + a.m10*b.m14 + a.m14*b.m15
    m3  := a.m3*b.m0 + a.m7*b.m1 + a.m11*b.m2 + a.m15*b.m3
    m7  := a.m3*b.m4 + a.m7*b.m5 + a.m11*b.m6 + a.m15*b.m7
    m11 := a.m3*b.m8 + a.m7*b.m9 + a.m11*b.m10 + a.m15*b.m11
    m15 := a.m3*b.m12 + a.m7*b.m13 + a.m11*b.m14 + a.m15*b.m15 }

def transpose (m : Matrix) : Matrix :=
  { m0 := m.m0, m4 := m.m1, m8 := m.m2, m12 := m.m3
    m1 := m.m4, m5 := m.m5, m9 := m.m6, m13 := m.m7
    m2 := m.m8, m6 := m.m9, m10 := m.m10, m14 := m.m11
    m3 := m.m12, m7 := m.m13, m11 := m.m14, m15 := m.m15 }

def trace (m : Matrix) : Float32 := m.m0 + m.m5 + m.m10 + m.m15

def translate (x y z : Float32) : Matrix := { m12 := x, m13 := y, m14 := z }

def scale (x y z : Float32) : Matrix := { m0 := x, m5 := y, m10 := z }

def fromQuaternion (q : Quaternion) : Matrix :=
  let x := q.x; let y := q.y; let z := q.z; let w := q.w
  { m0 := 1 - 2*y*y - 2*z*z
    m4 := 2*x*y - 2*w*z
    m8 := 2*x*z + 2*w*y
    m1 := 2*x*y + 2*w*z
    m5 := 1 - 2*x*x - 2*z*z
    m9 := 2*y*z - 2*w*x
    m2 := 2*x*z - 2*w*y
    m6 := 2*y*z + 2*w*x
    m10 := 1 - 2*x*x - 2*y*y }

end Matrix

/-! ## Quaternions -/

namespace Quaternion

def identity : Quaternion := {}

def add (a b : Quaternion) : Quaternion :=
  { x := a.x + b.x, y := a.y + b.y, z := a.z + b.z, w := a.w + b.w }

def sub (a b : Quaternion) : Quaternion :=
  { x := a.x - b.x, y := a.y - b.y, z := a.z - b.z, w := a.w - b.w }

def scale (q : Quaternion) (s : Float32) : Quaternion :=
  { x := q.x * s, y := q.y * s, z := q.z * s, w := q.w * s }

def multiply (a b : Quaternion) : Quaternion :=
  { x := a.w*b.x + a.x*b.w + a.y*b.z - a.z*b.y
    y := a.w*b.y - a.x*b.z + a.y*b.w + a.z*b.x
    z := a.w*b.z + a.x*b.y - a.y*b.x + a.z*b.w
    w := a.w*b.w - a.x*b.x - a.y*b.y - a.z*b.z }

def length (q : Quaternion) : Float32 :=
  Float32.sqrt (q.x*q.x + q.y*q.y + q.z*q.z + q.w*q.w)

def normalize (q : Quaternion) : Quaternion :=
  let l := length q
  if l == 0 then identity else scale q (1 / l)

def invert (q : Quaternion) : Quaternion :=
  { x := -q.x, y := -q.y, z := -q.z, w := q.w }

def fromAxisAngle (axis : Vector3) (angle : Float32) : Quaternion :=
  let a := Vector3.normalize axis
  let half := angle * 0.5
  let s := Float32.sin half
  { x := a.x * s, y := a.y * s, z := a.z * s, w := Float32.cos half }

def fromEuler (pitch yaw roll : Float32) : Quaternion :=
  let x0 := Float32.sin (pitch * 0.5); let x1 := Float32.cos (pitch * 0.5)
  let y0 := Float32.sin (yaw * 0.5);   let y1 := Float32.cos (yaw * 0.5)
  let z0 := Float32.sin (roll * 0.5);  let z1 := Float32.cos (roll * 0.5)
  { x := x0*y1*z1 + x1*y0*z0
    y := x1*y0*z1 - x0*y1*z0
    z := x1*y1*z0 - x0*y0*z1
    w := x1*y1*z1 + x0*y0*z0 }

def nlerp (a b : Quaternion) (t : Float32) : Quaternion :=
  normalize (add a (scale (sub b a) t))

/-- Rotate `v` by `q` (normalised internally). -/
def transform (q : Quaternion) (v : Vector3) : Vector3 :=
  let q := normalize q
  let qv : Vector3 := { x := q.x, y := q.y, z := q.z }
  let t := Vector3.scale (Vector3.cross qv v) 2
  Vector3.add v (Vector3.add (Vector3.scale t q.w) (Vector3.cross qv t))

end Quaternion

namespace Matrix

/-- Rotate around an axis by `angle` radians. -/
def rotate (axis : Vector3) (angle : Float32) : Matrix :=
  fromQuaternion (Quaternion.fromAxisAngle axis angle)

end Matrix

namespace Vector3

def transform (v : Vector3) (m : Matrix) : Vector3 :=
  { x := m.m0*v.x + m.m4*v.y + m.m8*v.z + m.m12
    y := m.m1*v.x + m.m5*v.y + m.m9*v.z + m.m13
    z := m.m2*v.x + m.m6*v.y + m.m10*v.z + m.m14 }

def rotateByQuaternion (v : Vector3) (q : Quaternion) : Vector3 :=
  Quaternion.transform q v

def moveTowards (v target : Vector3) (maxDistance : Float32) : Vector3 :=
  let d := Vector3.distance v target
  if d <= maxDistance || d == 0 then target
  else Vector3.add v (Vector3.scale (Vector3.sub target v) (maxDistance / d))

def invert (v : Vector3) : Vector3 := { x := -v.x, y := -v.y, z := -v.z }
def clamp (v min max : Vector3) : Vector3 :=
  { x := Raylib.clamp v.x min.x max.x
    y := Raylib.clamp v.y min.y max.y
    z := Raylib.clamp v.z min.z max.z }
def min (a b : Vector3) : Vector3 :=
  { x := if a.x < b.x then a.x else b.x
    y := if a.y < b.y then a.y else b.y
    z := if a.z < b.z then a.z else b.z }
def max (a b : Vector3) : Vector3 :=
  { x := if a.x > b.x then a.x else b.x
    y := if a.y > b.y then a.y else b.y
    z := if a.z > b.z then a.z else b.z }
def reflect (v n : Vector3) : Vector3 :=
  Vector3.sub v (Vector3.scale n (2 * Vector3.dot v n))
def refract (v n : Vector3) (r : Float32) : Vector3 :=
  let d := Vector3.dot v n
  let k := 1 - r*r*(1 - d*d)
  if k < 0 then Vector3.zero
  else Vector3.sub (Vector3.scale v r) (Vector3.scale n (r*d + Float32.sqrt k))

end Vector3

namespace Vector2

def moveTowards (v target : Vector2) (maxDistance : Float32) : Vector2 :=
  let d := Vector2.distance v target
  if d <= maxDistance || d == 0 then target
  else Vector2.add v (Vector2.scale (Vector2.sub target v) (maxDistance / d))

def invert (v : Vector2) : Vector2 := { x := -v.x, y := -v.y }
def clamp (v min max : Vector2) : Vector2 :=
  { x := Raylib.clamp v.x min.x max.x, y := Raylib.clamp v.y min.y max.y }
def min (a b : Vector2) : Vector2 :=
  { x := if a.x < b.x then a.x else b.x, y := if a.y < b.y then a.y else b.y }
def max (a b : Vector2) : Vector2 :=
  { x := if a.x > b.x then a.x else b.x, y := if a.y > b.y then a.y else b.y }
def reflect (v n : Vector2) : Vector2 :=
  Vector2.sub v (Vector2.scale n (2 * Vector2.dot v n))

end Vector2

end Raylib
