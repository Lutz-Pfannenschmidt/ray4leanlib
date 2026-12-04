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

/-! ## Meshes and models -/

private def readU32 (bytes : ByteArray) (offset : Nat) : UInt32 :=
  (bytes.get! offset).toUInt32 |||
  ((bytes.get! (offset + 1)).toUInt32 <<< 8) |||
  ((bytes.get! (offset + 2)).toUInt32 <<< 16) |||
  ((bytes.get! (offset + 3)).toUInt32 <<< 24)

private def readF32 (bytes : ByteArray) (offset : Nat) : Float32 :=
  Float32.ofBits (readU32 bytes offset)

private def boxOfBytes (bytes : ByteArray) : BoundingBox :=
  if bytes.size < 24 then {} else
  { min := { x := readF32 bytes 0, y := readF32 bytes 4, z := readF32 bytes 8 }
    max := { x := readF32 bytes 12, y := readF32 bytes 16, z := readF32 bytes 20 } }

def genMeshPoly (sides : Int32) (radius : Float32) : IO Mesh := do
  return { ptr := ← genMeshPolyRaw sides radius }
def genMeshPlane (width length : Float32) (resX resZ : Int32) : IO Mesh := do
  return { ptr := ← genMeshPlaneRaw width length resX resZ }
def genMeshCube (width height length : Float32) : IO Mesh := do
  return { ptr := ← genMeshCubeRaw width height length }
def genMeshSphere (radius : Float32) (rings slices : Int32) : IO Mesh := do
  return { ptr := ← genMeshSphereRaw radius rings slices }
def genMeshHemisphere (radius : Float32) (rings slices : Int32) : IO Mesh := do
  return { ptr := ← genMeshHemisphereRaw radius rings slices }
def genMeshCylinder (radius height : Float32) (slices : Int32) : IO Mesh := do
  return { ptr := ← genMeshCylinderRaw radius height slices }
def genMeshCone (radius height : Float32) (slices : Int32) : IO Mesh := do
  return { ptr := ← genMeshConeRaw radius height slices }
def genMeshTorus (radius size : Float32) (radSeg sides : Int32) : IO Mesh := do
  return { ptr := ← genMeshTorusRaw radius size radSeg sides }
def genMeshKnot (radius size : Float32) (radSeg sides : Int32) : IO Mesh := do
  return { ptr := ← genMeshKnotRaw radius size radSeg sides }

def loadModel (fileName : String) : IO Model := do
  return { ptr := ← loadModelRaw fileName }

/-- Load a model, returning `none` if raylib reports it invalid. -/
def loadModel? (fileName : String) : IO (Option Model) := do
  let model ← loadModel fileName
  if isModelValidRaw model.ptr then
    return some model
  else
    unloadModelRaw model.ptr
    return none

/-- Run `body` with a valid model and always unload it. -/
def withModel {α : Type} (fileName : String) (body : Model → IO α) : IO (Option α) := do
  match ← loadModel? fileName with
  | none => return none
  | some model =>
    try
      return some (← body model)
    finally
      unloadModelRaw model.ptr

/-- Consume a generated mesh and return a model that owns its data. -/
def loadModelFromMesh (mesh : Mesh) : IO Model := do
  return { ptr := ← loadModelFromMeshRaw mesh.ptr }

def unloadModel (model : Model) : IO Unit := unloadModelRaw model.ptr
def unloadMesh (mesh : Mesh) : IO Unit := unloadMeshRaw mesh.ptr
def isModelValid (model : Model) : Bool := isModelValidRaw model.ptr

def drawModel (model : Model) (position : Vector3) (scale : Float32) (tint : Color) : IO Unit :=
  drawModelRaw model.ptr position.x position.y position.z scale tint.toU32

def drawModelEx (model : Model) (position rotationAxis : Vector3) (rotationAngle : Float32)
    (scale : Vector3) (tint : Color) : IO Unit :=
  drawModelExRaw model.ptr position.x position.y position.z
    rotationAxis.x rotationAxis.y rotationAxis.z rotationAngle
    scale.x scale.y scale.z tint.toU32

def drawModelWires (model : Model) (position : Vector3) (scale : Float32) (tint : Color) : IO Unit :=
  drawModelWiresRaw model.ptr position.x position.y position.z scale tint.toU32

def drawModelWiresEx (model : Model) (position rotationAxis : Vector3) (rotationAngle : Float32)
    (scale : Vector3) (tint : Color) : IO Unit :=
  drawModelWiresExRaw model.ptr position.x position.y position.z
    rotationAxis.x rotationAxis.y rotationAxis.z rotationAngle
    scale.x scale.y scale.z tint.toU32

def getModelBoundingBox (model : Model) : IO BoundingBox := do
  return boxOfBytes (← getModelBoundingBoxRaw model.ptr)

def getMeshBoundingBox (mesh : Mesh) : IO BoundingBox := do
  return boxOfBytes (← getMeshBoundingBoxRaw mesh.ptr)

def drawBoundingBox (box : BoundingBox) (color : Color) : IO Unit :=
  drawBoundingBoxRaw box.min.x box.min.y box.min.z box.max.x box.max.y box.max.z color.toU32

/-! ## Cameras and collision -/

private def vec2OfBytes (bytes : ByteArray) : Vector2 :=
  if bytes.size < 8 then {} else
  { x := readF32 bytes 0, y := readF32 bytes 4 }

private def vec3OfBytes (bytes : ByteArray) (offset : Nat) : Vector3 :=
  { x := readF32 bytes offset, y := readF32 bytes (offset + 4), z := readF32 bytes (offset + 8) }

private def rayOfBytes (bytes : ByteArray) : Ray :=
  if bytes.size < 24 then {} else
  { position := vec3OfBytes bytes 0, direction := vec3OfBytes bytes 12 }

private def matrixOfBytes (bytes : ByteArray) : Matrix :=
  if bytes.size < 64 then {} else
  { m0 := readF32 bytes 0,  m4 := readF32 bytes 4,  m8 := readF32 bytes 8,  m12 := readF32 bytes 12
    m1 := readF32 bytes 16, m5 := readF32 bytes 20, m9 := readF32 bytes 24, m13 := readF32 bytes 28
    m2 := readF32 bytes 32, m6 := readF32 bytes 36, m10 := readF32 bytes 40, m14 := readF32 bytes 44
    m3 := readF32 bytes 48, m7 := readF32 bytes 52, m11 := readF32 bytes 56, m15 := readF32 bytes 60 }

def updateCamera (camera : Camera3D) (mode : CameraMode) : IO Camera3D := do
  let bytes ← updateCameraRaw camera.position.x camera.position.y camera.position.z
    camera.target.x camera.target.y camera.target.z
    camera.up.x camera.up.y camera.up.z camera.fovy camera.projection mode
  return Camera3D.ofBytes bytes

def getCameraMatrix (camera : Camera3D) : IO Matrix := do
  return matrixOfBytes (← getCameraMatrixRaw camera.position.x camera.position.y camera.position.z
    camera.target.x camera.target.y camera.target.z
    camera.up.x camera.up.y camera.up.z camera.fovy camera.projection)

def getScreenToWorldRay (camera : Camera3D) (position : Vector2) : IO Ray := do
  return rayOfBytes (← getScreenToWorldRayRaw camera.position.x camera.position.y camera.position.z
    camera.target.x camera.target.y camera.target.z
    camera.up.x camera.up.y camera.up.z camera.fovy camera.projection
    position.x position.y)

def getWorldToScreen (camera : Camera3D) (position : Vector3) : IO Vector2 := do
  return vec2OfBytes (← getWorldToScreenRaw camera.position.x camera.position.y camera.position.z
    camera.target.x camera.target.y camera.target.z
    camera.up.x camera.up.y camera.up.z camera.fovy camera.projection
    position.x position.y position.z)

def getWorldToScreenEx (camera : Camera3D) (position : Vector3) (width height : Int32) : IO Vector2 := do
  return vec2OfBytes (← getWorldToScreenExRaw camera.position.x camera.position.y camera.position.z
    camera.target.x camera.target.y camera.target.z
    camera.up.x camera.up.y camera.up.z camera.fovy camera.projection
    position.x position.y position.z width height)

def getWorldToScreen2D (camera : Camera2D) (position : Vector2) : IO Vector2 := do
  return vec2OfBytes (← getWorldToScreen2DRaw camera.offset.x camera.offset.y
    camera.target.x camera.target.y camera.rotation camera.zoom position.x position.y)

def getScreenToWorld2D (camera : Camera2D) (position : Vector2) : IO Vector2 := do
  return vec2OfBytes (← getScreenToWorld2DRaw camera.offset.x camera.offset.y
    camera.target.x camera.target.y camera.rotation camera.zoom position.x position.y)

def checkCollisionBoxes (a b : BoundingBox) : Bool :=
  checkCollisionBoxesRaw a.min.x a.min.y a.min.z a.max.x a.max.y a.max.z
    b.min.x b.min.y b.min.z b.max.x b.max.y b.max.z

def checkCollisionBoxSphere (box : BoundingBox) (center : Vector3) (radius : Float32) : Bool :=
  checkCollisionBoxSphereRaw box.min.x box.min.y box.min.z box.max.x box.max.y box.max.z
    center.x center.y center.z radius

def getRayCollisionSphere (ray : Ray) (center : Vector3) (radius : Float32) : IO RayCollision := do
  return RayCollision.ofBytes (← getRayCollisionSphereRaw
    ray.position.x ray.position.y ray.position.z
    ray.direction.x ray.direction.y ray.direction.z
    center.x center.y center.z radius)

def getRayCollisionBox (ray : Ray) (box : BoundingBox) : IO RayCollision := do
  return RayCollision.ofBytes (← getRayCollisionBoxRaw
    ray.position.x ray.position.y ray.position.z
    ray.direction.x ray.direction.y ray.direction.z
    box.min.x box.min.y box.min.z box.max.x box.max.y box.max.z)

def getRayCollisionTriangle (ray : Ray) (p1 p2 p3 : Vector3) : IO RayCollision := do
  return RayCollision.ofBytes (← getRayCollisionTriangleRaw
    ray.position.x ray.position.y ray.position.z
    ray.direction.x ray.direction.y ray.direction.z
    p1.x p1.y p1.z p2.x p2.y p2.z p3.x p3.y p3.z)

end Raylib
