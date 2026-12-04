# API surface

All names are in `namespace Raylib` and are imported with `import Raylib`.

## Types

`Vector2`, `Vector3`, `Vector4`, `Rectangle`, `Color`, `Camera2D`,
`Camera3D`, `Texture2D`, `BoundingBox`, `Ray`.

Resource handles: `Image`, `RenderTexture`, `Wave`, `Sound`, `Music`.

`Color` provides `rgb`, `rgba`, `toU32`, `fromU32`, `withAlpha`, `fade`, and
the usual raylib palette constants (`rayWhite`, `lightGray`, `red`, ...).
`Vector2`/`Vector3` provide `add`, `sub`, `scale`, `dot`, `length`,
`lengthSqr`, `distance`, `normalize`; `Vector3` also provides `cross`.
`Rectangle` provides `contains` and `overlaps`.

## Enums

`Key`, `MouseButton`, `ConfigFlags`, `TraceLogLevel`, `TextureFilter`,
`BlendMode`, `CameraProjection`, `Gesture`.

## Core

```
initWindow, closeWindow, windowShouldClose, withWindow
setTargetFPS, getFPS, getFrameTime, getTime
beginDrawing, endDrawing, clearBackground, takeScreenshot
setWindowTitle, setWindowSize, setWindowPosition, setWindowState,
setConfigFlags, setWindowOpacity
isWindowReady, isWindowFullscreen, isWindowHidden, isWindowMinimized,
isWindowMaximized, isWindowFocused, isWindowResized
toggleFullscreen, maximizeWindow, minimizeWindow, restoreWindow
getScreenWidth, getScreenHeight, getRenderWidth, getRenderHeight
getMonitorCount, getMonitorWidth, getMonitorHeight, getMonitorRefreshRate
setTraceLogLevel, setExitKey
```

## Input

```
isKeyDown, isKeyPressed, isKeyPressedRepeat, isKeyReleased, isKeyUp
getKeyPressed, getCharPressed
isMouseButtonDown, isMouseButtonPressed, isMouseButtonReleased, isMouseButtonUp
getMouseX, getMouseY, getMousePosition, getMouseWheelMove
setMousePosition, setMouseCursor, showCursor, hideCursor, isCursorHidden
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

## Text

```
drawText, drawFPS, measureText, setTextLineSpacing
```

## Textures

```
loadImage, unloadImage, isImageValid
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
isTextureValid, setTextureFilter
drawTexture, drawTextureV, drawTextureEx, drawTextureRec, drawTexturePro
loadRenderTexture, unloadRenderTexture
beginTextureMode, endTextureMode, getRenderTextureTexture
```

## Models / 3D

```
beginMode3D, endMode3D, beginMode2D, endMode2D
drawCube, drawCubeWires, drawCubeV, drawCubeWiresV
drawSphere, drawSphereEx, drawSphereWires
drawCylinder, drawCylinderEx, drawCylinderWires, drawCylinderWiresEx
drawCapsule, drawCapsuleWires
drawPlane, drawRay, drawGrid
drawLine3D, drawPoint3D, drawTriangle3D
checkCollisionSpheres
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
```

## Math helpers

```
lerp, clamp, degToRad, radToDeg
```
