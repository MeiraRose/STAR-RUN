class Astroid {
  int lane = 2; //used to calculate which lane astroids should spawn in
  int pLane = 1;
  
  float offsetRNG = 1;
  float variance = 1;
  color c = 1;
  
  float baseSize = 30;
  int numPoints = int(random(10,19));
  
  PVector position = new PVector(width/2 + 100, 0); //beggining position of astroids
  PVector velocity = new PVector(random(-1.6, -1.4), 0); //velocity of astroids

  PVector acceleration = new PVector(0, 0);
  //Scaling of the game, as the game goes on this scales the speed of astroids

  float [] numbers = new float[numPoints];

  Astroid () {
    laneMath();
    variance = random(1,2);
    c = color(random(60), random(50), random(100));

    for (int i = 0; i < numbers.length; i++){
      numbers[i] = random(1.4, 2);
    } //end of for loop

  } //end of constructor


  void display() {

    generateMesh(position.x, lane, numPoints, baseSize * variance, c);
    
    fill(255);
    circle(position.x, lane, 5); //debug tool: shows center of astroid
    
  } //end of display

  void move() {
    position.add(velocity);
    velocity.add(acceleration);
  }

  void laneMath() {

    int screenOffset = 300;
    lane = (200*(int(constrain(random (1, 4), 1, 3)))-100) - screenOffset;
    
    //Math to randomly select a "lane" or a third of the screen to spawn an astroid in,
    //We get a constrained random number between 1 and 3, then add it to the function
    // 200x - 100 to output the middle of each lane.

    //lane 1 = 100 //with translate = -200
    //lane 2 = 300 //with translate = 0
    //lane 3 = 500 //with translate = 200
  } //end of laneMath

/* //===================================================================================
                                      Mesh Generation
generateMesh is used to get a random astroid shape everytime
generateMesh takes an x and y position, as well as a number of nodes and a size,
representing the distance between nodes from center before offset
*/ //===================================================================================
  void generateMesh(float xPos, float yPos, int numPoints, float size, color c) {

    //float pointSize = 5; //debug tool: node size for node display

    fill(c);
    
    pushMatrix();
    beginShape(); //Begining to draw Astroid
    
    int thing = 0;
    
    for (float i = 1; i < TWO_PI; i = i + TWO_PI/numPoints) {

      thing = int(map(i, 0, TWO_PI, 0, numPoints -1)); //mapping i to the amount of nodes
      
      float x = (numbers[thing] * size * cos(i) + xPos); //gets the x value of nodes
      float y = (numbers[thing] * size * sin(i) + yPos); //gets the y value of nodes
      
      //circle(x, y, pointSize); //debug tool: display nodes
      
      vertex(x, y);
      
      
      println(x + " X");
      println(y + " Y");
      
      fill(255);
      stroke(255);
      circle(x, y, 5);
      stroke(0);
      fill(c);

      if (dist(mouseX - 300, mouseY - 300, position.x, lane) <=
      abs(dist(x,y, position.x, lane))){
        //fill(255);
        circle(position.x, lane + 200 ,abs(dist(x,y, position.x, lane)));
        //fill(255,0,0);
      
      }
      
      //println(offset(i, numPoints));
    } //end of for loop
    
    endShape(CLOSE); // ends drawing of Astroid
    popMatrix();
  } //end of generateMesh
} //end of class
