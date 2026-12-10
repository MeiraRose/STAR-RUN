class StarShip{
  
  PVector position = new PVector(-200, 0); //beggining position of the ship
  PVector velocity = new PVector(0, 0); //velocity of the ship

  PVector acceleration = new PVector(0, 0); //movement will be done through acceleration
  
  StarShip(){
    
  } //end of constructor
  
  void display(){
    
    noStroke();
    fill(255);
    triangle(position.x - 20, position.y - 20,
    position.x - 20, position.y + 20, 
    position.x + 20, position.y);
    
  } //end of display
  
  void move(){
    position.add(velocity);
    velocity.add(acceleration);
    
    
  } //end of move
}
