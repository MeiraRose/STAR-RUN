/* //==================================================================================
                                      STAR*RUN
In this game you play as a ship traveling through an astroid belt, and its your mission
to survive as long as you can!

Controls:
W --> Up
S --> Down
A --> Left
D --> Right

F --> Laser

*/ //==================================================================================

Astroid rock;
GenerateMesh mesh;

float angle = 0;

void setup () {
  size (600, 600);
  rock = new Astroid();
  mesh = new GenerateMesh();
}

void draw () {
  pushMatrix();
  
  translate(width/2, height/2);
  rotate(radians(angle));

  
  background (200);

  rock.display();
  rock.move();
  mesh.display();
  println(rock.lane);
  
  popMatrix();
}

void mouseClicked(){
  rock.laneMath();
  rock.position.x = width-150;
}

void keyPressed(){
  angle = angle + 15;
}
