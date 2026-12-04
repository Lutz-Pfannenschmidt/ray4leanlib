import Raylib.Raw
import Raylib.Types

/-! # Shaders and uniform values -/
namespace Raylib

def loadShader (vsFileName fsFileName : String) : IO Shader := do
  return { ptr := ← loadShaderRaw vsFileName fsFileName }

def loadShaderFromMemory (vsCode fsCode : String) : IO Shader := do
  return { ptr := ← loadShaderFromMemoryRaw vsCode fsCode }

def unloadShader (shader : Shader) : IO Unit := unloadShaderRaw shader.ptr

/-- Load a shader, returning `none` if raylib reports it invalid. -/
def loadShader? (vsFileName fsFileName : String) : IO (Option Shader) := do
  let shader ← loadShader vsFileName fsFileName
  if isShaderValidRaw shader.ptr then
    return some shader
  else
    unloadShaderRaw shader.ptr
    return none

/-- Load an inline shader, returning `none` if raylib reports it invalid. -/
def loadShaderFromMemory? (vsCode fsCode : String) : IO (Option Shader) := do
  let shader ← loadShaderFromMemory vsCode fsCode
  if isShaderValidRaw shader.ptr then
    return some shader
  else
    unloadShaderRaw shader.ptr
    return none

/-- Run `body` with a valid shader and always unload it. -/
def withShader {α : Type} (vsCode fsCode : String) (body : Shader → IO α) : IO (Option α) := do
  match ← loadShaderFromMemory? vsCode fsCode with
  | none => return none
  | some shader =>
    try
      return some (← body shader)
    finally
      unloadShaderRaw shader.ptr
def isShaderValid (shader : Shader) : Bool := isShaderValidRaw shader.ptr
def beginShaderMode (shader : Shader) : IO Unit := beginShaderModeRaw shader.ptr
def endShaderMode : IO Unit := endShaderModeRaw
def getShaderLocation (shader : Shader) (uniformName : String) : Int32 :=
  getShaderLocationRaw shader.ptr uniformName

def setShaderValueFloat (shader : Shader) (loc : Int32) (value : Float32) : IO Unit :=
  setShaderValueFloatRaw shader.ptr loc value
def setShaderValueVec2 (shader : Shader) (loc : Int32) (value : Vector2) : IO Unit :=
  setShaderValueVec2Raw shader.ptr loc value.x value.y
def setShaderValueVec3 (shader : Shader) (loc : Int32) (value : Vector3) : IO Unit :=
  setShaderValueVec3Raw shader.ptr loc value.x value.y value.z
def setShaderValueVec4 (shader : Shader) (loc : Int32) (value : Vector4) : IO Unit :=
  setShaderValueVec4Raw shader.ptr loc value.x value.y value.z value.w
def setShaderValueInt (shader : Shader) (loc : Int32) (value : Int32) : IO Unit :=
  setShaderValueIntRaw shader.ptr loc value
def setShaderValueMatrix (shader : Shader) (loc : Int32) (m : Matrix) : IO Unit :=
  setShaderValueMatrixRaw shader.ptr loc
    m.m0 m.m4 m.m8 m.m12 m.m1 m.m5 m.m9 m.m13
    m.m2 m.m6 m.m10 m.m14 m.m3 m.m7 m.m11 m.m15
def setShaderValueTexture (shader : Shader) (loc : Int32) (texture : Texture2D) : IO Unit :=
  setShaderValueTextureRaw shader.ptr loc texture

end Raylib
