PShape astroid;

class Astroid {
  int lane = 2; //used to calculate which lane astroids should spawn in
  int pLane = 1;
  int hitBoxF = 0;
  int hitBoxL = 0;
  int hitBoxR = 0;
  
  int baseC =0;

  boolean hit = false;

  float offsetRNG = 1;
  float variance = 1;
  color c = 1;

  float baseSize = 30;
  int numPoints = int(random(10, 19));

  PVector position = new PVector(width/2 + 300, 0); //beggining position of astroids
  PVector velocity = new PVector(random(-1.6, -1.4), 0); //velocity of astroids

  PVector acceleration = new PVector(-0.005,0);
  //Scaling of the game, as the game goes on this scales the speed of astroids

  float [] numbers = new float[numPoints];




  Astroid () {
    laneMath(); //calling on lane math since everything after this point uses it
    variance = random(1, 2); //makes astroid size random
    
    c = color(random(60), random(50), random(100));

    //Array of random numbers to use for the mesh generation
    
    for (int i = 0; i < numbers.length; i++) {
      numbers[i] = random(1.4, 2);
      
    } //end of for loop
  } //end of constructor




  void display(float shipX, float shipY) {

    pushMatrix();
    translate(position.x, lane); //makes spin from center of nodes
    rotate(radians(frameCount/8)); //spins the astroids

    generateMesh(shipX, shipY, 0, 0, numPoints, baseSize * variance);

    overlay(0, 0, numPoints, baseSize * variance);

    popMatrix();
  } //end of display

  void move() {
    position.add(velocity);
    velocity.add(acceleration);

    checkHit();
    ouch();
  }

  void laneMath() {

    int screenOffset = 300;
    
    lane = (200*(int(constrain(random (1, 4), 1, 3)))-100) - screenOffset;

    /* //==================================================================================
    Math to randomly select a "lane" or a third of the screen to spawn an astroid in,
    We get a constrained random number between 1 and 3, then add it to the function
    200x - 100 to output the middle of each lane.

    lane 1 = 100 //with translate = -200
    lane 2 = 300 //with translate = 0
    lane 3 = 500 //with translate = 200
    */ //==================================================================================
  } //end of laneMath





   /* //===================================================================================
   Mesh Generation
   generateMesh is used to get a random astroid shape everytime
   generateMesh takes an x and y position, as well as a number of nodes and a size,
   representing the distance between nodes from center before offset
   */  //===================================================================================
  void generateMesh(float shipX, float shipY, float xPos, float yPos, int numPoints, float size) {

    //float pointSize = 5; //debug tool: node size for node display

    beginShape(); //Begining to draw Astroid

    int thing = 0;

    for (float i = 0.1; i < (TWO_PI); i = i + (TWO_PI/numPoints)) {

      thing = int(map(i, 0, TWO_PI, 0, numPoints -1)); //mapping i to the amount of nodes

      float x = (numbers[thing] * size * cos(i) + xPos); //gets the x value of nodes
      float y = (numbers[thing] * size * sin(i) + yPos); //gets the y value of nodes

      float j = (int(((i)*numPoints)/TWO_PI));
      //println(i);

      /* //========================================================================
      spawning nodes is done by spawning two sets of nodes between each other
      this is due to my experimentation while doing the hitboxes and
      i discovered this way is better.
      it helps with the debugging and is easier to change at any point
      */ //========================================================================
      
      if (j%2 == 1) {
        vertex(x, y);
      } else if (j%2 == 0) {
        vertex(x, y);
      }

      fill(255, 0, 0);
    } //end of for loop

    endShape(CLOSE); // ends drawing of Astroid

    if (position.x <= 200) {
      int sX = int(shipX+300);
      int sY = int(shipY+300);

      /* //=======================================================================
      hitBox of the ship.
      
      the get function gets the specific pixel data at a designated point, I use
      it here to test if the color of these three locations matches the key
      */ //=======================================================================
      
      hitBoxF = get(sX + 10, sY); //front of the ship
      hitBoxL = get(sX - 15, sY + 15); // right of ship
      hitBoxR = get(sX - 15, sY - 15); // left of ship
    }
  } //end of generateMesh





  /* //===========================================================================
  overlay is the same exact code as generateMesh, the only difference is the color
  because mesh uses a color key to know the hitBox, I need a way to overlay that color
  with whatever color I want, there are better ways to do this but this was the easiest
  to implement.
  */ //===========================================================================
  void overlay(float xPos, float yPos, int numPoints, float size) {
    
    beginShape();

    int thing = 0;

    for (float i = 0.1; i < (TWO_PI); i = i + (TWO_PI/numPoints)) {

      thing = int(map(i, 0, TWO_PI, 0, numPoints -1)); //mapping i to the amount of nodes

      float x = (numbers[thing] * size * cos(i) + xPos); //gets the x value of nodes
      float y = (numbers[thing] * size * sin(i) + yPos); //gets the y value of nodes

      float j = (int(((i)*numPoints)/TWO_PI));
      //println(i);

      if (j%2 == 1) {
        vertex(x, y);
      } else if (j%2 == 0) {
        vertex(x, y);
      }

      fill(c); //using the random color from the constructor
    } //end of for loop
    endShape(CLOSE); // ends drawing of Astroid
  } // end of overlay
  
  
  
  
  /* //==========================================================================
  compare colorkey with color on hitbox, if true set hit to true
  
  more accurately the key is a specific pixel data I test for
  the pixel data is -65536 or (255,0,0); 
  */ //==========================================================================
  
  void checkHit () {
    if ((( -65536 == hitBoxF) || (-65536 == hitBoxL) || (-65536 == hitBoxR))
    && (hit == false)){
      hit = true;
    }
    
    //I-frames when using parry
    if (parry == true){
      hit = false;
    }
  } // end of checkHit
  
  void ouch(){
    //sends astroids back if parried
    
    if ((parry == true) && 
    (dist(position.x, lane, ship.position.x, ship.position.y) <= 90)){
      acceleration.x = 10;
    }
  } //end of ouch
} //end of class
