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

void setup () {
  size (600, 600);
  rock = new Astroid();
}

void draw () {
  background (200);

  rock.display();
  println(rock.lane);
}

void mouseClicked(){
  rock.laneMath();
}
