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
ArrayList <Astroid> rocks;

float angle = 0;

void setup () {
  size (600, 600);
  rocks = new ArrayList <Astroid>();
  
  for (int i = 0; i < 1 ; i++){
    rocks.add(new Astroid());
  }
}

void draw () {
  pushMatrix();
  
  translate(width/2, height/2);
  rotate(radians(angle));
  
  background (200);

  for (int i = 0; i < rocks.size() ; i++){
    Astroid r = rocks.get(i);
    r.display();
    r.move();
  }
  popMatrix();
}

void mouseClicked(){
  //rock.laneMath();
  //rock.position.x = width/2;
}

void keyPressed(){
  angle = angle + 15;
}
