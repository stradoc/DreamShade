#version 330 compatibility

out vec2 texcoord;
out vec2 lmcoord;
out vec4 glcolor;

void main() {
  gl_Position = ftransform();
}
