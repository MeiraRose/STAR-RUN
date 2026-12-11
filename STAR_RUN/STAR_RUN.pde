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
StarShip ship = new StarShip();

ArrayList <Astroid> rocks;
ArrayList <PowerUp> powers;

float angle = 0;
float spawn = 1;
float pSpawnRng = 1;

float dashTimer = 0;

float leftDash = 0;
float rightDash = 0;

void setup () {
  frameRate(120);
  size (600, 600);

  rocks = new ArrayList <Astroid>();
  powers = new ArrayList <PowerUp>();
}

void draw () {

  spawn = spawn + 1;
  
  dashTimer = 800;

  leftDash = constrain(leftDash + 1, 0, dashTimer);
  rightDash = constrain(rightDash + 1, 0, dashTimer);

  if (spawn >= 140) {
    rocks.add(new Astroid());
    spawn = 0;
  } else if (rocks.size() > 7) {
    rocks.remove(0);
  }

  if (frameCount % (1201 * pSpawnRng) >= (1200 * pSpawnRng)) {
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
    r.display(ship.position.x, ship.position.y);
    r.move();

    if (r.hit == true) {
      fill(255, 0, 0);
      circle(r.position.x, r.lane, 10);
      r.hit = false;
    }
  }

  ship.display();
  ship.move();
  ship.acceleration.y = 0;
  ship.acceleration.x = 0;

  popMatrix();
}

void mouseClicked() {
  // dash cooldowns
  
  //left of ship dash 
  if ((mouseButton == LEFT) && ( leftDash == dashTimer)) {
    ship.position.y = ship.position.y - 10; //small instant jump
    ship.velocity.y = -2; //most of the dash is this
    
    //velocity will always approuch 0, this lump sum increase allows for a slow
    //stop from the dash

    leftDash = 0; //reseting the timer
  }
  //right of ship dash
  if ((mouseButton == RIGHT) && (rightDash == dashTimer)) {
    ship.position.y = ship.position.y + 10;
    ship.velocity.y = +2; 

    rightDash = 0;
  }
}

void keyPressed() {

  //go left of ship
  if ((key == 'w') || (key == 'W')) {
    ship.acceleration.y = constrain(ship.acceleration.y - 0.2, -0.4, 0);
  }
  //go right of ship
  if ((key == 's') || (key == 'S')) {
    ship.acceleration.y = constrain(ship.acceleration.y + 0.2, 0, 0.4);
  }
  //go backwards of ship
  if ((key == 'a') || (key == 'A')) {
    ship.acceleration.x = constrain(ship.acceleration.x - 0.2, -0.4, 0);
  }
  //go forwards of ship
  if ((key == 'd') || (key == 'D')) {
    ship.acceleration.x = constrain(ship.acceleration.x + 0.2, 0, 0.4);
  }
} //end of keyPressed

void keyReleased() {
} //end of keyReleased
