# Coverage

This is a focused binding, not a 1:1 translation of all raylib 6.2 symbols.
The table lists the surface that is currently bound and exercised.

## Core

Window lifecycle, frame drawing, timing, screenshots, window state/position,
monitor queries, clipboard text/image, random values, URL opening, application
directory, file-drop detection.

## Input

Keyboard down/pressed/released/up, key repeat, next key/char, mouse buttons,
position, wheel, cursor visibility, gamepad availability/buttons/axes/mappings,
touch points, gestures.

## Shapes

Pixels, lines, triangles, rectangles, gradients, rounded rectangles, circles,
ellipses, rings, polygons, and 2D collision checks.

## Text and fonts

Default font, `drawText`, `drawTextEx`, `drawTextPro`, measurement, line spacing,
font loading, validity checks.

## Textures

Images (generate/load/draw/export/flip/resize/crop/color operations), GPU
textures, texture filters, texture drawing, render textures.

## Models and 3D

Generated meshes (poly/plane/cube/sphere/hemisphere/cylinder/cone/torus/knot),
model loading/from-mesh, model transforms, wireframes, bounding boxes, 3D primitive
drawing, cameras, camera matrices, world/screen rays, box/sphere/ray collisions.

## Audio

Audio device, generated sine wave, wave loading, sounds, playback/volume/pitch/pan,
music streams, seek/update/play state.

## Deliberately not covered

`rlgl`, `raygui`, raymath’s full matrix inverse, model animation loading, mesh
instancing, automation events, VR, and platform-specific file-drop internals.
