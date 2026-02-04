const std = @import("std");

pub fn build(b: *std.Build) !void {
    const use_gles = b.option(bool, "gles", "Use OpenGL ES instead of desktop OpenGL") orelse false;

    // Create build_config options for the opengl module
    const options = b.addOptions();
    options.addOption(bool, "use_gles", use_gles);

    const module = b.addModule("opengl", .{ .root_source_file = b.path("main.zig") });
    module.addOptions("build_config", options);
    if (use_gles) {
        module.addIncludePath(b.path("../../vendor/glad-gles/include"));
    } else {
        module.addIncludePath(b.path("../../vendor/glad/include"));
    }
}
