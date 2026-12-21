#version 330 compatibility

uniform sampler2D gtexture;
uniform sampler2D lightmap;
uniform sampler2D shadowtex0;   // depth buffer from the light's perspective
uniform mat4 shadowModelView;   // model to view matrix
uniform mat4 shadowProjection;  // projection matrix
const int shadowMapResolution = 2048;
const float shadowDistance    = 80.0;

in vec2 texcoord;
in vec2 lmcoord;
in vec3 playerPos;  // player position without rotations
in vec4 glcolor;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

void main() {
  color = texture(gtexture, texcoord) * glcolor;
  color *= texture(lightmap, lmcoord);

  vec4 shadowClip   = shadowProjection *
                      shadowModelView * vec4(playerPos.xyz, 1.0);
  vec3 shadowNDC    = shadowClip.xyz / shadowClip.w;
  vec3 shadowScreen = shadowNDC * 0.5 + 0.5;

  if (texture(shadowtex0, shadowScreen.xy).r < shadowScreen.z - 0.001) {
    color.rgb *= 0.5;
  }

  if (color.a < 0.1) {
    discard;
  }
}
