class Astroid {

  int lane = 2; //used to calculate which lane astroids should spawn in

  PVector position = new PVector(width +50, 0); //beggining position of astroids
  PVector velocity = new PVector(random(-1.8, -1), 0); //velocity of astroids
  
  PVector acceleration = new PVector(-0.00001,0); 
  //Scaling of the game, as the game goes on this scales the speed of astroids

  
  Astroid () {
    laneMath();
  } //end of constructor


  void display() {

    //circle(position.x, lane-300, 50); //placeholder
    
  } //end of display

  void move() {
    position.add(velocity);
    velocity.add(acceleration);
  }
  
  void laneMath() {

    lane = (200*(int(constrain(random (1, 4), 1, 3)))-100);

    //Math to randomly select a "lane" or a third of the screen to spawn an astroid in,
    //We get a constrained random number between 1 and 3, then add it to the function
    // 200x - 100 to output the middle of each lane.

    //lane 1 = 100
    //lane 2 = 300
    //lane 3 = 500
    
  } //end of laneMath
  
  void generateMesh(){
    
  } //end of generateMesh
} //end of class
