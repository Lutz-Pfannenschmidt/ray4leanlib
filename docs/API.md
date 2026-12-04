# API surface

All names are in `namespace Raylib` and are imported with `import Raylib`.

## Types

`Vector2`, `Vector3`, `Vector4`, `Rectangle`, `Color`, `Matrix`, `Quaternion`,
`Camera2D`, `Camera3D`, `Texture2D`, `BoundingBox`, `Ray`, `RayCollision`.

Resource handles: `Image`, `RenderTexture`, `Wave`, `Sound`, `Music`, `Font`,
`Mesh`, `Model`, `Shader`.

`Color` provides `rgb`, `rgba`, `toU32`, `fromU32`, `withAlpha`, `fade`, and the
raylib palette constants. Vector/matrix helpers live in `Raylib.Math` and on the
value types.

## Enums

`Key`, `MouseButton`, `GamepadButton`, `GamepadAxis`, `ConfigFlags`,
`TraceLogLevel`, `TextureFilter`, `BlendMode`, `CameraProjection`, `CameraMode`,
`Gesture`.

## Core

```
initWindow, closeWindow, windowShouldClose, withWindow
setTargetFPS, getFPS, getFrameTime, getTime
beginDrawing, endDrawing, clearBackground, takeScreenshot
setWindowTitle, setWindowSize, setWindowPosition, setWindowState,
setConfigFlags, setWindowOpacity
isWindowReady, isWindowFullscreen, isWindowHidden, isWindowMinimized,
isWindowMaximized, isWindowFocused, isWindowResized, isWindowState
toggleFullscreen, maximizeWindow, minimizeWindow, restoreWindow
clearWindowState, setWindowMinSize, setWindowMaxSize, setWindowFocused,
setWindowIcon
getScreenWidth, getScreenHeight, getRenderWidth, getRenderHeight
getWindowPosition, getCurrentMonitor
getMonitorCount, getMonitorWidth, getMonitorHeight,
getMonitorRefreshRate, getMonitorPosition, getMonitorPhysicalWidth,
getMonitorPhysicalHeight, getMonitorName
getClipboardText, setClipboardText, getClipboardImage
setRandomSeed, getRandomValue, openURL, getApplicationDirectory
isFileDropped, setTraceLogLevel, setExitKey
```

## Input

```
isKeyDown, isKeyPressed, isKeyPressedRepeat, isKeyReleased, isKeyUp
getKeyPressed, getCharPressed
isMouseButtonDown, isMouseButtonPressed, isMouseButtonReleased, isMouseButtonUp
getMouseX, getMouseY, getMousePosition, getMouseWheelMove
setMousePosition, setMouseCursor, showCursor, hideCursor, isCursorHidden
isGamepadAvailable, isGamepadButtonDown, isGamepadButtonPressed,
isGamepadButtonReleased, isGamepadButtonUp, getGamepadButtonPressed,
getGamepadAxisCount, getGamepadAxisMovement, setGamepadMappings
getTouchX, getTouchY, getTouchPosition, getTouchPointId, getTouchPointCount
setGesturesEnabled, isGestureDetected, getGestureDetected,
getGestureHoldDuration, getGestureDragVector, getGestureDragAngle,
getGesturePinchVector, getGesturePinchAngle
```

## Shapes

```
drawPixel, drawPixelV
drawLine, drawLineV, drawLineEx
drawTriangle, drawTriangleLines
drawRectangle, drawRectangleV, drawRectangleRec, drawRectanglePro
drawRectangleGradientV, drawRectangleGradientH, drawRectangleGradientEx
drawRectangleLines, drawRectangleLinesEx
drawRectangleRounded, drawRectangleRoundedLines
drawCircle, drawCircleV, drawCircleGradient, drawCircleSector
drawCircleLines, drawCircleLinesV
drawEllipse, drawEllipseLines
drawRing, drawRingLines
drawPoly, drawPolyLines
checkCollisionRecs, checkCollisionCircles, checkCollisionCircleRec
checkCollisionPointRec, checkCollisionPointCircle,
checkCollisionPointTriangle
getCollisionRec
```

## Text and fonts

```
drawText, drawFPS, measureText, setTextLineSpacing
getFontDefault, loadFont, loadFontEx, unloadFont, isFontValid
drawTextEx, drawTextPro, measureTextEx
loadFont?, withFont
```

## Textures

```
loadImage, unloadImage, isImageValid, loadImage?, withImage
genImageColor, genImageChecked
exportImage, imageClearBackground
imageDrawPixel, imageDrawPixelV, imageDrawLine
imageDrawRectangle, imageDrawRectangleV, imageDrawRectangleRec
imageDrawCircle, imageDrawCircleV, imageDrawText
imageFlipVertical, imageFlipHorizontal
imageResize, imageCrop
imageColorTint, imageColorInvert, imageColorGrayscale
imageColorContrast, imageColorBrightness
loadTexture, loadTextureFromImage, unloadTexture
isTextureValid, setTextureFilter, loadTexture?, withTexture
drawTexture, drawTextureV, drawTextureEx, drawTextureRec, drawTexturePro
loadRenderTexture, unloadRenderTexture
beginTextureMode, endTextureMode, getRenderTextureTexture, withRenderTexture
```

## Models and 3D

```
genMeshPoly, genMeshPlane, genMeshCube, genMeshSphere, genMeshHemisphere
genMeshCylinder, genMeshCone, genMeshTorus, genMeshKnot
loadModel, loadModelFromMesh, unloadModel, unloadMesh
isModelValid, loadModel?, withModel
drawModel, drawModelEx, drawModelWires, drawModelWiresEx
getModelBoundingBox, getMeshBoundingBox, drawBoundingBox
beginMode3D, endMode3D, beginMode2D, endMode2D
drawCube, drawCubeWires, drawCubeV, drawCubeWiresV
drawSphere, drawSphereEx, drawSphereWires
drawCylinder, drawCylinderEx, drawCylinderWires, drawCylinderWiresEx
drawCapsule, drawCapsuleWires
drawPlane, drawRay, drawGrid
drawLine3D, drawPoint3D, drawTriangle3D
updateCamera, getCameraMatrix, getScreenToWorldRay
getWorldToScreen, getWorldToScreenEx, getWorldToScreen2D, getScreenToWorld2D
checkCollisionBoxes, checkCollisionBoxSphere, checkCollisionSpheres
getRayCollisionSphere, getRayCollisionBox, getRayCollisionTriangle
```

## Shaders

```
loadShader, loadShaderFromMemory, unloadShader
isShaderValid, loadShader?, loadShaderFromMemory?, withShader
beginShaderMode, endShaderMode, getShaderLocation
setShaderValueFloat, setShaderValueVec2, setShaderValueVec3,
setShaderValueVec4, setShaderValueInt, setShaderValueMatrix,
setShaderValueTexture
```

## Audio

```
initAudioDevice, closeAudioDevice, isAudioDeviceReady, setMasterVolume
makeToneWave, loadWave, unloadWave
loadSound, loadSoundFromWave, isSoundValid, unloadSound
playSound, stopSound, pauseSound, resumeSound, isSoundPlaying
setSoundVolume, setSoundPitch, setSoundPan
loadMusicStream, unloadMusicStream
playMusicStream, updateMusicStream, stopMusicStream
pauseMusicStream, resumeMusicStream, isMusicStreamPlaying
setMusicVolume, setMusicPitch, setMusicPan
getMusicTimeLength, getMusicTimePlayed
loadSound?, withSound, withMusic
```

## Math

```
lerp, clamp, degToRad, radToDeg
Matrix.identity, multiply, transpose, trace, translate, rotate, scale,
fromQuaternion
Quaternion.identity, add, sub, scale, multiply, length, normalize,
invert, fromAxisAngle, fromEuler, nlerp, transform
Vector2/3 add, sub, scale, dot, length, lengthSqr, distance, normalize
Vector3 cross, rotateByQuaternion, transform
Vector2/3 moveTowards, invert, clamp, min, max, reflect, refract
```
