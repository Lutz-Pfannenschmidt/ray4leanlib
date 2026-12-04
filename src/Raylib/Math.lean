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

end Raylib
