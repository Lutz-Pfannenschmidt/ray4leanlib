import Raylib.Types
import Raylib.Enums

/-!
# Raw FFI surface

These are the thin `@[extern]` declarations implemented by `c/raylib_shim.c`.
Applications should normally use the modules `Raylib.Core`, `Raylib.Shapes`,
`Raylib.Text`, `Raylib.Textures`, `Raylib.Models`, and `Raylib.Audio` instead.

The C shim flattens raylib's by-value struct arguments into scalars and returns
small structures as `ByteArray`s.  That keeps the Lean ABI simple and portable.
-/
namespace Raylib

/-! ## Window and timing -/

@[extern "rlw_init_window"]
opaque initWindowRaw (width height : Int32) (title : @& String) : IO Unit
@[extern "rlw_close_window"]
opaque closeWindowRaw : IO Unit
@[extern "rlw_window_should_close"]
opaque windowShouldCloseRaw : IO Bool
@[extern "rlw_set_target_fps"]
opaque setTargetFPSRaw (fps : Int32) : IO Unit
@[extern "rlw_get_fps"]
opaque getFPSRaw : IO Int32
@[extern "rlw_get_frame_time"]
opaque getFrameTimeRaw : IO Float32
@[extern "rlw_get_time"]
opaque getTimeRaw : IO Float
@[extern "rlw_begin_drawing"]
opaque beginDrawingRaw : IO Unit
@[extern "rlw_end_drawing"]
opaque endDrawingRaw : IO Unit
@[extern "rlw_clear_background"]
opaque clearBackgroundRaw (color : UInt32) : IO Unit
@[extern "rlw_take_screenshot"]
opaque takeScreenshotRaw (fileName : @& String) : IO Unit
@[extern "rlw_set_window_title"]
opaque setWindowTitleRaw (title : @& String) : IO Unit
@[extern "rlw_set_window_size"]
opaque setWindowSizeRaw (width height : Int32) : IO Unit
@[extern "rlw_set_window_position"]
opaque setWindowPositionRaw (x y : Int32) : IO Unit
@[extern "rlw_set_window_state"]
opaque setWindowStateRaw (flags : ConfigFlags) : IO Unit
@[extern "rlw_set_config_flags"]
opaque setConfigFlagsRaw (flags : ConfigFlags) : IO Unit
@[extern "rlw_is_window_ready"]
opaque isWindowReadyRaw : IO Bool
@[extern "rlw_is_window_fullscreen"]
opaque isWindowFullscreenRaw : IO Bool
@[extern "rlw_is_window_hidden"]
opaque isWindowHiddenRaw : IO Bool
@[extern "rlw_is_window_minimized"]
opaque isWindowMinimizedRaw : IO Bool
@[extern "rlw_is_window_maximized"]
opaque isWindowMaximizedRaw : IO Bool
@[extern "rlw_is_window_focused"]
opaque isWindowFocusedRaw : IO Bool
@[extern "rlw_is_window_resized"]
opaque isWindowResizedRaw : IO Bool
@[extern "rlw_toggle_fullscreen"]
opaque toggleFullscreenRaw : IO Unit
@[extern "rlw_maximize_window"]
opaque maximizeWindowRaw : IO Unit
@[extern "rlw_minimize_window"]
opaque minimizeWindowRaw : IO Unit
@[extern "rlw_restore_window"]
opaque restoreWindowRaw : IO Unit
@[extern "rlw_set_window_opacity"]
opaque setWindowOpacityRaw (opacity : Float32) : IO Unit
@[extern "rlw_get_screen_width"]
opaque getScreenWidthRaw : IO Int32
@[extern "rlw_get_screen_height"]
opaque getScreenHeightRaw : IO Int32
@[extern "rlw_get_render_width"]
opaque getRenderWidthRaw : IO Int32
@[extern "rlw_get_render_height"]
opaque getRenderHeightRaw : IO Int32
@[extern "rlw_get_monitor_count"]
opaque getMonitorCountRaw : IO Int32
@[extern "rlw_get_monitor_width"]
opaque getMonitorWidthRaw (monitor : Int32) : IO Int32
@[extern "rlw_get_monitor_height"]
opaque getMonitorHeightRaw (monitor : Int32) : IO Int32
@[extern "rlw_get_monitor_refresh_rate"]
opaque getMonitorRefreshRateRaw (monitor : Int32) : IO Int32
@[extern "rlw_set_trace_log_level"]
opaque setTraceLogLevelRaw (level : TraceLogLevel) : IO Unit
@[extern "rlw_set_exit_key"]
opaque setExitKeyRaw (key : Key) : IO Unit

/-! ## Input -/

@[extern "rlw_is_key_down"]
opaque isKeyDownRaw (key : Key) : Bool
@[extern "rlw_is_key_pressed"]
opaque isKeyPressedRaw (key : Key) : Bool
@[extern "rlw_is_key_pressed_repeat"]
opaque isKeyPressedRepeatRaw (key : Key) : Bool
@[extern "rlw_is_key_released"]
opaque isKeyReleasedRaw (key : Key) : Bool
@[extern "rlw_is_key_up"]
opaque isKeyUpRaw (key : Key) : Bool
@[extern "rlw_get_key_pressed"]
opaque getKeyPressedRaw : IO Key
@[extern "rlw_get_char_pressed"]
opaque getCharPressedRaw : IO UInt32
@[extern "rlw_is_mouse_button_down"]
opaque isMouseButtonDownRaw (button : MouseButton) : Bool
@[extern "rlw_is_mouse_button_pressed"]
opaque isMouseButtonPressedRaw (button : MouseButton) : Bool
@[extern "rlw_is_mouse_button_released"]
opaque isMouseButtonReleasedRaw (button : MouseButton) : Bool
@[extern "rlw_is_mouse_button_up"]
opaque isMouseButtonUpRaw (button : MouseButton) : Bool
@[extern "rlw_get_mouse_x"]
opaque getMouseXRaw : IO Int32
@[extern "rlw_get_mouse_y"]
opaque getMouseYRaw : IO Int32
@[extern "rlw_get_mouse_wheel_move"]
opaque getMouseWheelMoveRaw : IO Float32
@[extern "rlw_set_mouse_position"]
opaque setMousePositionRaw (x y : Int32) : IO Unit
@[extern "rlw_set_mouse_cursor"]
opaque setMouseCursorRaw (cursor : Int32) : IO Unit
@[extern "rlw_show_cursor"]
opaque showCursorRaw : IO Unit
@[extern "rlw_hide_cursor"]
opaque hideCursorRaw : IO Unit
@[extern "rlw_is_cursor_hidden"]
opaque isCursorHiddenRaw : IO Bool

/-! ## Shapes and collision -/

@[extern "rlw_draw_pixel"]
opaque drawPixelRaw (x y : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_pixel_v"]
opaque drawPixelVRaw (x y : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_line"]
opaque drawLineRaw (x1 y1 x2 y2 : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_line_v"]
opaque drawLineVRaw (x1 y1 x2 y2 : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_line_ex"]
opaque drawLineExRaw (x1 y1 x2 y2 thick : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_triangle"]
opaque drawTriangleRaw (x1 y1 x2 y2 x3 y3 : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_triangle_lines"]
opaque drawTriangleLinesRaw (x1 y1 x2 y2 x3 y3 : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_rectangle"]
opaque drawRectangleRaw (x y width height : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_rectangle_v"]
opaque drawRectangleVRaw (x y width height : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_rectangle_rec"]
opaque drawRectangleRecRaw (x y width height : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_rectangle_pro"]
opaque drawRectangleProRaw (x y width height ox oy rotation : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_rectangle_gradient_v"]
opaque drawRectangleGradientVRaw (x y width height : Int32) (top bottom : UInt32) : IO Unit
@[extern "rlw_draw_rectangle_gradient_h"]
opaque drawRectangleGradientHRaw (x y width height : Int32) (left right : UInt32) : IO Unit
@[extern "rlw_draw_rectangle_gradient_ex"]
opaque drawRectangleGradientExRaw (x y width height : Float32) (c1 c2 c3 c4 : UInt32) : IO Unit
@[extern "rlw_draw_rectangle_lines"]
opaque drawRectangleLinesRaw (x y width height : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_rectangle_lines_ex"]
opaque drawRectangleLinesExRaw (x y width height thick : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_rectangle_rounded"]
opaque drawRectangleRoundedRaw (x y width height roundness : Float32) (segments : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_rectangle_rounded_lines"]
opaque drawRectangleRoundedLinesRaw (x y width height roundness : Float32) (segments : Int32) (thick : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_circle"]
opaque drawCircleRaw (x y radius : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_circle_v"]
opaque drawCircleVRaw (x y radius : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_circle_gradient"]
opaque drawCircleGradientRaw (x y radius : Float32) (inner outer : UInt32) : IO Unit
@[extern "rlw_draw_circle_sector"]
opaque drawCircleSectorRaw (x y radius startAngle endAngle : Float32) (segments : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_circle_lines"]
opaque drawCircleLinesRaw (x y radius : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_circle_lines_v"]
opaque drawCircleLinesVRaw (x y radius : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_ellipse"]
opaque drawEllipseRaw (x y radiusH radiusV : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_ellipse_lines"]
opaque drawEllipseLinesRaw (x y radiusH radiusV : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_ring"]
opaque drawRingRaw (x y innerRadius outerRadius startAngle endAngle : Float32) (segments : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_ring_lines"]
opaque drawRingLinesRaw (x y innerRadius outerRadius startAngle endAngle : Float32) (segments : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_poly"]
opaque drawPolyRaw (x y : Float32) (sides : Int32) (radius rotation : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_poly_lines"]
opaque drawPolyLinesRaw (x y : Float32) (sides : Int32) (radius rotation : Float32) (color : UInt32) : IO Unit
@[extern "rlw_check_collision_recs"]
opaque checkCollisionRecsRaw (ax ay aw ah bx byy bw bh : Float32) : Bool
@[extern "rlw_check_collision_circles"]
opaque checkCollisionCirclesRaw (x1 y1 r1 x2 y2 r2 : Float32) : Bool
@[extern "rlw_check_collision_circle_rec"]
opaque checkCollisionCircleRecRaw (x y radius rx ry rw rh : Float32) : Bool
@[extern "rlw_check_collision_point_rec"]
opaque checkCollisionPointRecRaw (px py rx ry rw rh : Float32) : Bool
@[extern "rlw_check_collision_point_circle"]
opaque checkCollisionPointCircleRaw (px py cx cy radius : Float32) : Bool
@[extern "rlw_check_collision_point_triangle"]
opaque checkCollisionPointTriangleRaw (px py x1 y1 x2 y2 x3 y3 : Float32) : Bool
@[extern "rlw_get_collision_rec"]
opaque getCollisionRecRaw (ax ay aw ah bx byy bw bh : Float32) : IO ByteArray

/-! ## Text -/

@[extern "rlw_draw_text"]
opaque drawTextRaw (text : @& String) (x y size : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_fps"]
opaque drawFPSRaw (x y : Int32) : IO Unit
@[extern "rlw_measure_text"]
opaque measureTextRaw (text : @& String) (size : Int32) : Int32
@[extern "rlw_set_text_line_spacing"]
opaque setTextLineSpacingRaw (spacing : Int32) : IO Unit

/-! ## Images, textures and render textures -/

@[extern "rlw_load_image"]
opaque loadImageRaw (fileName : @& String) : IO USize
@[extern "rlw_unload_image"]
opaque unloadImageRaw (image : USize) : IO Unit
@[extern "rlw_is_image_valid"]
opaque isImageValidRaw (image : USize) : Bool
@[extern "rlw_gen_image_color"]
opaque genImageColorRaw (width height : Int32) (color : UInt32) : IO USize
@[extern "rlw_gen_image_checked"]
opaque genImageCheckedRaw (width height : Int32) (checksX checksY : Int32) (col1 col2 : UInt32) : IO USize
@[extern "rlw_export_image"]
opaque exportImageRaw (image : USize) (fileName : @& String) : IO Bool
@[extern "rlw_image_clear_background"]
opaque imageClearBackgroundRaw (image : USize) (color : UInt32) : IO Unit
@[extern "rlw_image_draw_pixel"]
opaque imageDrawPixelRaw (image : USize) (x y : Int32) (color : UInt32) : IO Unit
@[extern "rlw_image_draw_pixel_v"]
opaque imageDrawPixelVRaw (image : USize) (x y : Float32) (color : UInt32) : IO Unit
@[extern "rlw_image_draw_line"]
opaque imageDrawLineRaw (image : USize) (x1 y1 x2 y2 : Int32) (color : UInt32) : IO Unit
@[extern "rlw_image_draw_rectangle"]
opaque imageDrawRectangleRaw (image : USize) (x y width height : Int32) (color : UInt32) : IO Unit
@[extern "rlw_image_draw_rectangle_v"]
opaque imageDrawRectangleVRaw (image : USize) (x y width height : Float32) (color : UInt32) : IO Unit
@[extern "rlw_image_draw_rectangle_rec"]
opaque imageDrawRectangleRecRaw (image : USize) (x y width height : Float32) (color : UInt32) : IO Unit
@[extern "rlw_image_draw_circle"]
opaque imageDrawCircleRaw (image : USize) (x y radius : Float32) (color : UInt32) : IO Unit
@[extern "rlw_image_draw_circle_v"]
opaque imageDrawCircleVRaw (image : USize) (x y radius : Float32) (color : UInt32) : IO Unit
@[extern "rlw_image_draw_text"]
opaque imageDrawTextRaw (image : USize) (text : @& String) (x y size : Int32) (color : UInt32) : IO Unit
@[extern "rlw_image_flip_vertical"]
opaque imageFlipVerticalRaw (image : USize) : IO Unit
@[extern "rlw_image_flip_horizontal"]
opaque imageFlipHorizontalRaw (image : USize) : IO Unit
@[extern "rlw_image_resize"]
opaque imageResizeRaw (image : USize) (width height : Int32) : IO Unit
@[extern "rlw_image_crop"]
opaque imageCropRaw (image : USize) (x y width height : Float32) : IO Unit
@[extern "rlw_image_color_tint"]
opaque imageColorTintRaw (image : USize) (color : UInt32) : IO Unit
@[extern "rlw_image_color_invert"]
opaque imageColorInvertRaw (image : USize) : IO Unit
@[extern "rlw_image_color_grayscale"]
opaque imageColorGrayscaleRaw (image : USize) : IO Unit
@[extern "rlw_image_color_contrast"]
opaque imageColorContrastRaw (image : USize) (contrast : Float32) : IO Unit
@[extern "rlw_image_color_brightness"]
opaque imageColorBrightnessRaw (image : USize) (brightness : Int32) : IO Unit
@[extern "rlw_load_texture"]
opaque loadTextureRaw (fileName : @& String) : IO ByteArray
@[extern "rlw_load_texture_from_image"]
opaque loadTextureFromImageRaw (image : USize) : IO ByteArray
@[extern "rlw_unload_texture"]
opaque unloadTextureRaw (id : UInt32) (width height : Int32) : IO Unit
@[extern "rlw_is_texture_valid"]
opaque isTextureValidRaw (id : UInt32) (width height : Int32) : Bool
@[extern "rlw_set_texture_filter"]
opaque setTextureFilterRaw (id : UInt32) (width height filter : Int32) : IO Unit
@[extern "rlw_draw_texture"]
opaque drawTextureRaw (id : UInt32) (width height x y : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_texture_v"]
opaque drawTextureVRaw (id : UInt32) (width height : Int32) (x y : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_texture_ex"]
opaque drawTextureExRaw (id : UInt32) (width height : Int32) (x y rotation scale : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_texture_rec"]
opaque drawTextureRecRaw (id : UInt32) (width height : Int32) (sx sy sw sh x y : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_texture_pro"]
opaque drawTextureProRaw (id : UInt32) (width height : Int32)
  (sx sy sw sh dx dy dw dh ox oy rotation : Float32) (color : UInt32) : IO Unit
@[extern "rlw_load_render_texture"]
opaque loadRenderTextureRaw (width height : Int32) : IO USize
@[extern "rlw_unload_render_texture"]
opaque unloadRenderTextureRaw (target : USize) : IO Unit
@[extern "rlw_begin_texture_mode"]
opaque beginTextureModeRaw (target : USize) : IO Unit
@[extern "rlw_end_texture_mode"]
opaque endTextureModeRaw : IO Unit
@[extern "rlw_get_render_texture_texture"]
opaque getRenderTextureTextureRaw (target : USize) : IO ByteArray

/-! ## 3D camera and primitives -/

@[extern "rlw_begin_mode_3d"]
opaque beginMode3DRaw (px py pz tx ty tz ux uy uz fovy : Float32) (projection : CameraProjection) : IO Unit
@[extern "rlw_end_mode_3d"]
opaque endMode3DRaw : IO Unit
@[extern "rlw_begin_mode_2d"]
opaque beginMode2DRaw (ox oy tx ty rotation zoom : Float32) : IO Unit
@[extern "rlw_end_mode_2d"]
opaque endMode2DRaw : IO Unit
@[extern "rlw_draw_cube"]
opaque drawCubeRaw (x y z width height length : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_cube_wires"]
opaque drawCubeWiresRaw (x y z width height length : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_cube_v"]
opaque drawCubeVRaw (x y z width height length : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_cube_wires_v"]
opaque drawCubeWiresVRaw (x y z width height length : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_sphere"]
opaque drawSphereRaw (x y z radius : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_sphere_ex"]
opaque drawSphereExRaw (x y z radius rings slices : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_sphere_wires"]
opaque drawSphereWiresRaw (x y z radius rings slices : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_cylinder"]
opaque drawCylinderRaw (x y z radiusTop radiusBottom height : Float32) (slices : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_cylinder_ex"]
opaque drawCylinderExRaw (x1 y1 z1 x2 y2 z2 startRadius endRadius : Float32) (sides : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_cylinder_wires"]
opaque drawCylinderWiresRaw (x y z radiusTop radiusBottom height : Float32) (slices : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_cylinder_wires_ex"]
opaque drawCylinderWiresExRaw (x1 y1 z1 x2 y2 z2 startRadius endRadius : Float32) (sides : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_capsule"]
opaque drawCapsuleRaw (x1 y1 z1 x2 y2 z2 radius : Float32) (rings slices : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_capsule_wires"]
opaque drawCapsuleWiresRaw (x1 y1 z1 x2 y2 z2 radius : Float32) (rings slices : Int32) (color : UInt32) : IO Unit
@[extern "rlw_draw_plane"]
opaque drawPlaneRaw (x y z width height : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_ray"]
opaque drawRayRaw (px py pz dx dy dz : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_grid"]
opaque drawGridRaw (slices : Int32) (spacing : Float32) : IO Unit
@[extern "rlw_draw_line_3d"]
opaque drawLine3DRaw (x1 y1 z1 x2 y2 z2 : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_point_3d"]
opaque drawPoint3DRaw (x y z : Float32) (color : UInt32) : IO Unit
@[extern "rlw_draw_triangle_3d"]
opaque drawTriangle3DRaw (x1 y1 z1 x2 y2 z2 x3 y3 z3 : Float32) (color : UInt32) : IO Unit
@[extern "rlw_check_collision_spheres"]
opaque checkCollisionSpheresRaw (x1 y1 z1 r1 x2 y2 z2 r2 : Float32) : Bool

/-! ## Audio -/

@[extern "rlw_init_audio_device"]
opaque initAudioDeviceRaw : IO Unit
@[extern "rlw_close_audio_device"]
opaque closeAudioDeviceRaw : IO Unit
@[extern "rlw_is_audio_device_ready"]
opaque isAudioDeviceReadyRaw : IO Bool
@[extern "rlw_set_master_volume"]
opaque setMasterVolumeRaw (volume : Float32) : IO Unit
@[extern "rlw_make_tone_wave"]
opaque makeToneWaveRaw (frequency duration : Float32) (sampleRate : UInt32) : IO USize
@[extern "rlw_load_wave"]
opaque loadWaveRaw (fileName : @& String) : IO USize
@[extern "rlw_unload_wave"]
opaque unloadWaveRaw (wave : USize) : IO Unit
@[extern "rlw_load_sound"]
opaque loadSoundRaw (fileName : @& String) : IO USize
@[extern "rlw_load_sound_from_wave"]
opaque loadSoundFromWaveRaw (wave : USize) : IO USize
@[extern "rlw_is_sound_valid"]
opaque isSoundValidRaw (sound : USize) : Bool
@[extern "rlw_unload_sound"]
opaque unloadSoundRaw (sound : USize) : IO Unit
@[extern "rlw_play_sound"]
opaque playSoundRaw (sound : USize) : IO Unit
@[extern "rlw_stop_sound"]
opaque stopSoundRaw (sound : USize) : IO Unit
@[extern "rlw_pause_sound"]
opaque pauseSoundRaw (sound : USize) : IO Unit
@[extern "rlw_resume_sound"]
opaque resumeSoundRaw (sound : USize) : IO Unit
@[extern "rlw_is_sound_playing"]
opaque isSoundPlayingRaw (sound : USize) : Bool
@[extern "rlw_set_sound_volume"]
opaque setSoundVolumeRaw (sound : USize) (volume : Float32) : IO Unit
@[extern "rlw_set_sound_pitch"]
opaque setSoundPitchRaw (sound : USize) (pitch : Float32) : IO Unit
@[extern "rlw_set_sound_pan"]
opaque setSoundPanRaw (sound : USize) (pan : Float32) : IO Unit
@[extern "rlw_load_music_stream"]
opaque loadMusicStreamRaw (fileName : @& String) : IO USize
@[extern "rlw_unload_music_stream"]
opaque unloadMusicStreamRaw (music : USize) : IO Unit
@[extern "rlw_play_music_stream"]
opaque playMusicStreamRaw (music : USize) : IO Unit
@[extern "rlw_update_music_stream"]
opaque updateMusicStreamRaw (music : USize) : IO Unit
@[extern "rlw_stop_music_stream"]
opaque stopMusicStreamRaw (music : USize) : IO Unit
@[extern "rlw_pause_music_stream"]
opaque pauseMusicStreamRaw (music : USize) : IO Unit
@[extern "rlw_resume_music_stream"]
opaque resumeMusicStreamRaw (music : USize) : IO Unit
@[extern "rlw_is_music_stream_playing"]
opaque isMusicStreamPlayingRaw (music : USize) : Bool
@[extern "rlw_set_music_volume"]
opaque setMusicVolumeRaw (music : USize) (volume : Float32) : IO Unit
@[extern "rlw_set_music_pitch"]
opaque setMusicPitchRaw (music : USize) (pitch : Float32) : IO Unit
@[extern "rlw_set_music_pan"]
opaque setMusicPanRaw (music : USize) (pan : Float32) : IO Unit
@[extern "rlw_get_music_time_length"]
opaque getMusicTimeLengthRaw (music : USize) : Float32
@[extern "rlw_get_music_time_played"]
opaque getMusicTimePlayedRaw (music : USize) : Float32

/-! ## Fonts -/

@[extern "rlw_get_font_default"]
opaque getFontDefaultRaw : IO USize
@[extern "rlw_load_font"]
opaque loadFontRaw (fileName : @& String) : IO USize
@[extern "rlw_load_font_ex"]
opaque loadFontExRaw (fileName : @& String) (size : Int32) : IO USize
@[extern "rlw_unload_font"]
opaque unloadFontRaw (font : USize) : IO Unit
@[extern "rlw_is_font_valid"]
opaque isFontValidRaw (font : USize) : Bool
@[extern "rlw_draw_text_ex"]
opaque drawTextExRaw (font : USize) (text : @& String)
  (x y size spacing : Float32) (tint : UInt32) : IO Unit
@[extern "rlw_draw_text_pro"]
opaque drawTextProRaw (font : USize) (text : @& String)
  (x y ox oy rotation size spacing : Float32) (tint : UInt32) : IO Unit
@[extern "rlw_measure_text_ex"]
opaque measureTextExRaw (font : USize) (text : @& String)
  (size spacing : Float32) : IO ByteArray

/-! ## Meshes and models -/

@[extern "rlw_gen_mesh_poly"]
opaque genMeshPolyRaw (sides : Int32) (radius : Float32) : IO USize
@[extern "rlw_gen_mesh_plane"]
opaque genMeshPlaneRaw (width length : Float32) (resX resZ : Int32) : IO USize
@[extern "rlw_gen_mesh_cube"]
opaque genMeshCubeRaw (width height length : Float32) : IO USize
@[extern "rlw_gen_mesh_sphere"]
opaque genMeshSphereRaw (radius : Float32) (rings slices : Int32) : IO USize
@[extern "rlw_gen_mesh_hemisphere"]
opaque genMeshHemisphereRaw (radius : Float32) (rings slices : Int32) : IO USize
@[extern "rlw_gen_mesh_cylinder"]
opaque genMeshCylinderRaw (radius height : Float32) (slices : Int32) : IO USize
@[extern "rlw_gen_mesh_cone"]
opaque genMeshConeRaw (radius height : Float32) (slices : Int32) : IO USize
@[extern "rlw_gen_mesh_torus"]
opaque genMeshTorusRaw (radius size : Float32) (radSeg sides : Int32) : IO USize
@[extern "rlw_gen_mesh_knot"]
opaque genMeshKnotRaw (radius size : Float32) (radSeg sides : Int32) : IO USize
@[extern "rlw_load_model"]
opaque loadModelRaw (fileName : @& String) : IO USize
@[extern "rlw_load_model_from_mesh"]
opaque loadModelFromMeshRaw (mesh : USize) : IO USize
@[extern "rlw_unload_model"]
opaque unloadModelRaw (model : USize) : IO Unit
@[extern "rlw_unload_mesh"]
opaque unloadMeshRaw (mesh : USize) : IO Unit
@[extern "rlw_is_model_valid"]
opaque isModelValidRaw (model : USize) : Bool
@[extern "rlw_draw_model"]
opaque drawModelRaw (model : USize) (x y z : Float32) (scale : Float32) (tint : UInt32) : IO Unit
@[extern "rlw_draw_model_ex"]
opaque drawModelExRaw (model : USize) (x y z : Float32)
  (ax ay az : Float32) (angle : Float32) (sx sy sz : Float32) (tint : UInt32) : IO Unit
@[extern "rlw_draw_model_wires"]
opaque drawModelWiresRaw (model : USize) (x y z : Float32) (scale : Float32) (tint : UInt32) : IO Unit
@[extern "rlw_draw_model_wires_ex"]
opaque drawModelWiresExRaw (model : USize) (x y z : Float32)
  (ax ay az : Float32) (angle : Float32) (sx sy sz : Float32) (tint : UInt32) : IO Unit
@[extern "rlw_get_model_bounding_box"]
opaque getModelBoundingBoxRaw (model : USize) : IO ByteArray
@[extern "rlw_get_mesh_bounding_box"]
opaque getMeshBoundingBoxRaw (mesh : USize) : IO ByteArray
@[extern "rlw_draw_bounding_box"]
opaque drawBoundingBoxRaw (x1 y1 z1 x2 y2 z2 : Float32) (color : UInt32) : IO Unit

/-! ## Shaders -/

@[extern "rlw_load_shader"]
opaque loadShaderRaw (vsFileName fsFileName : @& String) : IO USize
@[extern "rlw_load_shader_from_memory"]
opaque loadShaderFromMemoryRaw (vsCode fsCode : @& String) : IO USize
@[extern "rlw_unload_shader"]
opaque unloadShaderRaw (shader : USize) : IO Unit
@[extern "rlw_is_shader_valid"]
opaque isShaderValidRaw (shader : USize) : Bool
@[extern "rlw_begin_shader_mode"]
opaque beginShaderModeRaw (shader : USize) : IO Unit
@[extern "rlw_end_shader_mode"]
opaque endShaderModeRaw : IO Unit
@[extern "rlw_get_shader_location"]
opaque getShaderLocationRaw (shader : USize) (name : @& String) : Int32
@[extern "rlw_set_shader_value_float"]
opaque setShaderValueFloatRaw (shader : USize) (loc : Int32) (value : Float32) : IO Unit
@[extern "rlw_set_shader_value_vec2"]
opaque setShaderValueVec2Raw (shader : USize) (loc : Int32) (x y : Float32) : IO Unit
@[extern "rlw_set_shader_value_vec3"]
opaque setShaderValueVec3Raw (shader : USize) (loc : Int32) (x y z : Float32) : IO Unit
@[extern "rlw_set_shader_value_vec4"]
opaque setShaderValueVec4Raw (shader : USize) (loc : Int32) (x y z w : Float32) : IO Unit
@[extern "rlw_set_shader_value_int"]
opaque setShaderValueIntRaw (shader : USize) (loc : Int32) (value : Int32) : IO Unit
@[extern "rlw_set_shader_value_matrix"]
opaque setShaderValueMatrixRaw (shader : USize) (loc : Int32)
  (m0 m4 m8 m12 m1 m5 m9 m13 m2 m6 m10 m14 m3 m7 m11 m15 : Float32) : IO Unit
@[extern "rlw_set_shader_value_texture"]
opaque setShaderValueTextureRaw (shader : USize) (loc : Int32) (texture : Texture2D) : IO Unit

/-! ## Cameras and 3D collision -/

@[extern "rlw_update_camera"]
opaque updateCameraRaw (px py pz : Float32) (tx ty tz : Float32) (ux uy uz : Float32)
  (fovy : Float32) (projection mode : Int32) : IO ByteArray
@[extern "rlw_get_camera_matrix"]
opaque getCameraMatrixRaw (px py pz : Float32) (tx ty tz : Float32) (ux uy uz : Float32)
  (fovy : Float32) (projection : Int32) : IO ByteArray
@[extern "rlw_get_screen_to_world_ray"]
opaque getScreenToWorldRayRaw (px py pz : Float32) (tx ty tz : Float32) (ux uy uz : Float32)
  (fovy : Float32) (projection : Int32) (x y : Float32) : IO ByteArray
@[extern "rlw_get_world_to_screen"]
opaque getWorldToScreenRaw (px py pz : Float32) (tx ty tz : Float32) (ux uy uz : Float32)
  (fovy : Float32) (projection : Int32) (x y z : Float32) : IO ByteArray
@[extern "rlw_get_world_to_screen_ex"]
opaque getWorldToScreenExRaw (px py pz : Float32) (tx ty tz : Float32) (ux uy uz : Float32)
  (fovy : Float32) (projection : Int32) (x y z : Float32) (width height : Int32) : IO ByteArray
@[extern "rlw_get_world_to_screen_2d"]
opaque getWorldToScreen2DRaw (ox oy tx ty rotation zoom : Float32)
  (x y : Float32) : IO ByteArray
@[extern "rlw_get_screen_to_world_2d"]
opaque getScreenToWorld2DRaw (ox oy tx ty rotation zoom : Float32)
  (x y : Float32) : IO ByteArray
@[extern "rlw_check_collision_boxes"]
opaque checkCollisionBoxesRaw (aMinX aMinY aMinZ aMaxX aMaxY aMaxZ
  bMinX bMinY bMinZ bMaxX bMaxY bMaxZ : Float32) : Bool
@[extern "rlw_check_collision_box_sphere"]
opaque checkCollisionBoxSphereRaw (minX minY minZ maxX maxY maxZ
  cx cy cz radius : Float32) : Bool
@[extern "rlw_get_ray_collision_sphere"]
opaque getRayCollisionSphereRaw (px py pz dx dy dz cx cy cz radius : Float32) : IO ByteArray
@[extern "rlw_get_ray_collision_box"]
opaque getRayCollisionBoxRaw (px py pz dx dy dz
  minX minY minZ maxX maxY maxZ : Float32) : IO ByteArray
@[extern "rlw_get_ray_collision_triangle"]
opaque getRayCollisionTriangleRaw (px py pz dx dy dz
  x1 y1 z1 x2 y2 z2 x3 y3 z3 : Float32) : IO ByteArray

/-! ## Gamepad, touch and gestures -/

@[extern "rlw_is_gamepad_available"]
opaque isGamepadAvailableRaw (gamepad : Int32) : Bool
@[extern "rlw_is_gamepad_button_down"]
opaque isGamepadButtonDownRaw (gamepad button : Int32) : Bool
@[extern "rlw_is_gamepad_button_pressed"]
opaque isGamepadButtonPressedRaw (gamepad button : Int32) : Bool
@[extern "rlw_is_gamepad_button_released"]
opaque isGamepadButtonReleasedRaw (gamepad button : Int32) : Bool
@[extern "rlw_is_gamepad_button_up"]
opaque isGamepadButtonUpRaw (gamepad button : Int32) : Bool
@[extern "rlw_get_gamepad_button_pressed"]
opaque getGamepadButtonPressedRaw : Unit → Int32
@[extern "rlw_get_gamepad_axis_count"]
opaque getGamepadAxisCountRaw (gamepad : Int32) : Int32
@[extern "rlw_get_gamepad_axis_movement"]
opaque getGamepadAxisMovementRaw (gamepad axis : Int32) : Float32
@[extern "rlw_set_gamepad_mappings"]
opaque setGamepadMappingsRaw (mappings : @& String) : Int32
@[extern "rlw_get_touch_x"]
opaque getTouchXRaw : IO Int32
@[extern "rlw_get_touch_y"]
opaque getTouchYRaw : IO Int32
@[extern "rlw_get_touch_point_id"]
opaque getTouchPointIdRaw (index : Int32) : Int32
@[extern "rlw_get_touch_point_count"]
opaque getTouchPointCountRaw : IO Int32
@[extern "rlw_get_touch_position"]
opaque getTouchPositionRaw (index : Int32) : IO ByteArray
@[extern "rlw_set_gestures_enabled"]
opaque setGesturesEnabledRaw (flags : Gesture) : IO Unit
@[extern "rlw_is_gesture_detected"]
opaque isGestureDetectedRaw (gesture : Gesture) : Bool
@[extern "rlw_get_gesture_detected"]
opaque getGestureDetectedRaw : IO Int32
@[extern "rlw_get_gesture_hold_duration"]
opaque getGestureHoldDurationRaw : IO Float32
@[extern "rlw_get_gesture_drag_angle"]
opaque getGestureDragAngleRaw : IO Float32
@[extern "rlw_get_gesture_pinch_angle"]
opaque getGesturePinchAngleRaw : IO Float32
@[extern "rlw_get_gesture_drag_vector"]
opaque getGestureDragVectorRaw : Unit → IO ByteArray
@[extern "rlw_get_gesture_pinch_vector"]
opaque getGesturePinchVectorRaw : Unit → IO ByteArray

/-! ## Window, clipboard and random extras -/

@[extern "rlw_get_window_position"]
opaque getWindowPositionRaw : IO ByteArray
@[extern "rlw_get_current_monitor"]
opaque getCurrentMonitorRaw : IO Int32
@[extern "rlw_get_monitor_position"]
opaque getMonitorPositionRaw (monitor : Int32) : IO ByteArray
@[extern "rlw_get_monitor_physical_width"]
opaque getMonitorPhysicalWidthRaw (monitor : Int32) : IO Int32
@[extern "rlw_get_monitor_physical_height"]
opaque getMonitorPhysicalHeightRaw (monitor : Int32) : IO Int32
@[extern "rlw_get_monitor_name"]
opaque getMonitorNameRaw (monitor : Int32) : IO ByteArray
@[extern "rlw_set_window_min_size"]
opaque setWindowMinSizeRaw (width height : Int32) : IO Unit
@[extern "rlw_set_window_max_size"]
opaque setWindowMaxSizeRaw (width height : Int32) : IO Unit
@[extern "rlw_set_window_focused"]
opaque setWindowFocusedRaw : IO Unit
@[extern "rlw_clear_window_state"]
opaque clearWindowStateRaw (flags : ConfigFlags) : IO Unit
@[extern "rlw_is_window_state"]
opaque isWindowStateRaw (flags : ConfigFlags) : Bool
@[extern "rlw_set_window_icon"]
opaque setWindowIconRaw (image : USize) : IO Unit
@[extern "rlw_get_clipboard_text"]
opaque getClipboardTextRaw : IO ByteArray
@[extern "rlw_set_clipboard_text"]
opaque setClipboardTextRaw (text : @& String) : IO Unit
@[extern "rlw_get_clipboard_image"]
opaque getClipboardImageRaw : IO USize
@[extern "rlw_set_random_seed"]
opaque setRandomSeedRaw (seed : UInt32) : IO Unit
@[extern "rlw_get_random_value"]
opaque getRandomValueRaw (min max : Int32) : Int32
@[extern "rlw_open_url"]
opaque openURLRaw (url : @& String) : IO Unit
@[extern "rlw_get_application_directory"]
opaque getApplicationDirectoryRaw : IO ByteArray
@[extern "rlw_is_file_dropped"]
opaque isFileDroppedRaw : IO Bool

@[extern "rlw_get_gamepad_name"]
opaque getGamepadNameRaw (gamepad : Int32) : IO ByteArray
@[extern "rlw_get_key_name"]
opaque getKeyNameRaw (key : Key) : IO ByteArray

end Raylib
