#version 430 core

// Platform identification
#define PLATFORM_DESKTOP 1

// Texture sampling - desktop uses pixel coordinates with sampler2DRect
#define ATLAS_SAMPLER sampler2DRect
// tex_size is unused on desktop but kept for API compatibility with ES
#define SAMPLE_ATLAS(sampler, coord, tex_size) texture(sampler, coord)
