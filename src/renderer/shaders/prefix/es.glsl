#version 310 es
#extension GL_EXT_shader_io_blocks : enable
precision highp float;
precision highp int;
precision highp sampler2D;

// Platform identification
#define PLATFORM_ES 1

// Texture sampling - ES uses normalized coordinates with sampler2D
#define ATLAS_SAMPLER sampler2D
#define SAMPLE_ATLAS(sampler, coord, tex_size) texture(sampler, coord / tex_size)
