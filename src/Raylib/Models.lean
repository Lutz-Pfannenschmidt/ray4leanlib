import Raylib.Raw
import Raylib.Types

/-! # 3D cameras and primitive drawing -/
namespace Raylib

def beginMode3D (camera : Camera3D) : IO Unit :=
  beginMode3DRaw camera.position.x camera.position.y camera.position.z
    camera.target.x camera.target.y camera.target.z
    camera.up.x camera.up.y camera.up.z camera.fovy camera.projection

def endMode3D : IO Unit := endMode3DRaw

def beginMode2D (camera : Camera2D) : IO Unit :=
  beginMode2DRaw camera.offset.x camera.offset.y camera.target.x camera.target.y
    camera.rotation camera.zoom

def endMode2D : IO Unit := endMode2DRaw

def drawCube (position : Vector3) (width height length : Float32) (color : Color) : IO Unit :=
  drawCubeRaw position.x position.y position.z width height length color.toU32

def drawCubeWires (position : Vector3) (width height length : Float32) (color : Color) : IO Unit :=
  drawCubeWiresRaw position.x position.y position.z width height length color.toU32

def drawCubeV (position size : Vector3) (color : Color) : IO Unit :=
  drawCubeVRaw position.x position.y position.z size.x size.y size.z color.toU32

def drawCubeWiresV (position size : Vector3) (color : Color) : IO Unit :=
  drawCubeWiresVRaw position.x position.y position.z size.x size.y size.z color.toU32

def drawSphere (center : Vector3) (radius : Float32) (color : Color) : IO Unit :=
  drawSphereRaw center.x center.y center.z radius color.toU32

def drawSphereEx (center : Vector3) (radius : Float32) (rings slices : Int32) (color : Color) : IO Unit :=
  drawSphereExRaw center.x center.y center.z radius rings.toFloat32 slices.toFloat32 color.toU32

def drawSphereWires (center : Vector3) (radius : Float32) (rings slices : Int32) (color : Color) : IO Unit :=
  drawSphereWiresRaw center.x center.y center.z radius rings.toFloat32 slices.toFloat32 color.toU32

def drawCylinder (position : Vector3) (radiusTop radiusBottom height : Float32)
    (slices : Int32) (color : Color) : IO Unit :=
  drawCylinderRaw position.x position.y position.z radiusTop radiusBottom height slices color.toU32

def drawCylinderEx (startPos endPos : Vector3) (startRadius endRadius : Float32)
    (sides : Int32) (color : Color) : IO Unit :=
  drawCylinderExRaw startPos.x startPos.y startPos.z endPos.x endPos.y endPos.z
    startRadius endRadius sides color.toU32

def drawCylinderWires (position : Vector3) (radiusTop radiusBottom height : Float32)
    (slices : Int32) (color : Color) : IO Unit :=
  drawCylinderWiresRaw position.x position.y position.z radiusTop radiusBottom height slices color.toU32

def drawCylinderWiresEx (startPos endPos : Vector3) (startRadius endRadius : Float32)
    (sides : Int32) (color : Color) : IO Unit :=
  drawCylinderWiresExRaw startPos.x startPos.y startPos.z endPos.x endPos.y endPos.z
    startRadius endRadius sides color.toU32

def drawCapsule (startPos endPos : Vector3) (radius : Float32) (rings slices : Int32)
    (color : Color) : IO Unit :=
  drawCapsuleRaw startPos.x startPos.y startPos.z endPos.x endPos.y endPos.z
    radius rings slices color.toU32

def drawCapsuleWires (startPos endPos : Vector3) (radius : Float32) (rings slices : Int32)
    (color : Color) : IO Unit :=
  drawCapsuleWiresRaw startPos.x startPos.y startPos.z endPos.x endPos.y endPos.z
    radius rings slices color.toU32

def drawPlane (centerPos : Vector3) (size : Vector2) (color : Color) : IO Unit :=
  drawPlaneRaw centerPos.x centerPos.y centerPos.z size.x size.y color.toU32

def drawRay (ray : Ray) (color : Color) : IO Unit :=
  drawRayRaw ray.position.x ray.position.y ray.position.z
    ray.direction.x ray.direction.y ray.direction.z color.toU32

def drawGrid (slices : Int32) (spacing : Float32) : IO Unit := drawGridRaw slices spacing

def drawLine3D (startPos endPos : Vector3) (color : Color) : IO Unit :=
  drawLine3DRaw startPos.x startPos.y startPos.z endPos.x endPos.y endPos.z color.toU32

def drawPoint3D (position : Vector3) (color : Color) : IO Unit :=
  drawPoint3DRaw position.x position.y position.z color.toU32

def drawTriangle3D (v1 v2 v3 : Vector3) (color : Color) : IO Unit :=
  drawTriangle3DRaw v1.x v1.y v1.z v2.x v2.y v2.z v3.x v3.y v3.z color.toU32

def checkCollisionSpheres (c1 : Vector3) (r1 : Float32) (c2 : Vector3) (r2 : Float32) : Bool :=
  checkCollisionSpheresRaw c1.x c1.y c1.z r1 c2.x c2.y c2.z r2

end Raylib
