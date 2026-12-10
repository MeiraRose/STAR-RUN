class StarShip {

  PVector position = new PVector(-200, 0); //beggining position of the ship
  PVector velocity = new PVector(0, 0); //velocity of the ship

  PVector acceleration = new PVector(0, 0); //movement will be done through acceleration

  StarShip() {
  } //end of constructor

  void display() {

    noStroke();
    fill(255);


    float xpos = position.x;
    float ypos = position.y;

    triangle(xpos - 20, ypos - 20,
      xpos - 20, ypos + 20,
      xpos + 20, ypos);
  } //end of display

  void move() {
    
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
    position.x = constrain(position.x, -270, 100);
    position.y = constrain(position.y, -270, 270);
  } //94 64
} // end of StarShip

void keyPressed() {

  //go left of ship
  if ((key == 'w') || (key == 'W')) {
    ship.acceleration.y = constrain(ship.acceleration.y - 0.2, -0.4, 0);
  }

  //go right of ship
  if ((key == 's') || (key == 'S')) {
    ship.acceleration.y = constrain(ship.acceleration.y + 0.2, 0, 0.4);
  }
  //go backwards of ship
  if ((key == 'a') || (key == 'A')) {
    ship.acceleration.x = constrain(ship.acceleration.x - 0.2, -0.4, 0);
  }
  //go forwards of ship
  if ((key == 'd') || (key == 'D')) {
    ship.acceleration.x = constrain(ship.acceleration.x + 0.2, 0, 0.4);
  }
} //end of keyPressed
