//! Backend-specific configuration for OpenGL and OpenGL ES renderers.
//! This module encapsulates the differences between desktop OpenGL and OpenGL ES,
//! allowing the rest of the renderer code to use a unified configuration interface.

const build_config = @import("../../build_config.zig");
const gl = @import("opengl");

/// Configuration struct that encapsulates backend-specific settings.
pub const BackendConfig = struct {
    /// The texture target to use for atlas textures.
    /// Desktop OpenGL uses Rectangle textures with pixel coordinates,
    /// while OpenGL ES uses 2D textures with normalized coordinates.
    texture_target: gl.Texture.Target,

    /// Whether the backend supports GL_DEBUG_OUTPUT for debug callbacks.
    /// Available in desktop OpenGL 4.3+, not available in OpenGL ES 3.1.
    supports_debug_output: bool,

    /// Whether the backend supports GL_FRAMEBUFFER_SRGB for automatic
    /// sRGB conversion. Available in desktop OpenGL, not in OpenGL ES 3.1.
    supports_srgb_framebuffer: bool,

    /// Minimum required OpenGL version (major component).
    min_version_major: u32,

    /// Minimum required OpenGL version (minor component).
    min_version_minor: u32,
};

/// Configuration for desktop OpenGL 4.3+.
pub const desktop = BackendConfig{
    .texture_target = .Rectangle,
    .supports_debug_output = true,
    .supports_srgb_framebuffer = true,
    .min_version_major = 4,
    .min_version_minor = 3,
};

/// Configuration for OpenGL ES 3.1.
/// Note: ES 3.1 is required for SSBO support used in cell rendering shaders.
pub const es = BackendConfig{
    .texture_target = .@"2D",
    .supports_debug_output = false,
    .supports_srgb_framebuffer = false,
    .min_version_major = 3,
    .min_version_minor = 1,
};

/// The active configuration based on the build target.
pub const active = if (build_config.renderer == .opengles) es else desktop;
