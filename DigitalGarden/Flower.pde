class Flower {
  VideoData video;
  Petal[] petals;
  Stem stem;
  float x,y,r;
  int dots;

  Flower(VideoData v, float px, float py) {
    video=v; x=px; y=py;
    r=scaled(v.views,5,16,10);
    stem=new Stem(v.seconds);
    int n=v.likes<0 ? 0 : round(scaled(v.likes,3,12,8));
    petals=new Petal[n];
    for(int i=0;i<n;i++) petals[i]=new Petal(TWO_PI*i/n,r,palette[v.group]);
    dots=v.comments<=0 ? 0 : round(scaled(v.comments,1,14,7));
  }

  boolean isHovered() { return dist(mouseX,mouseY,x,y)<32; }

  void display() {
    pushMatrix(); translate(x,y);
    stem.display();
    for(Petal p : petals) p.display();
    fill(palette[video.group]); stroke(ink); strokeWeight(.8);
    if(video.likes<0 || video.comments<0) noFill();
    ellipse(0,0,r*.85,r*.85);
    noStroke(); fill(ink);
    for(int d=0;d<dots;d++) {
      float a=TWO_PI*d/dots;
      ellipse(cos(a)*(r*1.5+3),sin(a)*(r*1.5+3),2.5,2.5);
    }
    if(music != null && music.isSelected(video)) {
      noFill(); stroke(#D04A3A); strokeWeight(3); ellipse(0,0,68,68);
    } else if(isHovered()) {
      noFill(); stroke(ink); ellipse(0,0,64,64);
    }
    popMatrix();
  }

  void details() {
    float bx=constrain(mouseX+15,10,width-390), by=constrain(mouseY+15,10,height-190);
    fill(#FFFDF5); stroke(ink); rect(bx,by,380,180,6);
    fill(ink); textSize(13); textAlign(LEFT,TOP);
    text("#"+video.id+"  "+video.title,bx+12,by+10,356,52);
    text(video.category,bx+12,by+65,356,32);
    text("Views: "+video.count(video.views)+"   Likes: "+video.count(video.likes),bx+12,by+100);
    text("Comments: "+video.count(video.comments)+"   Runtime: "+nf(video.seconds/60,0,1)+" min",bx+12,by+122);
    fill(palette[video.group]);
    text("♫  "+music.trackName(video),bx+12,by+144,356,20);
    fill(ink); textSize(11);
    text("Click to Play/Pause",bx+12,by+164);
    textAlign(LEFT,BASELINE);
  }
}
