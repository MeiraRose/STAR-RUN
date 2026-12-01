class Astroid {
  int lane = 2; //used to calculate which lane astroids should spawn in
  float offsetRNG = 1;

  PVector position = new PVector(width/2, 0); //beggining position of astroids
  PVector velocity = new PVector(random(-1.8, -1), 0); //velocity of astroids

  PVector acceleration = new PVector(-0.00001, 0);
  //Scaling of the game, as the game goes on this scales the speed of astroids


  Astroid () {
    laneMath();
  } //end of constructor


  void display() {

    generateMesh(position.x, lane, 18, 100);
    circle(position.x, lane, 50); //placeholder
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

    //lane 1 = 100
    //lane 2 = 300
    //lane 3 = 500
  } //end of laneMath

  //generateMesh is used to get a random astroid shape everytime
  //generateMesh takes an x and y position, as well as a number of nodes and a size,
  //representing the distance between nodes from center before offset
  void generateMesh(float xPos, float yPos, int numPoints, float size) {

    float pointSize = 5; //debug tool: node size for node display

    for (float i = 0; i < TWO_PI; i = i + TWO_PI/numPoints) {
      
      float x = (size * cos(i) + xPos); //gets the x value of nodes
      float y = (size * sin(i) + yPos); //gets the y value of nodes

      //circle(x, y, pointSize); //debug tool: display nodes
      
      println(offset(i, numPoints));
    } //end of for loop
    
    
    float [] numbers = new float[numPoints];
    
    for (int i = 0; i < numbers.length; i++){
      numbers[i] = random(1, 2);
    } //end of for loop
    println(numbers[4]);
  } //end of generateMesh

  float offset(float i, int numPoints) {
    float offsetPar = 1;

    offsetPar = (10 * offsetRNG * (i % TWO_PI/numPoints)) % offsetRNG;

    return offsetPar;
  } //end of offset

  void randomizer() {
    offsetRNG = random(1, 5); //random number as the base of the offset
    
  } //end of randomizer
} //end of class
