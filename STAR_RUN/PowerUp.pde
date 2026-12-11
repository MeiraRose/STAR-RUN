class PowerUp {
  int lane = 2;
  int pLane = 1;

  float offsetRNG = 1;
  float variance = 1;
  color c = 1;

  float baseSize = 30;
  int numPoints = int(random(10, 19));

  PVector position = new PVector(width/2 + 100, 0);
  PVector velocity = new PVector(random(-1.6, -1.4), 0);

  PVector acceleration = new PVector(-0.00001, 0);

  float [] numbers = new float[numPoints];

  PowerUp() {
    laneMath();

    for (int i = 0; i < numbers.length; i++) {
      numbers[i] = random(1.4, 2);
      
    } //end of for loop
  } //end of constructor
  
  void display() {

    rectMode(CENTER);
    fill(240);
    rect(position.x, lane, 20, 80);
  } //end of display

  void move() {
    position.add(velocity);
    velocity.add(acceleration);
  } //end of move

  void laneMath() {
    int screenOffset = 300;
    lane = (200*(int(constrain(random (1, 4), 1, 3)))-100) - screenOffset;
  } //end of laneMath
} //end of class
