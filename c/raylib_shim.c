/*
 * raylib C shim for the Lean 4 bindings.
 *
 * Lean's FFI passes scalars, strings and arrays.  raylib's public API also uses
 * by-value structs, varargs and a few struct-returning functions.  This shim is the
 * single adaptation layer: it flattens structs, owns small opaque handles for
 * resources that Lean releases explicitly, and returns fixed-layout ByteArrays for
 * small value structs.
 */

#include "raylib.h"
#include "lean/lean.h"

#if RAYLIB_VERSION_MAJOR != 6 || RAYLIB_VERSION_MINOR != 2
#error "ray4lean requires raylib 6.2"
#endif

#include <math.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

static Color color_from_u32(uint32_t c) {
    Color out = {
        (unsigned char)((c >> 24) & 0xFFu),
        (unsigned char)((c >> 16) & 0xFFu),
        (unsigned char)((c >> 8) & 0xFFu),
        (unsigned char)(c & 0xFFu)
    };
    return out;
}

static Vector2 vec2(float x, float y) {
    Vector2 out = { x, y };
    return out;
}

static Vector3 vec3(float x, float y, float z) {
    Vector3 out = { x, y, z };
    return out;
}

static lean_obj_res io_ok_unit(void) {
    return lean_io_result_mk_ok(lean_box(0));
}

static lean_obj_res io_ok_bool(bool value) {
    return lean_io_result_mk_ok(lean_box(value ? 1 : 0));
}

static lean_obj_res io_ok_usize(size_t value) {
    return lean_io_result_mk_ok(lean_box_usize(value));
}

static lean_obj_res io_ok_int32(int32_t value) {
    return lean_io_result_mk_ok(lean_box_uint32((uint32_t)value));
}

static lean_obj_res io_ok_float32(float value) {
    return lean_io_result_mk_ok(lean_box_float32(value));
}

static lean_obj_res io_ok_float(double value) {
    return lean_io_result_mk_ok(lean_box_float(value));
}

static lean_obj_res io_ok_bytes(const void *data, size_t size) {
    lean_object *bytes = lean_alloc_sarray(1, size, size);
    if (size > 0) memcpy(lean_sarray_cptr(bytes), data, size);
    return lean_io_result_mk_ok(bytes);
}

static Texture2D texture_from_parts(uint32_t id, int32_t width, int32_t height) {
    Texture2D out = { id, (int)width, (int)height, 1, PIXELFORMAT_UNCOMPRESSED_R8G8B8A8 };
    return out;
}

static Image *image_alloc(Image image) {
    Image *out = (Image *)malloc(sizeof(Image));
    if (out != NULL) *out = image;
    return out;
}

static Wave *wave_alloc(Wave wave) {
    Wave *out = (Wave *)malloc(sizeof(Wave));
    if (out != NULL) *out = wave;
    return out;
}

static Sound *sound_alloc(Sound sound) {
    Sound *out = (Sound *)malloc(sizeof(Sound));
    if (out != NULL) *out = sound;
    return out;
}

static Music *music_alloc(Music music) {
    Music *out = (Music *)malloc(sizeof(Music));
    if (out != NULL) *out = music;
    return out;
}

static RenderTexture *render_texture_alloc(RenderTexture target) {
    RenderTexture *out = (RenderTexture *)malloc(sizeof(RenderTexture));
    if (out != NULL) *out = target;
    return out;
}

/* ------------------------------------------------------------------------- */
/* Window and timing                                                         */
/* ------------------------------------------------------------------------- */

LEAN_EXPORT lean_obj_res rlw_init_window(uint32_t width, uint32_t height, lean_object *title) {
    InitWindow((int)width, (int)height, lean_string_cstr(title));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_close_window(void) {
    CloseWindow();
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_window_should_close(void) {
    return io_ok_bool(WindowShouldClose());
}

LEAN_EXPORT lean_obj_res rlw_set_target_fps(int32_t fps) {
    SetTargetFPS((int)fps);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_get_fps(void) { return io_ok_int32(GetFPS()); }
LEAN_EXPORT lean_obj_res rlw_get_frame_time(void) { return io_ok_float32(GetFrameTime()); }
LEAN_EXPORT lean_obj_res rlw_get_time(void) { return io_ok_float(GetTime()); }

LEAN_EXPORT lean_obj_res rlw_begin_drawing(void) {
    BeginDrawing();
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_end_drawing(void) {
    EndDrawing();
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_clear_background(uint32_t color) {
    ClearBackground(color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_take_screenshot(lean_object *name) {
    TakeScreenshot(lean_string_cstr(name));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_window_title(lean_object *title) {
    SetWindowTitle(lean_string_cstr(title));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_window_size(int32_t width, int32_t height) {
    SetWindowSize((int)width, (int)height);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_window_position(int32_t x, int32_t y) {
    SetWindowPosition((int)x, (int)y);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_window_state(uint32_t flags) {
    SetWindowState((unsigned int)flags);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_config_flags(uint32_t flags) {
    SetConfigFlags((unsigned int)flags);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_is_window_ready(void) { return io_ok_bool(IsWindowReady()); }
LEAN_EXPORT lean_obj_res rlw_is_window_fullscreen(void) { return io_ok_bool(IsWindowFullscreen()); }
LEAN_EXPORT lean_obj_res rlw_is_window_hidden(void) { return io_ok_bool(IsWindowHidden()); }
LEAN_EXPORT lean_obj_res rlw_is_window_minimized(void) { return io_ok_bool(IsWindowMinimized()); }
LEAN_EXPORT lean_obj_res rlw_is_window_maximized(void) { return io_ok_bool(IsWindowMaximized()); }
LEAN_EXPORT lean_obj_res rlw_is_window_focused(void) { return io_ok_bool(IsWindowFocused()); }
LEAN_EXPORT lean_obj_res rlw_is_window_resized(void) { return io_ok_bool(IsWindowResized()); }

LEAN_EXPORT lean_obj_res rlw_toggle_fullscreen(void) { ToggleFullscreen(); return io_ok_unit(); }
LEAN_EXPORT lean_obj_res rlw_maximize_window(void) { MaximizeWindow(); return io_ok_unit(); }
LEAN_EXPORT lean_obj_res rlw_minimize_window(void) { MinimizeWindow(); return io_ok_unit(); }
LEAN_EXPORT lean_obj_res rlw_restore_window(void) { RestoreWindow(); return io_ok_unit(); }

LEAN_EXPORT lean_obj_res rlw_set_window_opacity(float opacity) {
    SetWindowOpacity(opacity);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_get_screen_width(void) { return io_ok_int32(GetScreenWidth()); }
LEAN_EXPORT lean_obj_res rlw_get_screen_height(void) { return io_ok_int32(GetScreenHeight()); }
LEAN_EXPORT lean_obj_res rlw_get_render_width(void) { return io_ok_int32(GetRenderWidth()); }
LEAN_EXPORT lean_obj_res rlw_get_render_height(void) { return io_ok_int32(GetRenderHeight()); }
LEAN_EXPORT lean_obj_res rlw_get_monitor_count(void) { return io_ok_int32(GetMonitorCount()); }
LEAN_EXPORT lean_obj_res rlw_get_monitor_width(int32_t monitor) { return io_ok_int32(GetMonitorWidth((int)monitor)); }
LEAN_EXPORT lean_obj_res rlw_get_monitor_height(int32_t monitor) { return io_ok_int32(GetMonitorHeight((int)monitor)); }
LEAN_EXPORT lean_obj_res rlw_get_monitor_refresh_rate(int32_t monitor) { return io_ok_int32(GetMonitorRefreshRate((int)monitor)); }

LEAN_EXPORT lean_obj_res rlw_set_trace_log_level(int32_t level) {
    SetTraceLogLevel((int)level);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_exit_key(int32_t key) {
    SetExitKey((int)key);
    return io_ok_unit();
}

/* ------------------------------------------------------------------------- */
/* Input                                                                     */
/* ------------------------------------------------------------------------- */

LEAN_EXPORT uint8_t rlw_is_key_down(int32_t key) { return IsKeyDown((int)key) ? 1 : 0; }
LEAN_EXPORT uint8_t rlw_is_key_pressed(int32_t key) { return IsKeyPressed((int)key) ? 1 : 0; }
LEAN_EXPORT uint8_t rlw_is_key_pressed_repeat(int32_t key) { return IsKeyPressedRepeat((int)key) ? 1 : 0; }
LEAN_EXPORT uint8_t rlw_is_key_released(int32_t key) { return IsKeyReleased((int)key) ? 1 : 0; }
LEAN_EXPORT uint8_t rlw_is_key_up(int32_t key) { return IsKeyUp((int)key) ? 1 : 0; }
LEAN_EXPORT lean_obj_res rlw_get_key_pressed(void) { return io_ok_int32(GetKeyPressed()); }
LEAN_EXPORT lean_obj_res rlw_get_char_pressed(void) { return lean_io_result_mk_ok(lean_box_uint32((uint32_t)GetCharPressed())); }

LEAN_EXPORT uint8_t rlw_is_mouse_button_down(int32_t button) { return IsMouseButtonDown((int)button) ? 1 : 0; }
LEAN_EXPORT uint8_t rlw_is_mouse_button_pressed(int32_t button) { return IsMouseButtonPressed((int)button) ? 1 : 0; }
LEAN_EXPORT uint8_t rlw_is_mouse_button_released(int32_t button) { return IsMouseButtonReleased((int)button) ? 1 : 0; }
LEAN_EXPORT uint8_t rlw_is_mouse_button_up(int32_t button) { return IsMouseButtonUp((int)button) ? 1 : 0; }
LEAN_EXPORT lean_obj_res rlw_get_mouse_x(void) { return io_ok_int32(GetMouseX()); }
LEAN_EXPORT lean_obj_res rlw_get_mouse_y(void) { return io_ok_int32(GetMouseY()); }
LEAN_EXPORT lean_obj_res rlw_get_mouse_wheel_move(void) { return io_ok_float32(GetMouseWheelMove()); }

LEAN_EXPORT lean_obj_res rlw_set_mouse_position(int32_t x, int32_t y) {
    SetMousePosition((int)x, (int)y);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_mouse_cursor(int32_t cursor) {
    SetMouseCursor((int)cursor);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_show_cursor(void) { ShowCursor(); return io_ok_unit(); }
LEAN_EXPORT lean_obj_res rlw_hide_cursor(void) { HideCursor(); return io_ok_unit(); }
LEAN_EXPORT lean_obj_res rlw_is_cursor_hidden(void) { return io_ok_bool(IsCursorHidden()); }

/* ------------------------------------------------------------------------- */
/* Shapes                                                                    */
/* ------------------------------------------------------------------------- */

LEAN_EXPORT lean_obj_res rlw_draw_pixel(int32_t x, int32_t y, uint32_t color) {
    DrawPixel((int)x, (int)y, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_pixel_v(float x, float y, uint32_t color) {
    DrawPixelV(vec2(x, y), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_line(int32_t x1, int32_t y1, int32_t x2, int32_t y2, uint32_t color) {
    DrawLine((int)x1, (int)y1, (int)x2, (int)y2, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_line_v(float x1, float y1, float x2, float y2, uint32_t color) {
    DrawLineV(vec2(x1, y1), vec2(x2, y2), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_line_ex(float x1, float y1, float x2, float y2, float thick, uint32_t color) {
    DrawLineEx(vec2(x1, y1), vec2(x2, y2), thick, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_triangle(float x1, float y1, float x2, float y2, float x3, float y3, uint32_t color) {
    DrawTriangle(vec2(x1, y1), vec2(x2, y2), vec2(x3, y3), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_triangle_lines(float x1, float y1, float x2, float y2, float x3, float y3, uint32_t color) {
    DrawTriangleLines(vec2(x1, y1), vec2(x2, y2), vec2(x3, y3), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle(int32_t x, int32_t y, int32_t width, int32_t height, uint32_t color) {
    DrawRectangle((int)x, (int)y, (int)width, (int)height, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle_v(float x, float y, float width, float height, uint32_t color) {
    DrawRectangleV(vec2(x, y), vec2(width, height), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle_rec(float x, float y, float width, float height, uint32_t color) {
    Rectangle rec = { x, y, width, height };
    DrawRectangleRec(rec, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle_pro(float x, float y, float width, float height, float ox, float oy, float rotation, uint32_t color) {
    Rectangle rec = { x, y, width, height };
    DrawRectanglePro(rec, vec2(ox, oy), rotation, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle_gradient_v(int32_t x, int32_t y, int32_t width, int32_t height, uint32_t top, uint32_t bottom) {
    DrawRectangleGradientV((int)x, (int)y, (int)width, (int)height, color_from_u32(top), color_from_u32(bottom));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle_gradient_h(int32_t x, int32_t y, int32_t width, int32_t height, uint32_t left, uint32_t right) {
    DrawRectangleGradientH((int)x, (int)y, (int)width, (int)height, color_from_u32(left), color_from_u32(right));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle_gradient_ex(float x, float y, float width, float height, uint32_t c1, uint32_t c2, uint32_t c3, uint32_t c4) {
    Rectangle rec = { x, y, width, height };
    DrawRectangleGradientEx(rec, color_from_u32(c1), color_from_u32(c2), color_from_u32(c3), color_from_u32(c4));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle_lines(int32_t x, int32_t y, int32_t width, int32_t height, uint32_t color) {
    DrawRectangleLines((int)x, (int)y, (int)width, (int)height, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle_lines_ex(float x, float y, float width, float height, float thick, uint32_t color) {
    Rectangle rec = { x, y, width, height };
    DrawRectangleLinesEx(rec, thick, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle_rounded(float x, float y, float width, float height, float roundness, int32_t segments, uint32_t color) {
    Rectangle rec = { x, y, width, height };
    DrawRectangleRounded(rec, roundness, (int)segments, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_rectangle_rounded_lines(float x, float y, float width, float height, float roundness, int32_t segments, float thick, uint32_t color) {
    Rectangle rec = { x, y, width, height };
    DrawRectangleRoundedLinesEx(rec, roundness, (int)segments, thick, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_circle(float x, float y, float radius, uint32_t color) {
    DrawCircle((int)x, (int)y, radius, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_circle_v(float x, float y, float radius, uint32_t color) {
    DrawCircleV(vec2(x, y), radius, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_circle_gradient(float x, float y, float radius, uint32_t inner, uint32_t outer) {
    DrawCircleGradient(vec2(x, y), radius, color_from_u32(inner), color_from_u32(outer));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_circle_sector(float x, float y, float radius, float startAngle, float endAngle, int32_t segments, uint32_t color) {
    DrawCircleSector(vec2(x, y), radius, startAngle, endAngle, (int)segments, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_circle_lines(float x, float y, float radius, uint32_t color) {
    DrawCircleLines((int)x, (int)y, radius, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_circle_lines_v(float x, float y, float radius, uint32_t color) {
    DrawCircleLinesV(vec2(x, y), radius, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_ellipse(float x, float y, float radiusH, float radiusV, uint32_t color) {
    DrawEllipse((int)x, (int)y, radiusH, radiusV, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_ellipse_lines(float x, float y, float radiusH, float radiusV, uint32_t color) {
    DrawEllipseLines((int)x, (int)y, radiusH, radiusV, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_ring(float x, float y, float innerRadius, float outerRadius, float startAngle, float endAngle, int32_t segments, uint32_t color) {
    DrawRing(vec2(x, y), innerRadius, outerRadius, startAngle, endAngle, (int)segments, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_ring_lines(float x, float y, float innerRadius, float outerRadius, float startAngle, float endAngle, int32_t segments, uint32_t color) {
    DrawRingLines(vec2(x, y), innerRadius, outerRadius, startAngle, endAngle, (int)segments, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_poly(float x, float y, int32_t sides, float radius, float rotation, uint32_t color) {
    DrawPoly(vec2(x, y), (int)sides, radius, rotation, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_poly_lines(float x, float y, int32_t sides, float radius, float rotation, uint32_t color) {
    DrawPolyLines(vec2(x, y), (int)sides, radius, rotation, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_check_collision_recs(float ax, float ay, float aw, float ah, float bx, float by, float bw, float bh) {
    Rectangle a = { ax, ay, aw, ah };
    Rectangle b = { bx, by, bw, bh };
    return CheckCollisionRecs(a, b) ? 1 : 0;
}

LEAN_EXPORT uint8_t rlw_check_collision_circles(float x1, float y1, float r1, float x2, float y2, float r2) {
    return CheckCollisionCircles(vec2(x1, y1), r1, vec2(x2, y2), r2) ? 1 : 0;
}

LEAN_EXPORT uint8_t rlw_check_collision_circle_rec(float x, float y, float radius, float rx, float ry, float rw, float rh) {
    Rectangle rec = { rx, ry, rw, rh };
    return CheckCollisionCircleRec(vec2(x, y), radius, rec) ? 1 : 0;
}

LEAN_EXPORT uint8_t rlw_check_collision_point_rec(float px, float py, float rx, float ry, float rw, float rh) {
    Rectangle rec = { rx, ry, rw, rh };
    return CheckCollisionPointRec(vec2(px, py), rec) ? 1 : 0;
}

LEAN_EXPORT uint8_t rlw_check_collision_point_circle(float px, float py, float cx, float cy, float radius) {
    return CheckCollisionPointCircle(vec2(px, py), vec2(cx, cy), radius) ? 1 : 0;
}

LEAN_EXPORT uint8_t rlw_check_collision_point_triangle(float px, float py, float x1, float y1, float x2, float y2, float x3, float y3) {
    return CheckCollisionPointTriangle(vec2(px, py), vec2(x1, y1), vec2(x2, y2), vec2(x3, y3)) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_get_collision_rec(float ax, float ay, float aw, float ah, float bx, float by, float bw, float bh) {
    Rectangle a = { ax, ay, aw, ah };
    Rectangle b = { bx, by, bw, bh };
    Rectangle out = GetCollisionRec(a, b);
    return io_ok_bytes(&out, sizeof(out));
}

/* ------------------------------------------------------------------------- */
/* Text                                                                      */
/* ------------------------------------------------------------------------- */

LEAN_EXPORT lean_obj_res rlw_draw_text(lean_object *text, int32_t x, int32_t y, int32_t size, uint32_t color) {
    DrawText(lean_string_cstr(text), (int)x, (int)y, (int)size, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_fps(int32_t x, int32_t y) {
    DrawFPS((int)x, (int)y);
    return io_ok_unit();
}

LEAN_EXPORT int32_t rlw_measure_text(lean_object *text, int32_t size) {
    return MeasureText(lean_string_cstr(text), (int)size);
}

LEAN_EXPORT lean_obj_res rlw_set_text_line_spacing(int32_t spacing) {
    SetTextLineSpacing((int)spacing);
    return io_ok_unit();
}

/* ------------------------------------------------------------------------- */
/* Images and textures                                                       */
/* ------------------------------------------------------------------------- */

LEAN_EXPORT lean_obj_res rlw_load_image(lean_object *fileName) {
    Image image = LoadImage(lean_string_cstr(fileName));
    return io_ok_usize((size_t)image_alloc(image));
}

LEAN_EXPORT lean_obj_res rlw_unload_image(size_t handle) {
    Image *image = (Image *)handle;
    if (image != NULL) {
        UnloadImage(*image);
        free(image);
    }
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_is_image_valid(size_t handle) {
    Image *image = (Image *)handle;
    return (image != NULL && IsImageValid(*image)) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_gen_image_color(int32_t width, int32_t height, uint32_t color) {
    Image image = GenImageColor((int)width, (int)height, color_from_u32(color));
    return io_ok_usize((size_t)image_alloc(image));
}

LEAN_EXPORT lean_obj_res rlw_gen_image_checked(int32_t width, int32_t height, int32_t checksX, int32_t checksY, uint32_t col1, uint32_t col2) {
    Image image = GenImageChecked((int)width, (int)height, (int)checksX, (int)checksY, color_from_u32(col1), color_from_u32(col2));
    return io_ok_usize((size_t)image_alloc(image));
}

LEAN_EXPORT lean_obj_res rlw_export_image(size_t handle, lean_object *fileName) {
    Image *image = (Image *)handle;
    bool ok = image != NULL && ExportImage(*image, lean_string_cstr(fileName));
    return io_ok_bool(ok);
}

LEAN_EXPORT lean_obj_res rlw_image_clear_background(size_t handle, uint32_t color) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageClearBackground(image, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_draw_pixel(size_t handle, int32_t x, int32_t y, uint32_t color) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageDrawPixel(image, (int)x, (int)y, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_draw_pixel_v(size_t handle, float x, float y, uint32_t color) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageDrawPixelV(image, vec2(x, y), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_draw_line(size_t handle, int32_t x1, int32_t y1, int32_t x2, int32_t y2, uint32_t color) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageDrawLine(image, (int)x1, (int)y1, (int)x2, (int)y2, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_draw_rectangle(size_t handle, int32_t x, int32_t y, int32_t width, int32_t height, uint32_t color) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageDrawRectangle(image, (int)x, (int)y, (int)width, (int)height, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_draw_rectangle_v(size_t handle, float x, float y, float width, float height, uint32_t color) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageDrawRectangleV(image, vec2(x, y), vec2(width, height), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_draw_rectangle_rec(size_t handle, float x, float y, float width, float height, uint32_t color) {
    Image *image = (Image *)handle;
    Rectangle rec = { x, y, width, height };
    if (image != NULL) ImageDrawRectangleRec(image, rec, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_draw_circle(size_t handle, float x, float y, float radius, uint32_t color) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageDrawCircle(image, (int)x, (int)y, (int)radius, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_draw_circle_v(size_t handle, float x, float y, float radius, uint32_t color) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageDrawCircleV(image, vec2(x, y), (int)radius, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_draw_text(size_t handle, lean_object *text, int32_t x, int32_t y, int32_t size, uint32_t color) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageDrawText(image, lean_string_cstr(text), (int)x, (int)y, (int)size, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_flip_vertical(size_t handle) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageFlipVertical(image);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_flip_horizontal(size_t handle) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageFlipHorizontal(image);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_resize(size_t handle, int32_t width, int32_t height) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageResize(image, (int)width, (int)height);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_crop(size_t handle, float x, float y, float width, float height) {
    Image *image = (Image *)handle;
    Rectangle rec = { x, y, width, height };
    if (image != NULL) ImageCrop(image, rec);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_color_tint(size_t handle, uint32_t color) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageColorTint(image, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_color_invert(size_t handle) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageColorInvert(image);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_color_grayscale(size_t handle) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageColorGrayscale(image);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_color_contrast(size_t handle, float contrast) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageColorContrast(image, contrast);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_image_color_brightness(size_t handle, int32_t brightness) {
    Image *image = (Image *)handle;
    if (image != NULL) ImageColorBrightness(image, (int)brightness);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_load_texture(lean_object *fileName) {
    Texture2D texture = LoadTexture(lean_string_cstr(fileName));
    return io_ok_bytes(&texture, sizeof(texture));
}

LEAN_EXPORT lean_obj_res rlw_load_texture_from_image(size_t handle) {
    Image *image = (Image *)handle;
    Texture2D texture = { 0 };
    if (image != NULL) texture = LoadTextureFromImage(*image);
    return io_ok_bytes(&texture, sizeof(texture));
}

LEAN_EXPORT lean_obj_res rlw_unload_texture(uint32_t id, int32_t width, int32_t height) {
    UnloadTexture(texture_from_parts(id, width, height));
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_is_texture_valid(uint32_t id, int32_t width, int32_t height) {
    return IsTextureValid(texture_from_parts(id, width, height)) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_set_texture_filter(uint32_t id, int32_t width, int32_t height, int32_t filter) {
    SetTextureFilter(texture_from_parts(id, width, height), (int)filter);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_texture(uint32_t id, int32_t width, int32_t height, int32_t x, int32_t y, uint32_t color) {
    DrawTexture(texture_from_parts(id, width, height), (int)x, (int)y, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_texture_v(uint32_t id, int32_t width, int32_t height, float x, float y, uint32_t color) {
    DrawTextureV(texture_from_parts(id, width, height), vec2(x, y), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_texture_ex(uint32_t id, int32_t width, int32_t height, float x, float y, float rotation, float scale, uint32_t color) {
    DrawTextureEx(texture_from_parts(id, width, height), vec2(x, y), rotation, scale, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_texture_rec(uint32_t id, int32_t width, int32_t height, float sx, float sy, float sw, float sh, float x, float y, uint32_t color) {
    Rectangle source = { sx, sy, sw, sh };
    DrawTextureRec(texture_from_parts(id, width, height), source, vec2(x, y), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_texture_pro(uint32_t id, int32_t width, int32_t height,
        float sx, float sy, float sw, float sh,
        float dx, float dy, float dw, float dh,
        float ox, float oy, float rotation, uint32_t color) {
    Rectangle source = { sx, sy, sw, sh };
    Rectangle dest = { dx, dy, dw, dh };
    DrawTexturePro(texture_from_parts(id, width, height), source, dest, vec2(ox, oy), rotation, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_load_render_texture(int32_t width, int32_t height) {
    RenderTexture target = LoadRenderTexture((int)width, (int)height);
    return io_ok_usize((size_t)render_texture_alloc(target));
}

LEAN_EXPORT lean_obj_res rlw_unload_render_texture(size_t handle) {
    RenderTexture *target = (RenderTexture *)handle;
    if (target != NULL) {
        UnloadRenderTexture(*target);
        free(target);
    }
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_begin_texture_mode(size_t handle) {
    RenderTexture *target = (RenderTexture *)handle;
    if (target != NULL) BeginTextureMode(*target);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_end_texture_mode(void) {
    EndTextureMode();
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_get_render_texture_texture(size_t handle) {
    RenderTexture *target = (RenderTexture *)handle;
    Texture2D texture = { 0 };
    if (target != NULL) texture = target->texture;
    return io_ok_bytes(&texture, sizeof(texture));
}

/* ------------------------------------------------------------------------- */
/* 3D                                                                        */
/* ------------------------------------------------------------------------- */

LEAN_EXPORT lean_obj_res rlw_begin_mode_3d(float px, float py, float pz, float tx, float ty, float tz, float ux, float uy, float uz, float fovy, int32_t projection) {
    Camera3D camera = { 0 };
    camera.position = vec3(px, py, pz);
    camera.target = vec3(tx, ty, tz);
    camera.up = vec3(ux, uy, uz);
    camera.fovy = fovy;
    camera.projection = (int)projection;
    BeginMode3D(camera);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_end_mode_3d(void) {
    EndMode3D();
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_begin_mode_2d(float ox, float oy, float tx, float ty, float rotation, float zoom) {
    Camera2D camera = { 0 };
    camera.offset = vec2(ox, oy);
    camera.target = vec2(tx, ty);
    camera.rotation = rotation;
    camera.zoom = zoom;
    BeginMode2D(camera);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_end_mode_2d(void) {
    EndMode2D();
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_cube(float x, float y, float z, float width, float height, float length, uint32_t color) {
    DrawCube(vec3(x, y, z), width, height, length, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_cube_wires(float x, float y, float z, float width, float height, float length, uint32_t color) {
    DrawCubeWires(vec3(x, y, z), width, height, length, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_cube_v(float x, float y, float z, float width, float height, float length, uint32_t color) {
    DrawCubeV(vec3(x, y, z), vec3(width, height, length), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_cube_wires_v(float x, float y, float z, float width, float height, float length, uint32_t color) {
    DrawCubeWiresV(vec3(x, y, z), vec3(width, height, length), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_sphere(float x, float y, float z, float radius, uint32_t color) {
    DrawSphere(vec3(x, y, z), radius, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_sphere_ex(float x, float y, float z, float radius, float rings, float slices, uint32_t color) {
    DrawSphereEx(vec3(x, y, z), radius, (int)rings, (int)slices, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_sphere_wires(float x, float y, float z, float radius, float rings, float slices, uint32_t color) {
    DrawSphereWires(vec3(x, y, z), radius, (int)rings, (int)slices, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_cylinder(float x, float y, float z, float radiusTop, float radiusBottom, float height, int32_t slices, uint32_t color) {
    DrawCylinder(vec3(x, y, z), radiusTop, radiusBottom, height, (int)slices, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_cylinder_ex(float x1, float y1, float z1, float x2, float y2, float z2, float startRadius, float endRadius, int32_t sides, uint32_t color) {
    DrawCylinderEx(vec3(x1, y1, z1), vec3(x2, y2, z2), startRadius, endRadius, (int)sides, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_cylinder_wires(float x, float y, float z, float radiusTop, float radiusBottom, float height, int32_t slices, uint32_t color) {
    DrawCylinderWires(vec3(x, y, z), radiusTop, radiusBottom, height, (int)slices, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_cylinder_wires_ex(float x1, float y1, float z1, float x2, float y2, float z2, float startRadius, float endRadius, int32_t sides, uint32_t color) {
    DrawCylinderWiresEx(vec3(x1, y1, z1), vec3(x2, y2, z2), startRadius, endRadius, (int)sides, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_capsule(float x1, float y1, float z1, float x2, float y2, float z2, float radius, int32_t rings, int32_t slices, uint32_t color) {
    DrawCapsule(vec3(x1, y1, z1), vec3(x2, y2, z2), radius, (int)rings, (int)slices, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_capsule_wires(float x1, float y1, float z1, float x2, float y2, float z2, float radius, int32_t rings, int32_t slices, uint32_t color) {
    DrawCapsuleWires(vec3(x1, y1, z1), vec3(x2, y2, z2), radius, (int)rings, (int)slices, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_plane(float x, float y, float z, float width, float height, uint32_t color) {
    DrawPlane(vec3(x, y, z), vec2(width, height), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_ray(float px, float py, float pz, float dx, float dy, float dz, uint32_t color) {
    Ray ray = { 0 };
    ray.position = vec3(px, py, pz);
    ray.direction = vec3(dx, dy, dz);
    DrawRay(ray, color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_grid(int32_t slices, int32_t spacing) {
    DrawGrid((int)slices, (float)spacing);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_line_3d(float x1, float y1, float z1, float x2, float y2, float z2, uint32_t color) {
    DrawLine3D(vec3(x1, y1, z1), vec3(x2, y2, z2), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_point_3d(float x, float y, float z, uint32_t color) {
    DrawPoint3D(vec3(x, y, z), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_triangle_3d(float x1, float y1, float z1, float x2, float y2, float z2, float x3, float y3, float z3, uint32_t color) {
    DrawTriangle3D(vec3(x1, y1, z1), vec3(x2, y2, z2), vec3(x3, y3, z3), color_from_u32(color));
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_check_collision_spheres(float x1, float y1, float z1, float r1, float x2, float y2, float z2, float r2) {
    return CheckCollisionSpheres(vec3(x1, y1, z1), r1, vec3(x2, y2, z2), r2) ? 1 : 0;
}

/* ------------------------------------------------------------------------- */
/* Audio                                                                     */
/* ------------------------------------------------------------------------- */

LEAN_EXPORT lean_obj_res rlw_init_audio_device(void) {
    InitAudioDevice();
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_close_audio_device(void) {
    CloseAudioDevice();
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_is_audio_device_ready(void) { return io_ok_bool(IsAudioDeviceReady()); }

LEAN_EXPORT lean_obj_res rlw_set_master_volume(float volume) {
    SetMasterVolume(volume);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_make_tone_wave(float frequency, float duration, uint32_t sampleRate) {
    uint32_t rate = sampleRate == 0 ? 44100 : sampleRate;
    uint32_t frames = (uint32_t)(duration * (float)rate);
    if (frames == 0) frames = 1;
    float *samples = (float *)malloc(sizeof(float) * frames);
    Wave wave = { 0 };
    wave.frameCount = frames;
    wave.sampleRate = rate;
    wave.sampleSize = 32;
    wave.channels = 1;
    wave.data = samples;
    if (samples != NULL) {
        for (uint32_t i = 0; i < frames; i++) {
            samples[i] = 0.22f * sinf(2.0f * (float)M_PI * frequency * (float)i / (float)rate);
        }
    }
    return io_ok_usize((size_t)wave_alloc(wave));
}

LEAN_EXPORT lean_obj_res rlw_load_wave(lean_object *fileName) {
    Wave wave = LoadWave(lean_string_cstr(fileName));
    return io_ok_usize((size_t)wave_alloc(wave));
}

LEAN_EXPORT lean_obj_res rlw_unload_wave(size_t handle) {
    Wave *wave = (Wave *)handle;
    if (wave != NULL) {
        UnloadWave(*wave);
        free(wave);
    }
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_load_sound(lean_object *fileName) {
    Sound sound = LoadSound(lean_string_cstr(fileName));
    return io_ok_usize((size_t)sound_alloc(sound));
}

LEAN_EXPORT lean_obj_res rlw_load_sound_from_wave(size_t handle) {
    Wave *wave = (Wave *)handle;
    Sound sound = { 0 };
    if (wave != NULL) sound = LoadSoundFromWave(*wave);
    return io_ok_usize((size_t)sound_alloc(sound));
}

LEAN_EXPORT uint8_t rlw_is_sound_valid(size_t handle) {
    Sound *sound = (Sound *)handle;
    return (sound != NULL && IsSoundValid(*sound)) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_unload_sound(size_t handle) {
    Sound *sound = (Sound *)handle;
    if (sound != NULL) {
        UnloadSound(*sound);
        free(sound);
    }
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_play_sound(size_t handle) {
    Sound *sound = (Sound *)handle;
    if (sound != NULL) PlaySound(*sound);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_stop_sound(size_t handle) {
    Sound *sound = (Sound *)handle;
    if (sound != NULL) StopSound(*sound);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_pause_sound(size_t handle) {
    Sound *sound = (Sound *)handle;
    if (sound != NULL) PauseSound(*sound);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_resume_sound(size_t handle) {
    Sound *sound = (Sound *)handle;
    if (sound != NULL) ResumeSound(*sound);
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_is_sound_playing(size_t handle) {
    Sound *sound = (Sound *)handle;
    return (sound != NULL && IsSoundPlaying(*sound)) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_set_sound_volume(size_t handle, float volume) {
    Sound *sound = (Sound *)handle;
    if (sound != NULL) SetSoundVolume(*sound, volume);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_sound_pitch(size_t handle, float pitch) {
    Sound *sound = (Sound *)handle;
    if (sound != NULL) SetSoundPitch(*sound, pitch);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_sound_pan(size_t handle, float pan) {
    Sound *sound = (Sound *)handle;
    if (sound != NULL) SetSoundPan(*sound, pan);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_load_music_stream(lean_object *fileName) {
    Music music = LoadMusicStream(lean_string_cstr(fileName));
    return io_ok_usize((size_t)music_alloc(music));
}

LEAN_EXPORT lean_obj_res rlw_unload_music_stream(size_t handle) {
    Music *music = (Music *)handle;
    if (music != NULL) {
        UnloadMusicStream(*music);
        free(music);
    }
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_play_music_stream(size_t handle) {
    Music *music = (Music *)handle;
    if (music != NULL) PlayMusicStream(*music);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_update_music_stream(size_t handle) {
    Music *music = (Music *)handle;
    if (music != NULL) UpdateMusicStream(*music);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_stop_music_stream(size_t handle) {
    Music *music = (Music *)handle;
    if (music != NULL) StopMusicStream(*music);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_pause_music_stream(size_t handle) {
    Music *music = (Music *)handle;
    if (music != NULL) PauseMusicStream(*music);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_resume_music_stream(size_t handle) {
    Music *music = (Music *)handle;
    if (music != NULL) ResumeMusicStream(*music);
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_is_music_stream_playing(size_t handle) {
    Music *music = (Music *)handle;
    return (music != NULL && IsMusicStreamPlaying(*music)) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_set_music_volume(size_t handle, float volume) {
    Music *music = (Music *)handle;
    if (music != NULL) SetMusicVolume(*music, volume);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_music_pitch(size_t handle, float pitch) {
    Music *music = (Music *)handle;
    if (music != NULL) SetMusicPitch(*music, pitch);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_music_pan(size_t handle, float pan) {
    Music *music = (Music *)handle;
    if (music != NULL) SetMusicPan(*music, pan);
    return io_ok_unit();
}

LEAN_EXPORT float rlw_get_music_time_length(size_t handle) {
    Music *music = (Music *)handle;
    return music == NULL ? 0.0f : GetMusicTimeLength(*music);
}

LEAN_EXPORT float rlw_get_music_time_played(size_t handle) {
    Music *music = (Music *)handle;
    return music == NULL ? 0.0f : GetMusicTimePlayed(*music);
}

/* ------------------------------------------------------------------------- */
/* Fonts                                                                     */
/* ------------------------------------------------------------------------- */

static Font *font_alloc(Font font) {
    Font *out = (Font *)malloc(sizeof(Font));
    if (out != NULL) *out = font;
    return out;
}

LEAN_EXPORT lean_obj_res rlw_get_font_default(void) {
    Font font = GetFontDefault();
    return io_ok_usize((size_t)font_alloc(font));
}

LEAN_EXPORT lean_obj_res rlw_load_font(lean_object *fileName) {
    Font font = LoadFont(lean_string_cstr(fileName));
    return io_ok_usize((size_t)font_alloc(font));
}

LEAN_EXPORT lean_obj_res rlw_load_font_ex(lean_object *fileName, int32_t size) {
    Font font = LoadFontEx(lean_string_cstr(fileName), (int)size, NULL, 0);
    return io_ok_usize((size_t)font_alloc(font));
}

LEAN_EXPORT lean_obj_res rlw_unload_font(size_t handle) {
    Font *font = (Font *)handle;
    if (font != NULL) {
        UnloadFont(*font);
        free(font);
    }
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_is_font_valid(size_t handle) {
    Font *font = (Font *)handle;
    return (font != NULL && IsFontValid(*font)) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_draw_text_ex(size_t handle, lean_object *text,
        float x, float y, float size, float spacing, uint32_t tint) {
    Font *font = (Font *)handle;
    if (font != NULL) {
        DrawTextEx(*font, lean_string_cstr(text), vec2(x, y), size, spacing, color_from_u32(tint));
    }
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_text_pro(size_t handle, lean_object *text,
        float x, float y, float ox, float oy, float rotation,
        float size, float spacing, uint32_t tint) {
    Font *font = (Font *)handle;
    if (font != NULL) {
        DrawTextPro(*font, lean_string_cstr(text), vec2(x, y), vec2(ox, oy),
            rotation, size, spacing, color_from_u32(tint));
    }
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_measure_text_ex(size_t handle, lean_object *text,
        float size, float spacing) {
    Font *font = (Font *)handle;
    Vector2 out = { 0 };
    if (font != NULL) out = MeasureTextEx(*font, lean_string_cstr(text), size, spacing);
    return io_ok_bytes(&out, sizeof(out));
}

/* ------------------------------------------------------------------------- */
/* Meshes and models                                                         */
/* ------------------------------------------------------------------------- */

static Mesh *mesh_alloc(Mesh mesh) {
    Mesh *out = (Mesh *)malloc(sizeof(Mesh));
    if (out != NULL) *out = mesh;
    return out;
}

static Model *model_alloc(Model model) {
    Model *out = (Model *)malloc(sizeof(Model));
    if (out != NULL) *out = model;
    return out;
}

LEAN_EXPORT lean_obj_res rlw_gen_mesh_poly(int32_t sides, float radius) {
    return io_ok_usize((size_t)mesh_alloc(GenMeshPoly((int)sides, radius)));
}

LEAN_EXPORT lean_obj_res rlw_gen_mesh_plane(float width, float length, int32_t resX, int32_t resZ) {
    return io_ok_usize((size_t)mesh_alloc(GenMeshPlane(width, length, (int)resX, (int)resZ)));
}

LEAN_EXPORT lean_obj_res rlw_gen_mesh_cube(float width, float height, float length) {
    return io_ok_usize((size_t)mesh_alloc(GenMeshCube(width, height, length)));
}

LEAN_EXPORT lean_obj_res rlw_gen_mesh_sphere(float radius, int32_t rings, int32_t slices) {
    return io_ok_usize((size_t)mesh_alloc(GenMeshSphere(radius, (int)rings, (int)slices)));
}

LEAN_EXPORT lean_obj_res rlw_gen_mesh_hemisphere(float radius, int32_t rings, int32_t slices) {
    return io_ok_usize((size_t)mesh_alloc(GenMeshHemiSphere(radius, (int)rings, (int)slices)));
}

LEAN_EXPORT lean_obj_res rlw_gen_mesh_cylinder(float radius, float height, int32_t slices) {
    return io_ok_usize((size_t)mesh_alloc(GenMeshCylinder(radius, height, (int)slices)));
}

LEAN_EXPORT lean_obj_res rlw_gen_mesh_cone(float radius, float height, int32_t slices) {
    return io_ok_usize((size_t)mesh_alloc(GenMeshCone(radius, height, (int)slices)));
}

LEAN_EXPORT lean_obj_res rlw_gen_mesh_torus(float radius, float size, int32_t radSeg, int32_t sides) {
    return io_ok_usize((size_t)mesh_alloc(GenMeshTorus(radius, size, (int)radSeg, (int)sides)));
}

LEAN_EXPORT lean_obj_res rlw_gen_mesh_knot(float radius, float size, int32_t radSeg, int32_t sides) {
    return io_ok_usize((size_t)mesh_alloc(GenMeshKnot(radius, size, (int)radSeg, (int)sides)));
}

LEAN_EXPORT lean_obj_res rlw_load_model(lean_object *fileName) {
    return io_ok_usize((size_t)model_alloc(LoadModel(lean_string_cstr(fileName))));
}

LEAN_EXPORT lean_obj_res rlw_load_model_from_mesh(size_t meshHandle) {
    Mesh *mesh = (Mesh *)meshHandle;
    Model model = { 0 };
    if (mesh != NULL) {
        model = LoadModelFromMesh(*mesh);
        free(mesh);
    }
    return io_ok_usize((size_t)model_alloc(model));
}

LEAN_EXPORT lean_obj_res rlw_unload_model(size_t handle) {
    Model *model = (Model *)handle;
    if (model != NULL) {
        UnloadModel(*model);
        free(model);
    }
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_unload_mesh(size_t handle) {
    Mesh *mesh = (Mesh *)handle;
    if (mesh != NULL) {
        UnloadMesh(*mesh);
        free(mesh);
    }
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_is_model_valid(size_t handle) {
    Model *model = (Model *)handle;
    return (model != NULL && IsModelValid(*model)) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_draw_model(size_t handle, float x, float y, float z, float scale, uint32_t tint) {
    Model *model = (Model *)handle;
    if (model != NULL) DrawModel(*model, vec3(x, y, z), scale, color_from_u32(tint));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_model_ex(size_t handle, float x, float y, float z,
        float ax, float ay, float az, float angle, float sx, float sy, float sz, uint32_t tint) {
    Model *model = (Model *)handle;
    if (model != NULL) {
        DrawModelEx(*model, vec3(x, y, z), vec3(ax, ay, az), angle, vec3(sx, sy, sz), color_from_u32(tint));
    }
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_model_wires(size_t handle, float x, float y, float z, float scale, uint32_t tint) {
    Model *model = (Model *)handle;
    if (model != NULL) DrawModelWires(*model, vec3(x, y, z), scale, color_from_u32(tint));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_draw_model_wires_ex(size_t handle, float x, float y, float z,
        float ax, float ay, float az, float angle, float sx, float sy, float sz, uint32_t tint) {
    Model *model = (Model *)handle;
    if (model != NULL) {
        DrawModelWiresEx(*model, vec3(x, y, z), vec3(ax, ay, az), angle, vec3(sx, sy, sz), color_from_u32(tint));
    }
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_get_model_bounding_box(size_t handle) {
    Model *model = (Model *)handle;
    BoundingBox box = { 0 };
    if (model != NULL) box = GetModelBoundingBox(*model);
    return io_ok_bytes(&box, sizeof(box));
}

LEAN_EXPORT lean_obj_res rlw_get_mesh_bounding_box(size_t handle) {
    Mesh *mesh = (Mesh *)handle;
    BoundingBox box = { 0 };
    if (mesh != NULL) box = GetMeshBoundingBox(*mesh);
    return io_ok_bytes(&box, sizeof(box));
}

LEAN_EXPORT lean_obj_res rlw_draw_bounding_box(float x1, float y1, float z1, float x2, float y2, float z2, uint32_t color) {
    BoundingBox box = { 0 };
    box.min = vec3(x1, y1, z1);
    box.max = vec3(x2, y2, z2);
    DrawBoundingBox(box, color_from_u32(color));
    return io_ok_unit();
}

/* ------------------------------------------------------------------------- */
/* Shaders                                                                   */
/* ------------------------------------------------------------------------- */

static Shader *shader_alloc(Shader shader) {
    Shader *out = (Shader *)malloc(sizeof(Shader));
    if (out != NULL) *out = shader;
    return out;
}

LEAN_EXPORT lean_obj_res rlw_load_shader(lean_object *vsFileName, lean_object *fsFileName) {
    Shader shader = LoadShader(lean_string_cstr(vsFileName), lean_string_cstr(fsFileName));
    return io_ok_usize((size_t)shader_alloc(shader));
}

LEAN_EXPORT lean_obj_res rlw_load_shader_from_memory(lean_object *vsCode, lean_object *fsCode) {
    Shader shader = LoadShaderFromMemory(lean_string_cstr(vsCode), lean_string_cstr(fsCode));
    return io_ok_usize((size_t)shader_alloc(shader));
}

LEAN_EXPORT lean_obj_res rlw_unload_shader(size_t handle) {
    Shader *shader = (Shader *)handle;
    if (shader != NULL) {
        UnloadShader(*shader);
        free(shader);
    }
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_is_shader_valid(size_t handle) {
    Shader *shader = (Shader *)handle;
    return (shader != NULL && IsShaderValid(*shader)) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_begin_shader_mode(size_t handle) {
    Shader *shader = (Shader *)handle;
    if (shader != NULL) BeginShaderMode(*shader);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_end_shader_mode(void) {
    EndShaderMode();
    return io_ok_unit();
}

LEAN_EXPORT int32_t rlw_get_shader_location(size_t handle, lean_object *name) {
    Shader *shader = (Shader *)handle;
    return shader == NULL ? -1 : GetShaderLocation(*shader, lean_string_cstr(name));
}

LEAN_EXPORT lean_obj_res rlw_set_shader_value_float(size_t handle, int32_t loc, float value) {
    Shader *shader = (Shader *)handle;
    if (shader != NULL) SetShaderValue(*shader, (int)loc, &value, SHADER_UNIFORM_FLOAT);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_shader_value_vec2(size_t handle, int32_t loc, float x, float y) {
    Shader *shader = (Shader *)handle;
    Vector2 value = { x, y };
    if (shader != NULL) SetShaderValue(*shader, (int)loc, &value, SHADER_UNIFORM_VEC2);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_shader_value_vec3(size_t handle, int32_t loc, float x, float y, float z) {
    Shader *shader = (Shader *)handle;
    Vector3 value = { x, y, z };
    if (shader != NULL) SetShaderValue(*shader, (int)loc, &value, SHADER_UNIFORM_VEC3);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_shader_value_vec4(size_t handle, int32_t loc, float x, float y, float z, float w) {
    Shader *shader = (Shader *)handle;
    Vector4 value = { x, y, z, w };
    if (shader != NULL) SetShaderValue(*shader, (int)loc, &value, SHADER_UNIFORM_VEC4);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_shader_value_int(size_t handle, int32_t loc, int32_t value) {
    Shader *shader = (Shader *)handle;
    if (shader != NULL) SetShaderValue(*shader, (int)loc, &value, SHADER_UNIFORM_INT);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_shader_value_matrix(size_t handle, int32_t loc,
        float m0, float m4, float m8, float m12,
        float m1, float m5, float m9, float m13,
        float m2, float m6, float m10, float m14,
        float m3, float m7, float m11, float m15) {
    Shader *shader = (Shader *)handle;
    Matrix value = { 0 };
    value.m0 = m0; value.m4 = m4; value.m8 = m8; value.m12 = m12;
    value.m1 = m1; value.m5 = m5; value.m9 = m9; value.m13 = m13;
    value.m2 = m2; value.m6 = m6; value.m10 = m10; value.m14 = m14;
    value.m3 = m3; value.m7 = m7; value.m11 = m11; value.m15 = m15;
    if (shader != NULL) SetShaderValueMatrix(*shader, (int)loc, value);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_shader_value_texture(size_t handle, int32_t loc,
        uint32_t textureId, int32_t textureWidth, int32_t textureHeight) {
    Shader *shader = (Shader *)handle;
    if (shader != NULL) {
        SetShaderValueTexture(*shader, (int)loc, texture_from_parts(textureId, textureWidth, textureHeight));
    }
    return io_ok_unit();
}

/* ------------------------------------------------------------------------- */
/* Cameras and 3D collision                                                  */
/* ------------------------------------------------------------------------- */

static Camera3D camera3d_from_parts(float px, float py, float pz,
        float tx, float ty, float tz, float ux, float uy, float uz,
        float fovy, int32_t projection) {
    Camera3D camera = { 0 };
    camera.position = vec3(px, py, pz);
    camera.target = vec3(tx, ty, tz);
    camera.up = vec3(ux, uy, uz);
    camera.fovy = fovy;
    camera.projection = (int)projection;
    return camera;
}

static Camera2D camera2d_from_parts(float ox, float oy, float tx, float ty,
        float rotation, float zoom) {
    Camera2D camera = { 0 };
    camera.offset = vec2(ox, oy);
    camera.target = vec2(tx, ty);
    camera.rotation = rotation;
    camera.zoom = zoom;
    return camera;
}

static Ray ray_from_parts(float px, float py, float pz, float dx, float dy, float dz) {
    Ray ray = { 0 };
    ray.position = vec3(px, py, pz);
    ray.direction = vec3(dx, dy, dz);
    return ray;
}

static BoundingBox box_from_parts(float minX, float minY, float minZ,
        float maxX, float maxY, float maxZ) {
    BoundingBox box = { 0 };
    box.min = vec3(minX, minY, minZ);
    box.max = vec3(maxX, maxY, maxZ);
    return box;
}

LEAN_EXPORT lean_obj_res rlw_update_camera(float px, float py, float pz,
        float tx, float ty, float tz, float ux, float uy, float uz,
        float fovy, int32_t projection, int32_t mode) {
    Camera3D camera = camera3d_from_parts(px, py, pz, tx, ty, tz, ux, uy, uz, fovy, projection);
    UpdateCamera(&camera, (int)mode);
    return io_ok_bytes(&camera, sizeof(camera));
}

LEAN_EXPORT lean_obj_res rlw_get_camera_matrix(float px, float py, float pz,
        float tx, float ty, float tz, float ux, float uy, float uz,
        float fovy, int32_t projection) {
    Camera3D camera = camera3d_from_parts(px, py, pz, tx, ty, tz, ux, uy, uz, fovy, projection);
    Matrix matrix = GetCameraMatrix(camera);
    return io_ok_bytes(&matrix, sizeof(matrix));
}

LEAN_EXPORT lean_obj_res rlw_get_screen_to_world_ray(float px, float py, float pz,
        float tx, float ty, float tz, float ux, float uy, float uz,
        float fovy, int32_t projection, float screenX, float screenY) {
    Camera3D camera = camera3d_from_parts(px, py, pz, tx, ty, tz, ux, uy, uz, fovy, projection);
    Ray ray = GetScreenToWorldRay(vec2(screenX, screenY), camera);
    return io_ok_bytes(&ray, sizeof(ray));
}

LEAN_EXPORT lean_obj_res rlw_get_world_to_screen(float px, float py, float pz,
        float tx, float ty, float tz, float ux, float uy, float uz,
        float fovy, int32_t projection, float x, float y, float z) {
    Camera3D camera = camera3d_from_parts(px, py, pz, tx, ty, tz, ux, uy, uz, fovy, projection);
    Vector2 out = GetWorldToScreen(vec3(x, y, z), camera);
    return io_ok_bytes(&out, sizeof(out));
}

LEAN_EXPORT lean_obj_res rlw_get_world_to_screen_ex(float px, float py, float pz,
        float tx, float ty, float tz, float ux, float uy, float uz,
        float fovy, int32_t projection, float x, float y, float z,
        int32_t width, int32_t height) {
    Camera3D camera = camera3d_from_parts(px, py, pz, tx, ty, tz, ux, uy, uz, fovy, projection);
    Vector2 out = GetWorldToScreenEx(vec3(x, y, z), camera, (int)width, (int)height);
    return io_ok_bytes(&out, sizeof(out));
}

LEAN_EXPORT lean_obj_res rlw_get_world_to_screen_2d(float ox, float oy,
        float tx, float ty, float rotation, float zoom, float x, float y) {
    Camera2D camera = camera2d_from_parts(ox, oy, tx, ty, rotation, zoom);
    Vector2 out = GetWorldToScreen2D(vec2(x, y), camera);
    return io_ok_bytes(&out, sizeof(out));
}

LEAN_EXPORT lean_obj_res rlw_get_screen_to_world_2d(float ox, float oy,
        float tx, float ty, float rotation, float zoom, float x, float y) {
    Camera2D camera = camera2d_from_parts(ox, oy, tx, ty, rotation, zoom);
    Vector2 out = GetScreenToWorld2D(vec2(x, y), camera);
    return io_ok_bytes(&out, sizeof(out));
}

LEAN_EXPORT uint8_t rlw_check_collision_boxes(
        float aMinX, float aMinY, float aMinZ, float aMaxX, float aMaxY, float aMaxZ,
        float bMinX, float bMinY, float bMinZ, float bMaxX, float bMaxY, float bMaxZ) {
    BoundingBox a = box_from_parts(aMinX, aMinY, aMinZ, aMaxX, aMaxY, aMaxZ);
    BoundingBox b = box_from_parts(bMinX, bMinY, bMinZ, bMaxX, bMaxY, bMaxZ);
    return CheckCollisionBoxes(a, b) ? 1 : 0;
}

LEAN_EXPORT uint8_t rlw_check_collision_box_sphere(
        float minX, float minY, float minZ, float maxX, float maxY, float maxZ,
        float cx, float cy, float cz, float radius) {
    BoundingBox box = box_from_parts(minX, minY, minZ, maxX, maxY, maxZ);
    return CheckCollisionBoxSphere(box, vec3(cx, cy, cz), radius) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_get_ray_collision_sphere(
        float px, float py, float pz, float dx, float dy, float dz,
        float cx, float cy, float cz, float radius) {
    Ray ray = ray_from_parts(px, py, pz, dx, dy, dz);
    RayCollision out = GetRayCollisionSphere(ray, vec3(cx, cy, cz), radius);
    return io_ok_bytes(&out, sizeof(out));
}

LEAN_EXPORT lean_obj_res rlw_get_ray_collision_box(
        float px, float py, float pz, float dx, float dy, float dz,
        float minX, float minY, float minZ, float maxX, float maxY, float maxZ) {
    Ray ray = ray_from_parts(px, py, pz, dx, dy, dz);
    BoundingBox box = box_from_parts(minX, minY, minZ, maxX, maxY, maxZ);
    RayCollision out = GetRayCollisionBox(ray, box);
    return io_ok_bytes(&out, sizeof(out));
}

LEAN_EXPORT lean_obj_res rlw_get_ray_collision_triangle(
        float px, float py, float pz, float dx, float dy, float dz,
        float x1, float y1, float z1, float x2, float y2, float z2, float x3, float y3, float z3) {
    Ray ray = ray_from_parts(px, py, pz, dx, dy, dz);
    RayCollision out = GetRayCollisionTriangle(ray, vec3(x1, y1, z1), vec3(x2, y2, z2), vec3(x3, y3, z3));
    return io_ok_bytes(&out, sizeof(out));
}

/* ------------------------------------------------------------------------- */
/* Gamepad, touch and gestures                                                */
/* ------------------------------------------------------------------------- */

LEAN_EXPORT uint8_t rlw_is_gamepad_available(int32_t gamepad) {
    return IsGamepadAvailable((int)gamepad) ? 1 : 0;
}

LEAN_EXPORT uint8_t rlw_is_gamepad_button_down(int32_t gamepad, int32_t button) {
    return IsGamepadButtonDown((int)gamepad, (int)button) ? 1 : 0;
}

LEAN_EXPORT uint8_t rlw_is_gamepad_button_pressed(int32_t gamepad, int32_t button) {
    return IsGamepadButtonPressed((int)gamepad, (int)button) ? 1 : 0;
}

LEAN_EXPORT uint8_t rlw_is_gamepad_button_released(int32_t gamepad, int32_t button) {
    return IsGamepadButtonReleased((int)gamepad, (int)button) ? 1 : 0;
}

LEAN_EXPORT uint8_t rlw_is_gamepad_button_up(int32_t gamepad, int32_t button) {
    return IsGamepadButtonUp((int)gamepad, (int)button) ? 1 : 0;
}

LEAN_EXPORT int32_t rlw_get_gamepad_button_pressed(void) {
    return GetGamepadButtonPressed();
}

LEAN_EXPORT int32_t rlw_get_gamepad_axis_count(int32_t gamepad) {
    return GetGamepadAxisCount((int)gamepad);
}

LEAN_EXPORT float rlw_get_gamepad_axis_movement(int32_t gamepad, int32_t axis) {
    return GetGamepadAxisMovement((int)gamepad, (int)axis);
}

LEAN_EXPORT int32_t rlw_set_gamepad_mappings(lean_object *mappings) {
    return SetGamepadMappings(lean_string_cstr(mappings));
}

LEAN_EXPORT lean_obj_res rlw_get_touch_x(void) { return io_ok_int32(GetTouchX()); }
LEAN_EXPORT lean_obj_res rlw_get_touch_y(void) { return io_ok_int32(GetTouchY()); }
LEAN_EXPORT int32_t rlw_get_touch_point_id(int32_t index) { return GetTouchPointId((int)index); }
LEAN_EXPORT lean_obj_res rlw_get_touch_point_count(void) { return io_ok_int32(GetTouchPointCount()); }

LEAN_EXPORT lean_obj_res rlw_get_touch_position(int32_t index) {
    Vector2 out = GetTouchPosition((int)index);
    return io_ok_bytes(&out, sizeof(out));
}

LEAN_EXPORT lean_obj_res rlw_set_gestures_enabled(uint32_t flags) {
    SetGesturesEnabled((unsigned int)flags);
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_is_gesture_detected(uint32_t gesture) {
    return IsGestureDetected((unsigned int)gesture) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_get_gesture_detected(void) { return io_ok_int32(GetGestureDetected()); }
LEAN_EXPORT lean_obj_res rlw_get_gesture_hold_duration(void) { return io_ok_float32(GetGestureHoldDuration()); }
LEAN_EXPORT lean_obj_res rlw_get_gesture_drag_angle(void) { return io_ok_float32(GetGestureDragAngle()); }
LEAN_EXPORT lean_obj_res rlw_get_gesture_pinch_angle(void) { return io_ok_float32(GetGesturePinchAngle()); }

LEAN_EXPORT lean_obj_res rlw_get_gesture_drag_vector(void) {
    Vector2 out = GetGestureDragVector();
    return io_ok_bytes(&out, sizeof(out));
}

LEAN_EXPORT lean_obj_res rlw_get_gesture_pinch_vector(void) {
    Vector2 out = GetGesturePinchVector();
    return io_ok_bytes(&out, sizeof(out));
}

/* ------------------------------------------------------------------------- */
/* Window, clipboard and random extras                                        */
/* ------------------------------------------------------------------------- */

static lean_obj_res io_ok_string(const char *value) {
    if (value == NULL) return io_ok_bytes("", 0);
    return io_ok_bytes(value, strlen(value));
}

LEAN_EXPORT lean_obj_res rlw_get_window_position(void) {
    Vector2 out = GetWindowPosition();
    return io_ok_bytes(&out, sizeof(out));
}

LEAN_EXPORT int32_t rlw_get_current_monitor(void) { return GetCurrentMonitor(); }

LEAN_EXPORT lean_obj_res rlw_get_monitor_position(int32_t monitor) {
    Vector2 out = GetMonitorPosition((int)monitor);
    return io_ok_bytes(&out, sizeof(out));
}

LEAN_EXPORT int32_t rlw_get_monitor_physical_width(int32_t monitor) {
    return GetMonitorPhysicalWidth((int)monitor);
}

LEAN_EXPORT int32_t rlw_get_monitor_physical_height(int32_t monitor) {
    return GetMonitorPhysicalHeight((int)monitor);
}

LEAN_EXPORT lean_obj_res rlw_get_monitor_name(int32_t monitor) {
    return io_ok_string(GetMonitorName((int)monitor));
}

LEAN_EXPORT lean_obj_res rlw_set_window_min_size(int32_t width, int32_t height) {
    SetWindowMinSize((int)width, (int)height);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_window_max_size(int32_t width, int32_t height) {
    SetWindowMaxSize((int)width, (int)height);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_set_window_focused(void) {
    SetWindowFocused();
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_clear_window_state(uint32_t flags) {
    ClearWindowState((unsigned int)flags);
    return io_ok_unit();
}

LEAN_EXPORT uint8_t rlw_is_window_state(uint32_t flags) {
    return IsWindowState((unsigned int)flags) ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_set_window_icon(size_t imageHandle) {
    Image *image = (Image *)imageHandle;
    if (image != NULL) SetWindowIcon(*image);
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_get_clipboard_text(void) {
    return io_ok_string(GetClipboardText());
}

LEAN_EXPORT lean_obj_res rlw_set_clipboard_text(lean_object *text) {
    SetClipboardText(lean_string_cstr(text));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_get_clipboard_image(void) {
    Image image = GetClipboardImage();
    return io_ok_usize((size_t)image_alloc(image));
}

LEAN_EXPORT lean_obj_res rlw_set_random_seed(uint32_t seed) {
    SetRandomSeed((unsigned int)seed);
    return io_ok_unit();
}

LEAN_EXPORT int32_t rlw_get_random_value(int32_t min, int32_t max) {
    return GetRandomValue((int)min, (int)max);
}

LEAN_EXPORT lean_obj_res rlw_open_url(lean_object *url) {
    OpenURL(lean_string_cstr(url));
    return io_ok_unit();
}

LEAN_EXPORT lean_obj_res rlw_get_application_directory(void) {
    return io_ok_string(GetApplicationDirectory());
}

LEAN_EXPORT uint8_t rlw_is_file_dropped(void) {
    return IsFileDropped() ? 1 : 0;
}

LEAN_EXPORT lean_obj_res rlw_get_gamepad_name(int32_t gamepad) {
    return io_ok_string(GetGamepadName((int)gamepad));
}

LEAN_EXPORT lean_obj_res rlw_get_key_name(int32_t key) {
    return io_ok_string(GetKeyName((int)key));
}
