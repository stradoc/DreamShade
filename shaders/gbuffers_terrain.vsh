#version 330 compatibility

uniform float frameTimeCounter;
uniform mat4 gbufferModelViewInverse;
uniform vec3 cameraPosition;

in vec2 mc_Entity;
in vec2 mc_midTexCoord;

out vec2 texcoord;   // texture coordinates for each block
out vec2 lmcoord;    // lightmap
out vec3 playerPos;  // the player position without pitch/yaw
out vec4 glcolor;    // colors which handle biome tint and shading

void main() {
  vec3 playerPos = (gbufferModelViewInverse * gl_ModelViewMatrix * gl_Vertex).xyz;
  vec3 worldPos  = playerPos + cameraPosition;
  vec4 vertex    = gl_Vertex;
  texcoord       = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
  lmcoord        = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
  glcolor        = gl_Color;

  // LEAVES
  if (mc_Entity.x == 10001.0) {
    vertex.xyz += 0.05 * sin(frameTimeCounter + worldPos.x + worldPos.z);
  }

  // GRASS
  if (mc_Entity.x == 10002.0 && texcoord.y < mc_midTexCoord.y) {
    vertex.xz += 0.1 * sin(frameTimeCounter + worldPos.x + worldPos.z);
  }

  gl_Position = gl_ModelViewProjectionMatrix * vertex;
}
