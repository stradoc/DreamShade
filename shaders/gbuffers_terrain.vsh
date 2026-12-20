#version 330 compatibility

out vec2 texcoord;  // texture coordinates for each block
out vec2 lmcoord;   // lightmap
out vec4 glcolor;   // colors which handle biome tint and shading

void main() {
  gl_Position = ftransform();
  texcoord    = (gl_MultiTexCoord0 * gl_TextureMatrix[0]).xy;
  lmcoord     = (gl_MultiTexCoord1 * gl_TextureMatrix[1]).xy;
  glcolor     = gl_Color;
}
