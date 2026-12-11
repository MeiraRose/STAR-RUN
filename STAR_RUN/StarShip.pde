class StarShip {

  PVector position = new PVector(-200, 0); //beggining position of the ship
  PVector velocity = new PVector(0, 0); //velocity of the ship

  PVector acceleration = new PVector(0, 0); //movement will be done through acceleration

  StarShip() {
    
  } //end of constructor

  void display() {

    noStroke();
    fill(20);

    float xpos = position.x;
    float ypos = position.y;

    pushMatrix();
    translate(xpos, ypos);

    triangle(-20, -20, -20, +20, +20, 0);

    fill(255);

    triangle(0, -8, 0, 8, 25, 0);

    triangle(1, -8, 1, 8, -30, 0);

    stroke(0);

    line(22, 0, -28, 0);

    noStroke();

    fill(0);

    triangle(12, -4, 12, 4, 25, 0);

    triangle(12, -4, 12, 4, -25, 0);

    popMatrix();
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
