const std = @import("std");
const builtin = @import("builtin");
const build_config = @import("build_config");

pub const c = @cImport({
    if (build_config.use_gles) {
        @cInclude("glad/gles2.h");
        // Include EGL for eglGetProcAddress on Android
        if (builtin.abi == .android) {
            @cInclude("EGL/egl.h");
        }
    } else {
        @cInclude("glad/gl.h");
    }
});
