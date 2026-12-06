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
 
 *///==================================================================================
ArrayList <Astroid> rocks;

float angle = 0;
float spawn = 1;

void setup () {
  frameRate(120);
  size (600, 600);
  
  rocks = new ArrayList <Astroid>();

  for (int i = 0; i < 1; i++) {
    rocks.add(new Astroid());
  }
}

void draw () {

  spawn = spawn + 1;

  if (spawn >= 260) {
    //rocks.add(new Astroid());
    spawn = 0;
  } else if (rocks.size() > 2) {
    rocks.remove(0);
  }

  pushMatrix();

  translate(width/2, height/2);
  rotate(radians(angle));

  background (80);
  fill(255, 60);
  for (int i = 0; i < rocks.size(); i++) {
    Astroid r = rocks.get(i);
    r.display();
    r.move();
  }

  popMatrix();
}

void mouseClicked() {
  //rock.laneMath();
  //rocks.position.x = width/2;
  //rocks.add(new Astroid());
  //if (rocks.size() > 7) {
  //  rocks.remove(0);
  //}
  
  for (int i = 0; i < rocks.size(); i++) {
    Astroid r = rocks.get(i);
    r.velocity.x = 0;
    
  }
  
  //println(mouseX);
  //println(mouseY);
}

void keyPressed() {
  //angle = angle + 15;
  
  for (int i = 0; i < rocks.size(); i++) {
    Astroid r = rocks.get(i);
    r.velocity.x = -2;
    
  }
}
