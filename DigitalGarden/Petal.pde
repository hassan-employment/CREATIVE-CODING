class Petal {
  float angle, radius;
  color shade;

  Petal(float a, float r, color c) {
    angle=a; radius=r; shade=c;
  }

  void display() {
    pushMatrix(); rotate(angle); noStroke(); fill(shade,185);
    ellipse(0,-radius*1.72,radius*.75,radius*1.3);
    popMatrix();
  }
}
