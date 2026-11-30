class Astroid {

  int lane = 2;



  Astroid () {

    laneMath();

  } //end of constructor


  void display() {

    circle(width/2, lane, 50);

  } //end of display

  void laneMath() {

    lane = (200*(int(constrain(random (1, 4), 1, 3)))-100);

    //Math to randomly select a "lane" or a third of the screen to spawn an astroid in,
    //We get a constrained random number between 1 and 3, then add it to the function
    // 200x - 100 to output the middle of each lane.

    //lane 1 = 100
    //lane 2 = 300
    //lane 3 = 500

  } //end of laneMath
} //end of class
