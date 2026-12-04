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

/-! ## Fonts -/

def getFontDefault : IO Font := do
  return { ptr := ← getFontDefaultRaw }

def loadFont (fileName : String) : IO Font := do
  return { ptr := ← loadFontRaw fileName }

/-- Load a font and generate its default character set at `size` pixels. -/
def loadFontEx (fileName : String) (size : Int32) : IO Font := do
  return { ptr := ← loadFontExRaw fileName size }

def unloadFont (font : Font) : IO Unit := unloadFontRaw font.ptr
def isFontValid (font : Font) : Bool := isFontValidRaw font.ptr

/-- Load a font, returning `none` if raylib reports it invalid. -/
def loadFont? (fileName : String) : IO (Option Font) := do
  let font ← loadFont fileName
  if isFontValidRaw font.ptr then
    return some font
  else
    unloadFontRaw font.ptr
    return none

/-- Run `body` with a valid font and always unload it. -/
def withFont {α : Type} (fileName : String) (body : Font → IO α) : IO (Option α) := do
  match ← loadFont? fileName with
  | none => return none
  | some font =>
    try
      return some (← body font)
    finally
      unloadFontRaw font.ptr

def drawTextEx (font : Font) (text : String) (position : Vector2)
    (fontSize spacing : Float32) (tint : Color) : IO Unit :=
  drawTextExRaw font.ptr text position.x position.y fontSize spacing tint.toU32

def drawTextPro (font : Font) (text : String) (position origin : Vector2)
    (rotation fontSize spacing : Float32) (tint : Color) : IO Unit :=
  drawTextProRaw font.ptr text position.x position.y origin.x origin.y
    rotation fontSize spacing tint.toU32

def measureTextEx (font : Font) (text : String) (fontSize spacing : Float32) : IO Vector2 := do
  let bytes ← measureTextExRaw font.ptr text fontSize spacing
  if bytes.size < 8 then return {}
  let x := Float32.ofBits ((bytes.get! 0).toUInt32 |||
    ((bytes.get! 1).toUInt32 <<< 8) |||
    ((bytes.get! 2).toUInt32 <<< 16) |||
    ((bytes.get! 3).toUInt32 <<< 24))
  let y := Float32.ofBits ((bytes.get! 4).toUInt32 |||
    ((bytes.get! 5).toUInt32 <<< 8) |||
    ((bytes.get! 6).toUInt32 <<< 16) |||
    ((bytes.get! 7).toUInt32 <<< 24))
  return { x, y }

end Raylib
