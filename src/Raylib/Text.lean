import Raylib.Raw
import Raylib.Types

/-! # Text drawing and measurement (raylib default font) -/
namespace Raylib

def drawText (text : String) (x y size : Int32) (color : Color) : IO Unit :=
  drawTextRaw text x y size color.toU32

def drawFPS (x y : Int32) : IO Unit := drawFPSRaw x y

def measureText (text : String) (size : Int32) : Int32 :=
  measureTextRaw text size

def setTextLineSpacing (spacing : Int32) : IO Unit := setTextLineSpacingRaw spacing

end Raylib
