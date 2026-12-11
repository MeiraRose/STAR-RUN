class StarShip {

  PVector position = new PVector(-200, 0); //beggining position of the ship
  PVector velocity = new PVector(0, 0); //velocity of the ship

  PVector acceleration = new PVector(0, 0); //movement will be done through acceleration
  
  float parrySpin = 0;
  
  StarShip() {
  } //end of constructor

  void display() {
    noStroke();
    fill(20);

    float xpos = position.x;
    float ypos = position.y;
    
    pushMatrix();
    translate(xpos, ypos);
    rotate(radians(parrySpin));

    triangle(-20, -20, -20, +20, +20, 0); //draws the wings

    fill(255);

    triangle(0, -8, 0, 8, 25, 0); // white lines
    triangle(1, -8, 1, 8, -30, 0);//white lines

    stroke(0);

    line(22, 0, -28, 0); //middle black line

    noStroke();

    fill(0);

    triangle(12, -4, 12, 4, 25, 0); //middle black part
    triangle(12, -4, 12, 4, -25, 0);//middle black part

    //left dash indicator
    if ( leftDash == dashTimer) {
      fill(0, 220, 70); //green if dash is ready
      triangle(-18, -13, -12, -6, -5, -7);
    } else {
      fill(150, 40, 80); //red if dash is not ready
      triangle(-18, -13, -12, -6, -5, -7);
    }
    //right dash indicator
    if (rightDash == dashTimer) {
      fill(0, 220, 70); // green
      triangle(-18, 13, -12, 6, -5, 7);
    } else {
      fill(150, 40, 80); // red
      triangle(-18, 13, -12, 6, -5, 7);
    }
    popMatrix();
  } //end of display

  void move() {
    
    aParry();
    border();

    position.add(velocity);
    velocity.add(acceleration);

    if (velocity.y < 0) {
      velocity.y = constrain(velocity.y + 0.009, -3, 0);
    }
    if (velocity.y > 0) {
      velocity.y = constrain(velocity.y - 0.009, 0, 3);
    }
    if (velocity.x < 0) {
      velocity.x = constrain(velocity.x + 0.009, -3, 0);
    }
    if (velocity.x > 0) {
      velocity.x = constrain(velocity.x - 0.009, 0, 3);
    }
  } //end of move

  void border() {
    position.x = constrain(position.x, -270, 100); //constrain x
    position.y = constrain(position.y, -270, 270); //constrain y
  } //end of border
  
  void aParry(){
    if (parry == true){
      parrySpin = parrySpin + 15;
    }
    if (parrySpin == 360){
      parry = false;
      parrySpin = 0;
    }
  } //end of aParry
} // end of StarShip
