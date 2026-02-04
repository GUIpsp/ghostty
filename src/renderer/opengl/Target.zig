//! Represents a render target.
//!
//! In this case, an OpenGL renderbuffer-backed framebuffer.
const Self = @This();

const std = @import("std");
const Allocator = std.mem.Allocator;
const gl = @import("opengl");

const log = std.log.scoped(.opengl);

/// Options for initializing a Target
pub const Options = struct {
    /// Desired width
    width: usize,
    /// Desired height
    height: usize,

    /// Internal format for the renderbuffer.
    internal_format: gl.Texture.InternalFormat,
};

/// The underlying `gl.Framebuffer` instance.
framebuffer: gl.Framebuffer,

/// The underlying `gl.Renderbuffer` instance.
renderbuffer: gl.Renderbuffer,

/// Current width of this target.
width: usize,
/// Current height of this target.
height: usize,

pub fn init(opts: Options) !Self {
    log.debug("Target.init: creating target {}x{} internal_format={}", .{
        opts.width, opts.height, @intFromEnum(opts.internal_format),
    });

    const rbo = gl.Renderbuffer.create() catch |err| {
        log.err("Target.init: Renderbuffer.create failed: {}", .{err});
        return err;
    };
    const bound_rbo = rbo.bind() catch |err| {
        log.err("Target.init: Renderbuffer.bind failed: {}", .{err});
        return err;
    };
    defer bound_rbo.unbind();
    bound_rbo.storage(
        opts.internal_format,
        @intCast(opts.width),
        @intCast(opts.height),
    ) catch |err| {
        log.err("Target.init: Renderbuffer.storage failed: {}", .{err});
        return err;
    };

    const fbo = gl.Framebuffer.create() catch |err| {
        log.err("Target.init: Framebuffer.create failed: {}", .{err});
        return err;
    };
    const bound_fbo = fbo.bind(.framebuffer) catch |err| {
        log.err("Target.init: Framebuffer.bind failed: {}", .{err});
        return err;
    };
    defer bound_fbo.unbind();
    bound_fbo.renderbuffer(.color0, rbo) catch |err| {
        log.err("Target.init: Framebuffer.renderbuffer failed: {}", .{err});
        return err;
    };

    log.debug("Target.init: success", .{});
    return .{
        .framebuffer = fbo,
        .renderbuffer = rbo,
        .width = opts.width,
        .height = opts.height,
    };
}

pub fn deinit(self: *Self) void {
    self.framebuffer.destroy();
    self.renderbuffer.destroy();
}
