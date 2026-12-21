#version 330 compatibility

in vec2 texcoord;
uniform sampler2D shadowtex0;
layout(location = 0) out vec4 fragColor;
uniform sampler2D colortex0;

void main() {
  fragColor = texture(colortex0, texcoord);
  /* 
    * vec3 color           = fragColor.rgb;
  float dist           = length(texcoord - 0.5);
  float vignetteWeight = 1.0 - smoothstep(0.4, 0.7, dist);
  float brightness     = (color.r + color.b + color.g) / 3.0;
  vec4 grayscale       = vec4(brightness, brightness, brightness, 1.0);

  fragColor = mix(fragColor, grayscale, 0.7);
  color     = fragColor.rgb;
  fragColor =
      fragColor = vec4(color * vignetteWeight, 1);
  */
}
