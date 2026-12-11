/* //=========================================================================
This class is a copy of astroid with a lot of stuff removed, everthing commented
out right now is code ill work on later, it was supposed to be for this project
but I ran into an annoying bug that I'll just fix later
*/ //=========================================================================
class PowerUp {
  int lane = 2;
  int pLane = 1;

  PVector position = new PVector(width/2 + 600, 0);
  PVector velocity = new PVector(-1.4, 0);

  PVector acceleration = new PVector(-0.0005, 0);

  float t = 0;
  float tt = 0;

  PowerUp() {
    laneMath();
    selectUpgrade();
  } //end of constructor

  void display() {

    rectMode(CENTER);

    if (giveParry == true) {
      fill(120, 40, 180);
    }
    //} else if (speedBuff == true) {
    //  fill(0, 150, 255);
    //}

    rect(position.x, lane, 20, 80);
  } //end of display

  void move() {
    t = constrain(t +1, 0, tt);
      
    position.add(velocity);
    velocity.add(acceleration);

    getUpgrade();
    //speeed();
    //print(speedBuff);
  } //end of move

  void laneMath() {
    int screenOffset = 300;
    lane = (200*(int(constrain(random (1, 4), 1, 3)))-100) - screenOffset;
  } //end of laneMath

  void getUpgrade() {
    if (((ship.position.x + 15 >= position.x - 15) && (ship.position.x - 25 <= position.x + 15)) &&
      (ship.position.y + 15 >= lane - 45) && (ship.position.y - 15 <= lane + 45)) {

      if (giveParry == true) {
        haveParry = true;
      }
      //if (speedBuff == true){
      //  haveSpeed = true;
      //  println("i");
      //}

      delete = true;
      fill(0, 0, 255);
      circle(position.x, lane, 5);
    }
  } //end of getUpgrade


  void selectUpgrade() {
    int sel;
    sel = int(constrain(random (2, 3), 2, 2));

    if (sel == 1) {
      //speedBuff = true;
      println("speed");
    } else if (sel == 2) {
      giveParry = true;
      println("parry");
    }
  } //end of selectUpgrade
/* //===============================================================================
  void speeed () {
    if (speedBuff == true) {
      tt = 600;

      if (t == tt) {
        haveSpeed = false;
        speedBuff = false;
        t = 0;
      }
    }
  } //end of speeed
*/ //==============================================================================
} //end of class
