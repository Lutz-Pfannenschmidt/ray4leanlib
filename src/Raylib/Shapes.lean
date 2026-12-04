import Raylib.Raw
import Raylib.Types

/-! # 2D shapes and collision helpers -/
namespace Raylib

def drawPixel (x y : Int32) (color : Color) : IO Unit :=
  drawPixelRaw x y color.toU32

def drawPixelV (position : Vector2) (color : Color) : IO Unit :=
  drawPixelVRaw position.x position.y color.toU32

def drawLine (x1 y1 x2 y2 : Int32) (color : Color) : IO Unit :=
  drawLineRaw x1 y1 x2 y2 color.toU32

def drawLineV (start stop : Vector2) (color : Color) : IO Unit :=
  drawLineVRaw start.x start.y stop.x stop.y color.toU32

def drawLineEx (start stop : Vector2) (thick : Float32) (color : Color) : IO Unit :=
  drawLineExRaw start.x start.y stop.x stop.y thick color.toU32

def drawTriangle (v1 v2 v3 : Vector2) (color : Color) : IO Unit :=
  drawTriangleRaw v1.x v1.y v2.x v2.y v3.x v3.y color.toU32

def drawTriangleLines (v1 v2 v3 : Vector2) (color : Color) : IO Unit :=
  drawTriangleLinesRaw v1.x v1.y v2.x v2.y v3.x v3.y color.toU32

def drawRectangle (x y width height : Int32) (color : Color) : IO Unit :=
  drawRectangleRaw x y width height color.toU32

def drawRectangleV (position size : Vector2) (color : Color) : IO Unit :=
  drawRectangleVRaw position.x position.y size.x size.y color.toU32

def drawRectangleRec (rec : Rectangle) (color : Color) : IO Unit :=
  drawRectangleRecRaw rec.x rec.y rec.width rec.height color.toU32

def drawRectanglePro (rec : Rectangle) (origin : Vector2) (rotation : Float32)
    (color : Color) : IO Unit :=
  drawRectangleProRaw rec.x rec.y rec.width rec.height origin.x origin.y rotation color.toU32

def drawRectangleGradientV (x y width height : Int32) (top bottom : Color) : IO Unit :=
  drawRectangleGradientVRaw x y width height top.toU32 bottom.toU32

def drawRectangleGradientH (x y width height : Int32) (left right : Color) : IO Unit :=
  drawRectangleGradientHRaw x y width height left.toU32 right.toU32

def drawRectangleGradientEx (rec : Rectangle) (c1 c2 c3 c4 : Color) : IO Unit :=
  drawRectangleGradientExRaw rec.x rec.y rec.width rec.height
    c1.toU32 c2.toU32 c3.toU32 c4.toU32

def drawRectangleLines (x y width height : Int32) (color : Color) : IO Unit :=
  drawRectangleLinesRaw x y width height color.toU32

def drawRectangleLinesEx (rec : Rectangle) (thick : Float32) (color : Color) : IO Unit :=
  drawRectangleLinesExRaw rec.x rec.y rec.width rec.height thick color.toU32

def drawRectangleRounded (rec : Rectangle) (roundness : Float32) (segments : Int32)
    (color : Color) : IO Unit :=
  drawRectangleRoundedRaw rec.x rec.y rec.width rec.height roundness segments color.toU32

def drawRectangleRoundedLines (rec : Rectangle) (roundness : Float32) (segments : Int32)
    (thick : Float32) (color : Color) : IO Unit :=
  drawRectangleRoundedLinesRaw rec.x rec.y rec.width rec.height roundness segments thick color.toU32

def drawCircle (centerX centerY radius : Float32) (color : Color) : IO Unit :=
  drawCircleRaw centerX centerY radius color.toU32

def drawCircleV (center : Vector2) (radius : Float32) (color : Color) : IO Unit :=
  drawCircleVRaw center.x center.y radius color.toU32

def drawCircleGradient (center : Vector2) (radius : Float32) (inner outer : Color) : IO Unit :=
  drawCircleGradientRaw center.x center.y radius inner.toU32 outer.toU32

def drawCircleSector (center : Vector2) (radius startAngle endAngle : Float32)
    (segments : Int32) (color : Color) : IO Unit :=
  drawCircleSectorRaw center.x center.y radius startAngle endAngle segments color.toU32

def drawCircleLines (centerX centerY radius : Float32) (color : Color) : IO Unit :=
  drawCircleLinesRaw centerX centerY radius color.toU32

def drawCircleLinesV (center : Vector2) (radius : Float32) (color : Color) : IO Unit :=
  drawCircleLinesVRaw center.x center.y radius color.toU32

def drawEllipse (centerX centerY radiusH radiusV : Float32) (color : Color) : IO Unit :=
  drawEllipseRaw centerX centerY radiusH radiusV color.toU32

def drawEllipseLines (centerX centerY radiusH radiusV : Float32) (color : Color) : IO Unit :=
  drawEllipseLinesRaw centerX centerY radiusH radiusV color.toU32

def drawRing (center : Vector2) (innerRadius outerRadius startAngle endAngle : Float32)
    (segments : Int32) (color : Color) : IO Unit :=
  drawRingRaw center.x center.y innerRadius outerRadius startAngle endAngle segments color.toU32

def drawRingLines (center : Vector2) (innerRadius outerRadius startAngle endAngle : Float32)
    (segments : Int32) (color : Color) : IO Unit :=
  drawRingLinesRaw center.x center.y innerRadius outerRadius startAngle endAngle segments color.toU32

def drawPoly (center : Vector2) (sides : Int32) (radius rotation : Float32)
    (color : Color) : IO Unit :=
  drawPolyRaw center.x center.y sides radius rotation color.toU32

def drawPolyLines (center : Vector2) (sides : Int32) (radius rotation : Float32)
    (color : Color) : IO Unit :=
  drawPolyLinesRaw center.x center.y sides radius rotation color.toU32

def checkCollisionRecs (a b : Rectangle) : Bool :=
  checkCollisionRecsRaw a.x a.y a.width a.height b.x b.y b.width b.height

def checkCollisionCircles (c1 : Vector2) (r1 : Float32) (c2 : Vector2) (r2 : Float32) : Bool :=
  checkCollisionCirclesRaw c1.x c1.y r1 c2.x c2.y r2

def checkCollisionCircleRec (center : Vector2) (radius : Float32) (rec : Rectangle) : Bool :=
  checkCollisionCircleRecRaw center.x center.y radius rec.x rec.y rec.width rec.height

def checkCollisionPointRec (point : Vector2) (rec : Rectangle) : Bool :=
  checkCollisionPointRecRaw point.x point.y rec.x rec.y rec.width rec.height

def checkCollisionPointCircle (point center : Vector2) (radius : Float32) : Bool :=
  checkCollisionPointCircleRaw point.x point.y center.x center.y radius

def checkCollisionPointTriangle (point p1 p2 p3 : Vector2) : Bool :=
  checkCollisionPointTriangleRaw point.x point.y p1.x p1.y p2.x p2.y p3.x p3.y

private def readU32 (bytes : ByteArray) (offset : Nat) : UInt32 :=
  (bytes.get! offset).toUInt32 |||
  ((bytes.get! (offset + 1)).toUInt32 <<< 8) |||
  ((bytes.get! (offset + 2)).toUInt32 <<< 16) |||
  ((bytes.get! (offset + 3)).toUInt32 <<< 24)

private def readF32 (bytes : ByteArray) (offset : Nat) : Float32 :=
  Float32.ofBits (readU32 bytes offset)

/-- The overlapping rectangle of two rectangles (zero-sized if they do not overlap). -/
def getCollisionRec (a b : Rectangle) : IO Rectangle := do
  let bytes ← getCollisionRecRaw a.x a.y a.width a.height b.x b.y b.width b.height
  return { x := readF32 bytes 0
           y := readF32 bytes 4
           width := readF32 bytes 8
           height := readF32 bytes 12 }

end Raylib
