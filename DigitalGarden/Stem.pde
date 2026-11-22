class Stem {
  float length;

  Stem(float seconds) { length=scaled(seconds,8,30,5); }

  void display() {
    stroke(#61765A); strokeWeight(1.2); noFill();
    bezier(0,0,-5,length/3,4,length*.7,0,length);
    fill(#A6B28B); noStroke(); ellipse(-5,length*.65,12,5);
  }
}
