class PowerUp {
  int lane = 2;
  int pLane = 1;

  PVector position = new PVector(width/2 + 100, 0);
  PVector velocity = new PVector(-1.4, 0);

  PVector acceleration = new PVector(-0.0005, 0);

  PowerUp() {
    laneMath();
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
  
  void getUpgrade(){
    if (((ship.position.x + 10 >= position.x - 10) && (ship.position.x - 20 <= position.x + 10)) &&
    (ship.position.y + 10 >= position.y - 10) && (ship.position.y - 20 <= position.y + 10)){
      
    }
  } //end of getUpgrade
  
  
  void selectUpgrade(){
    int sel;
    sel = int(constrain(random (1, 3), 1, 2));
    
    if (sel == 1){
      speedBuff = true;
    }
    if (sel == 2){
      haveParry = true;
    }
  } //end of selectUpgrade
} //end of class
