class PowerUp {
  int lane = 2;
  int pLane = 1;

  PVector position = new PVector(width/2 + 600, 0);
  PVector velocity = new PVector(-1.4, 0);

  PVector acceleration = new PVector(-0.0005, 0);

  PowerUp() {
    laneMath();
    selectUpgrade();
  } //end of constructor
  
  void display() {

    rectMode(CENTER);
    
    if (giveParry == true){
      fill(120,40,180);
    } else if (speedBuff == true){
      fill(0,150,255);
    }
    
    rect(position.x, lane, 20, 80);
  } //end of display

  void move() {
    position.add(velocity);
    velocity.add(acceleration);
    
    getUpgrade();
  } //end of move

  void laneMath() {
    int screenOffset = 300;
    lane = (200*(int(constrain(random (1, 4), 1, 3)))-100) - screenOffset;
  } //end of laneMath
  
  void getUpgrade(){
    if (((ship.position.x + 15 >= position.x - 15) && (ship.position.x - 25 <= position.x + 15)) &&
    (ship.position.y + 15 >= lane - 45) && (ship.position.y - 15 <= lane + 45)){
      
      if (giveParry == true){
        haveParry = true;
      }
      
      delete = true;
      fill(0,0,255);
      circle(position.x,lane, 5);
    }
  } //end of getUpgrade
  
  
  void selectUpgrade(){
    int sel;
    sel = int(constrain(random (1, 3), 1, 2));
    
    if (sel == 1){
      speedBuff = true;
      println("speed");
    } else if (sel == 2){
      giveParry = true;
      println("parry");
    }
  } //end of selectUpgrade
} //end of class
