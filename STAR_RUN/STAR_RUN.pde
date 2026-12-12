/* //==================================================================================
 STAR*RUN
 In this game you play as a ship traveling through an astroid belt, and its your mission
 to survive as long as you can!
 
 Controls:
 W --> Up (left of ship)
 S --> Down (right of ship)
 A --> Left (back of ship)
 D --> Right (forward of ship)
 
 Left mouseClick --> dash up (left of ship dash)
 Right mouseClick --> dash down (right of ship dash)
 
 F --> parry (can only be done after crossing the purple squares, indicated by green dot)
 
 *///==================================================================================
boolean inPlay = false;

PImage background;

StarShip ship = new StarShip();

ArrayList <Astroid> rocks;
ArrayList <PowerUp> powers;

float angle = 0;
float spawn = 1;
float pSpawnRng = 1;

float dashTimer = 0;

float leftDash = 0;
float rightDash = 0;
int trailLength = 0;

boolean parry = false;
boolean haveParry = true;
boolean giveParry = false;
//boolean speedBuff = false;
boolean haveSpeed = true;

boolean delete = false;
int hitT =0;

void setup () {
  frameRate(120);
  size (600, 600);

  rocks = new ArrayList <Astroid>();
  powers = new ArrayList <PowerUp>();
  background = loadImage("space_background.png");
}

void draw () {
  if (inPlay == true) {
    
    background.resize(width, height);
    image(background, 0, 0);
    
    spawn = spawn + 1;

    dashTimer = 800;

    leftDash = constrain(leftDash + 1, 0, dashTimer);
    rightDash = constrain(rightDash + 1, 0, dashTimer);

    if (spawn >= 140) {
      rocks.add(new Astroid());
      spawn = 0;
    } else if (rocks.size() > 20) {
      rocks.remove(0);
    }

    //powerUps cooldown
    if ((frameCount % 1600) == 0) {
      powers.add(new PowerUp()); //adding new powerup
    } else if (powers.size() > 10) {
      powers.remove(0); //despawn after 7 spawn
    } else if (delete == true) {
      powers.remove(0);
      delete = false;
    }

    pushMatrix();

    translate(width/2, height/2);
    rotate(radians(angle)); //would be used spin the canvas but I left that out for this version



    //calling the functions for PowerUps
    for (int i = 0; i < powers.size(); i++) {
      PowerUp p = powers.get(i);
      p.display();
      p.move();
    }

    // StarShip function calls
    ship.display();
    ship.move();
    ship.acceleration.y = 0;
    ship.acceleration.x = 0;

    //calling the functions for Astroids
    for (int i = 0; i < rocks.size(); i++) {
      Astroid r = rocks.get(i);
      r.display(ship.position.x, ship.position.y);
      r.move();

      //big death boom
      if (r.hit == true) {
        hitT = constrain(hitT + 15, 0, 500);
        fill(200, 0, 20, 255-(hitT/2));
        circle(ship.position.x, ship.position.y, hitT);

        if (hitT == 500) {
          inPlay = false;
          rocks.remove(i);
          hitT = 0;
          r.hit = false;
        }
      }
    } //end of astroid function call for loop
    popMatrix();
  } //end of inPlay
  else {
    background(50,180,220);

    String s = "Click to Start";
    String conS = "left / right click --> dash, f --> ability";
    fill(0);
    textSize(60);
    textAlign(CENTER,CENTER);
    text(s, width/2, height/2 - 50);
    
    textSize(30);
    textAlign(CENTER,CENTER);
    text(conS, width/2, height/2 + 50);
  }
} //end of draw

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
  //same code as left dash
  if ((mouseButton == RIGHT) && (rightDash == dashTimer)) {
    ship.position.y = ship.position.y + 10;
    ship.velocity.y = +2;

    rightDash = 0;
  }
  
  if (inPlay == false){
    inPlay = true;
  }
} //end of mousePressed

void keyPressed() {
  /* //==============================================================================
   Keys work by increasing acceleration in that direction, but to keep from
   having acceleration go overboard it is constrained within the boundries of each key
   */  //==============================================================================
  //go left of ship
  if ((key == 'w') || (key == 'W')) {
    ship.acceleration.y = constrain(ship.acceleration.y - 0.3, -0.4, 0);
  }
  //go right of ship
  if ((key == 's') || (key == 'S')) {
    ship.acceleration.y = constrain(ship.acceleration.y + 0.3, 0, 0.4);
  }
  //go backwards of ship
  if ((key == 'a') || (key == 'A')) {
    ship.acceleration.x = constrain(ship.acceleration.x - 0.3, -0.4, 0);
    trailLength = trailLength - 10;
  }
  //go forwards of ship
  if ((key == 'd') || (key == 'D')) {
    ship.acceleration.x = constrain(ship.acceleration.x + 0.3, 0, 0.4);
    trailLength = trailLength + 10;
  }

  //parry
  if (((key == 'f') || (key == 'F')) && (haveParry == true)) {
    parry = true;
    haveParry = false;
  }
} //end of keyPressed
