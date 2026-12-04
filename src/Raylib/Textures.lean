import Raylib.Raw
import Raylib.Types

/-!
# Images, textures and render textures

`Image`, `Wave`, `Sound`, `Music` and `RenderTexture` own C-side raylib
resources.  Call the matching `unload...` function when done; the wrappers do not
install finalizers because raylib resources must normally be released on the same
thread that created them.
-/
namespace Raylib

private def readU32 (bytes : ByteArray) (offset : Nat) : UInt32 :=
  (bytes.get! offset).toUInt32 |||
  ((bytes.get! (offset + 1)).toUInt32 <<< 8) |||
  ((bytes.get! (offset + 2)).toUInt32 <<< 16) |||
  ((bytes.get! (offset + 3)).toUInt32 <<< 24)

private def readI32 (bytes : ByteArray) (offset : Nat) : Int32 :=
  (readU32 bytes offset).toInt32

namespace Texture2D

/-- Decode the 20-byte C `Texture2D` representation returned by the shim. -/
def ofBytes (bytes : ByteArray) : Texture2D :=
  if bytes.size < 20 then {} else
  { id := readU32 bytes 0
    width := readI32 bytes 4
    height := readI32 bytes 8
    mipmaps := readI32 bytes 12
    format := readI32 bytes 16 }

end Texture2D

/-! ## Images -/

def loadImage (fileName : String) : IO Image := do
  return { ptr := ← loadImageRaw fileName }

/-- Load an image, returning `none` if raylib reports it invalid. -/
def loadImage? (fileName : String) : IO (Option Image) := do
  let image := ← loadImage fileName
  if isImageValidRaw image.ptr then
    return some image
  else
    unloadImageRaw image.ptr
    return none

/-- Run `body` with a valid image and always unload it. -/
def withImage {α : Type} (fileName : String) (body : Image → IO α) : IO (Option α) := do
  match ← loadImage? fileName with
  | none => return none
  | some image =>
    try
      return some (← body image)
    finally
      unloadImageRaw image.ptr

def unloadImage (image : Image) : IO Unit := unloadImageRaw image.ptr
def isImageValid (image : Image) : Bool := isImageValidRaw image.ptr
def genImageColor (width height : Int32) (color : Color) : IO Image := do
  return { ptr := ← genImageColorRaw width height color.toU32 }
def genImageChecked (width height checksX checksY : Int32) (col1 col2 : Color) : IO Image := do
  return { ptr := ← genImageCheckedRaw width height checksX checksY col1.toU32 col2.toU32 }
def exportImage (image : Image) (fileName : String) : IO Bool := exportImageRaw image.ptr fileName
def imageClearBackground (image : Image) (color : Color) : IO Unit :=
  imageClearBackgroundRaw image.ptr color.toU32
def imageDrawPixel (image : Image) (x y : Int32) (color : Color) : IO Unit :=
  imageDrawPixelRaw image.ptr x y color.toU32
def imageDrawPixelV (image : Image) (position : Vector2) (color : Color) : IO Unit :=
  imageDrawPixelVRaw image.ptr position.x position.y color.toU32
def imageDrawLine (image : Image) (x1 y1 x2 y2 : Int32) (color : Color) : IO Unit :=
  imageDrawLineRaw image.ptr x1 y1 x2 y2 color.toU32
def imageDrawRectangle (image : Image) (x y width height : Int32) (color : Color) : IO Unit :=
  imageDrawRectangleRaw image.ptr x y width height color.toU32
def imageDrawRectangleV (image : Image) (position size : Vector2) (color : Color) : IO Unit :=
  imageDrawRectangleVRaw image.ptr position.x position.y size.x size.y color.toU32
def imageDrawRectangleRec (image : Image) (rec : Rectangle) (color : Color) : IO Unit :=
  imageDrawRectangleRecRaw image.ptr rec.x rec.y rec.width rec.height color.toU32
def imageDrawCircle (image : Image) (centerX centerY radius : Float32) (color : Color) : IO Unit :=
  imageDrawCircleRaw image.ptr centerX centerY radius color.toU32
def imageDrawCircleV (image : Image) (center : Vector2) (radius : Float32) (color : Color) : IO Unit :=
  imageDrawCircleVRaw image.ptr center.x center.y radius color.toU32
def imageDrawText (image : Image) (text : String) (x y size : Int32) (color : Color) : IO Unit :=
  imageDrawTextRaw image.ptr text x y size color.toU32
def imageFlipVertical (image : Image) : IO Unit := imageFlipVerticalRaw image.ptr
def imageFlipHorizontal (image : Image) : IO Unit := imageFlipHorizontalRaw image.ptr
def imageResize (image : Image) (width height : Int32) : IO Unit :=
  imageResizeRaw image.ptr width height
def imageCrop (image : Image) (rec : Rectangle) : IO Unit :=
  imageCropRaw image.ptr rec.x rec.y rec.width rec.height
def imageColorTint (image : Image) (color : Color) : IO Unit :=
  imageColorTintRaw image.ptr color.toU32
def imageColorInvert (image : Image) : IO Unit := imageColorInvertRaw image.ptr
def imageColorGrayscale (image : Image) : IO Unit := imageColorGrayscaleRaw image.ptr
def imageColorContrast (image : Image) (contrast : Float32) : IO Unit :=
  imageColorContrastRaw image.ptr contrast
def imageColorBrightness (image : Image) (brightness : Int32) : IO Unit :=
  imageColorBrightnessRaw image.ptr brightness

/-! ## Textures -/

def loadTexture (fileName : String) : IO Texture2D := do
  return Texture2D.ofBytes (← loadTextureRaw fileName)

/-- Load a texture, returning `none` if raylib reports it invalid. -/
def loadTexture? (fileName : String) : IO (Option Texture2D) := do
  let texture := ← loadTexture fileName
  if isTextureValidRaw texture.id texture.width texture.height then
    return some texture
  else
    unloadTextureRaw texture.id texture.width texture.height
    return none

/-- Run `body` with a valid texture and always unload it. -/
def withTexture {α : Type} (fileName : String) (body : Texture2D → IO α) : IO (Option α) := do
  match ← loadTexture? fileName with
  | none => return none
  | some texture =>
    try
      return some (← body texture)
    finally
      unloadTextureRaw texture.id texture.width texture.height

def loadTextureFromImage (image : Image) : IO Texture2D := do
  return Texture2D.ofBytes (← loadTextureFromImageRaw image.ptr)

def unloadTexture (texture : Texture2D) : IO Unit :=
  unloadTextureRaw texture.id texture.width texture.height

def isTextureValid (texture : Texture2D) : Bool :=
  isTextureValidRaw texture.id texture.width texture.height

def setTextureFilter (texture : Texture2D) (filter : TextureFilter) : IO Unit :=
  setTextureFilterRaw texture.id texture.width texture.height filter

def drawTexture (texture : Texture2D) (x y : Int32) (tint : Color) : IO Unit :=
  drawTextureRaw texture.id texture.width texture.height x y tint.toU32

def drawTextureV (texture : Texture2D) (position : Vector2) (tint : Color) : IO Unit :=
  drawTextureVRaw texture.id texture.width texture.height position.x position.y tint.toU32

def drawTextureEx (texture : Texture2D) (position : Vector2) (rotation scale : Float32)
    (tint : Color) : IO Unit :=
  drawTextureExRaw texture.id texture.width texture.height
    position.x position.y rotation scale tint.toU32

def drawTextureRec (texture : Texture2D) (source : Rectangle) (position : Vector2)
    (tint : Color) : IO Unit :=
  drawTextureRecRaw texture.id texture.width texture.height
    source.x source.y source.width source.height position.x position.y tint.toU32

def drawTexturePro (texture : Texture2D) (source dest : Rectangle) (origin : Vector2)
    (rotation : Float32) (tint : Color) : IO Unit :=
  drawTextureProRaw texture.id texture.width texture.height
    source.x source.y source.width source.height
    dest.x dest.y dest.width dest.height origin.x origin.y rotation tint.toU32

/-! ## Render textures -/

def loadRenderTexture (width height : Int32) : IO RenderTexture := do
  return { ptr := ← loadRenderTextureRaw width height }

def unloadRenderTexture (target : RenderTexture) : IO Unit :=
  unloadRenderTextureRaw target.ptr

def beginTextureMode (target : RenderTexture) : IO Unit := beginTextureModeRaw target.ptr
def endTextureMode : IO Unit := endTextureModeRaw

/-- The color texture owned by a render texture.  Do not unload it separately. -/
def getRenderTextureTexture (target : RenderTexture) : IO Texture2D := do
  return Texture2D.ofBytes (← getRenderTextureTextureRaw target.ptr)

/-- Run `body` with a render texture and always unload it. -/
def withRenderTexture {α : Type} (width height : Int32)
    (body : RenderTexture → IO α) : IO α := do
  let target ← loadRenderTexture width height
  try
    body target
  finally
    unloadRenderTexture target

end Raylib
