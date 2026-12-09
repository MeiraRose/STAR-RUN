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
ArrayList <PowerUp> powers;

float angle = 0;
float spawn = 1;
float pSpawnRng = 1;

void setup () {
  frameRate(120);
  size (600, 600);

  rocks = new ArrayList <Astroid>();

  for (int i = 0; i < 1; i++) {
    rocks.add(new Astroid());
  }
  
  powers = new ArrayList <PowerUp>();
  
  for (int i = 0; i < 1; i++) {
    powers.add(new PowerUp());
  }
}

void draw () {

  spawn = spawn + 1;

  if (spawn >= 140) {
    rocks.add(new Astroid());
    spawn = 0;
  } else if (rocks.size() > 7) {
    rocks.remove(0);
  }
   
  if (frameCount % (601 * pSpawnRng) >= (600 * pSpawnRng)) {
    powers.add(new PowerUp());
    
    pSpawnRng = random (1.2, 1.8);
    println(pSpawnRng);
  } else if (powers.size() > 7) {
    powers.remove(0);
  }

  pushMatrix();

  translate(width/2, height/2);
  rotate(radians(angle));

  background (200);
  
  for (int i = 0; i < powers.size(); i++) {
    PowerUp p = powers.get(i);
    p.display();
    p.move();
  }
  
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
