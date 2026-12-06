/* //==================================================================================
                                      STAR*RUN
In this game you play as a ship traveling through an astroid belt, and its your mission
to survive as long as you can!

Controls:
W --> Up
S --> Down
A --> Left
D --> Right

F --> Laser

*/ //==================================================================================

void setup () {
  size (600, 600);
}

void draw () {
  background (200);
  
  rectMode(CENTER);
  fill(255);
  noStroke();
  
  pushMatrix();
  translate(width/2,height/2);
  
  rect(0,0,200,200);
  
  popMatrix();
  
  int c = get(300, 300);
  println(c);
  
  if ( c == -1){
  fill(0);
  } else {
    fill(255,0,0);
  }
    
  circle(mouseX,mouseY,5);
  
  
}
