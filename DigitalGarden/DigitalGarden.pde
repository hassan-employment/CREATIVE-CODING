import ddf.minim.*;

Garden garden;
Legend legend;
MusicEngine music;
color ink = #343F38;
color[] palette = {#63856C,#C07858,#92739C,#547D9D,#B39A50};
String[] groups = {"Education / science", "Comedy / entertainment", "Music", "Finance / business", "Other"};

void setup() {
  size(1200, 850);
  smooth(4);
  textFont(createFont("SansSerif", 14));
  garden = new Garden(loadTable("videos.csv", "header"));
  legend = new Legend();
  music = new MusicEngine();
}

void draw() {
  background(#F7F7F4);
  garden.display();
  stroke(#B9B5A5); line(35, 640, width-35, 640);
  legend.display();

  fill(ink); noStroke(); textAlign(RIGHT, BASELINE);
  textSize(28); text("My YTvideo collection presented as a Garden", width-35, 775);
  textSize(14); text(garden.flowers.length + " videos / Dear Data 100", width-37, 802);
  textAlign(LEFT, BASELINE);
  Flower hovered = garden.hovered();
  if (hovered != null) hovered.details();
}

void mouseClicked() {
  Flower selected = garden.hovered();
  if (selected == null) return;
  music.play(selected.video);
}

void keyPressed() {
  if (key == ' ') music.togglePause();
  if (key == 's' || key == 'S') music.stop();
}

void dispose() {
  if (music != null) music.close();
  super.dispose();
}

int categoryGroup(String s) {
  if (s == null || s.trim().length() == 0) return 4;
  s = s.toLowerCase();
  if (s.contains("finance") || s.contains("business") || s.contains("trading") || s.contains("economics")) return 3;
  if (s.contains("educational") || s.contains("science") || s.contains("technology")) return 0;
  if (s.contains("comedy") || s.contains("entertainment") || s.contains("reaction")) return 1;
  if (s.contains("music")) return 2;
  return 4;
}

long readCount(TableRow row, String key) {
  String s = row.getString(key);
  if (s == null || s.trim().length()==0) return -1;
  return Long.parseLong(s.trim());
}

float scaled(float n, float lo, float hi, float maxLog) {
  return map(constrain(log(1+max(0,n))/log(10),0,maxLog),0,maxLog,lo,hi);
}
