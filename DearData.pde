
Table DataItems;
FitnessDay[] days;

int currentGraph = 1; //steps graph
int maxSteps = 0;
float maxDistance = 0;
int maxCalories = 0;


void setup() {
  size(800, 600);


  DataItems = loadTable("DataItems.csv", "header");
  days = new FitnessDay[DataItems.getRowCount()];
  for(int i = 0; i < DataItems.getRowCount(); i++) {

  String date = DataItems.getString(i, "Date");
  int steps = DataItems.getInt(i, "Daily steps");
  float distance = DataItems.getFloat(i, "Distance (km)");
  int calories = DataItems.getInt(i, "Energy (Calories burnt)");

  days[i] = new FitnessDay(date, steps, distance, calories);

}
  
  

  println(DataItems.getRowCount()); //biggest data value
  
  for(int i = 0; i < DataItems.getRowCount(); i++) {

  int steps = DataItems.getInt(i, "Daily steps");
  float distance = DataItems.getFloat(i, "Distance (km)");
  int calories = DataItems.getInt(i, "Energy (Calories burnt)");

  if(steps > maxSteps) {
    maxSteps = steps;
  }

  if(distance > maxDistance) {
    maxDistance = distance;
  }

  if(calories > maxCalories) {
    maxCalories = calories;
  }

}
  
}


void draw() {
  //add creative background + theme later


  background(255);

  line(100, 500, 700, 500);
  line(100, 500, 100, 100);

  fill(0);

  textSize(10);

 if (currentGraph == 1) {

  text("0", 70, 500);
  text("4000", 60, 410);
  text("8000", 60, 325);
  text("12000", 50, 240);
  text("16000", 50, 155);

}

else if (currentGraph == 2) {

  text("0", 70, 500);
  text("4", 70, 410);
  text("8", 70, 325);
  text("12", 65, 240);
  text("16", 65, 155);

}

else if (currentGraph == 3) {

  text("0", 70, 500);
  text("100", 55, 410);
  text("200", 55, 325);
  text("300", 55, 240);
  text("400", 55, 155);

}


  fill(0, 100, 255);

textSize(16);

text("Press 1 = Steps   2 = Distance   3 = Calories", 180, 80);

  for (int i = 0; i < DataItems.getRowCount(); i++)
  {

  int steps = days[i].steps;

  float distance = days[i].distance;

  int calories = days[i].calories;
  

    float barHeight = 0;


    //adjusting graph size
    float graphWidth = 600;

    float barWidth = graphWidth / DataItems.getRowCount();

    float x = 100 + i * barWidth;


if (currentGraph == 1) {

  fill(0, 100, 255);

  barHeight = map(steps, 0, maxSteps, 0, 350);

  rect(x, 500 - barHeight, barWidth, barHeight);

}

else if (currentGraph == 2) {

  fill(255, 165, 0);

  barHeight = map(distance, 0, maxDistance, 0, 350);

  rect(x, 500 - barHeight, barWidth, barHeight);

}

else if (currentGraph == 3) {

  fill(255, 0, 0);

  barHeight = map(calories, 0, maxCalories, 0, 350);

  rect(x, 500 - barHeight, barWidth, barHeight);

}

if (mouseX > x && mouseX < x + barWidth && mouseY > 500 - barHeight && mouseY < 500) {

  fill(0);

  if(currentGraph == 1) {
    text(steps + " steps", 550,120);
  }

  else if(currentGraph == 2) {
    text(distance + " km", 550,120);
  }

  else if(currentGraph == 3) {
    text(calories + " calories", 550,120);
  }

}

    fill(0);


    //add a proper x and y headings!

    textSize(10);
    if (i == 0 || (i +1) % 5 ==0) {

      text("Day" + (i + 1), x, 520);
    }



    textSize(24);
    
if(currentGraph == 1) {
  text("Daily Steps", 300, 50);
}

else if(currentGraph == 2) {
  text("Distance Travelled", 250, 50);
}

else if(currentGraph == 3) {
  text("Calories Burned", 270, 50);
}

    fill(0, 100, 255);
  }
}

void keyPressed() {

  if (key == '1') {
    currentGraph = 1;
  }

  if (key == '2') {
    currentGraph = 2;
  }

  if (key == '3') {
    currentGraph = 3;
  }

}
