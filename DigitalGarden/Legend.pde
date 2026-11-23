class Legend {
  void display() {
    noStroke(); fill(ink); textSize(12);
    text("Colour = category   Size = views    Petals = likes   Dots = comments   Stem = runtime", 35, 674);
    text("Click to play/pause it. Space = pause/resume", 35, 696);
    for (int i=0; i<groups.length; i++) {
      int col = i%3;
      int row = i/3;
      float x = 43+col*205;
      float y = 727+row*30;
      fill(palette[i]); ellipse(x, y, 12, 12);
      fill(ink); text(groups[i], x+12, y+4);
    }
  }
}
