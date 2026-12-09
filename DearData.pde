
Table DataItems;
FitnessDay[] days;

Button stepsButton;
Button distanceButton;
Button caloriesButton;

int currentGraph = 1; //steps graph
int maxSteps = 0;
float maxDistance = 0;
int maxCalories = 0;
int graphMaxSteps = 20000;
float graphMaxDistance = 12;
int graphMaxCalories = 500;
String selectedDay = "None";
String selectedValue = "Hover over a bar";

boolean showDashboard = false;



void setup() {
  size(1000, 600);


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
  
  stepsButton = new Button(180, 80, 100, 40, "Steps");

  distanceButton = new Button(320, 80, 100, 40, "Distance");

  caloriesButton = new Button(460, 80, 100, 40, "Calories");
  
}


void draw() {
  //add themed background later


if (currentGraph == 1) {

  background(220, 235, 255);

}

else if (currentGraph == 2) {

  background(255, 219, 187);

}

else if (currentGraph == 3) {

  background(255, 235, 220);

}
  
  if(showDashboard) {

  // dashboard

  fill(240);

rect(730, 100, 240, 400);
fill(0);
textSize(18);
text("DATA SUMMARY", 790, 130);
textSize(12);
text("Current View:", 760, 180);

if(currentGraph == 1) {
  text("Steps", 760, 200);
}

else if(currentGraph == 2) {
  text("Distance", 760, 200);
}

else if(currentGraph == 3) {
  text("Calories", 760, 200);
}
text("Total Days:" , 760, 250);

text(DataItems.getRowCount() -7, 760, 270);


text("Highest Value:", 760, 320);
if(currentGraph == 1) {
  text(maxSteps, 760, 340);
}

else if(currentGraph == 2) {
  text(maxDistance + " km", 760, 340);
}

else if(currentGraph == 3) {
  text(maxCalories, 760, 340);
}

//dashboard 
text("Selected Day:", 760, 390);

text(selectedDay, 760, 410); 

text("Selected Value:", 760, 450);

text(selectedValue, 760, 470); 
  }

  line(100, 500, 700, 500);
  line(100, 500, 100, 100);
  

  fill(0);

  textSize(10);
  

 if (currentGraph == 1) {

  text("0", 70, 500);
  text("5000", 55, 410);
  text("10000", 45, 325);
  text("15000", 45, 240);
  text("20000", 45, 155);

}

else if (currentGraph == 2) {

  text("0", 70, 500);
  text("3", 70, 410);
  text("6", 70, 325);
  text("9", 70, 240);
  text("12", 65, 155);

}

else if (currentGraph == 3) {

  text("0", 70, 500);
  text("100", 55, 430);
  text("200", 55, 360);
  text("300", 55, 290);
  text("400", 55, 220);
  text("500", 55,150);

}


  fill(0, 100, 255);

textSize(16);

stepsButton.display();
distanceButton.display();
caloriesButton.display();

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

  barHeight = map(steps, 0, graphMaxSteps, 0, 350);

  rect(x, 500 - barHeight, barWidth, barHeight);

}

else if (currentGraph == 2) {

  fill(255, 165, 0);

  barHeight = map(distance, 0, graphMaxDistance, 0, 350);

  rect(x, 500 - barHeight, barWidth, barHeight);

}

else if (currentGraph == 3) {

  fill(255, 0, 0);

  barHeight = map(calories, 0, graphMaxCalories, 0, 350);

  rect(x, 500 - barHeight, barWidth, barHeight);

}

if (mouseX > x && mouseX < x + barWidth && mouseY > 500 - barHeight && mouseY < 500) {

  fill(0);

  if(currentGraph == 1) {
selectedDay = "Day" + (i + 1);
selectedValue = steps + "steps";
  }

  else if(currentGraph == 2) {
selectedDay = "Day" + (i + 1);
selectedValue = distance + "km";

  }

  else if(currentGraph == 3) {
selectedDay = "Day " + (i + 1);
selectedValue = calories + " calories";
  }

}

    fill(0);


    //proper x and y axis added

    textSize(10);
if(i == 0 ||
   i == 20 ||
   i == 40 ||
   i == 60 ||
   i == 80 ||
   i == 100) {

  text("Day " + (i ), x -13, 520);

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

void mousePressed() {

  
  if(stepsButton.isClicked()) {
    currentGraph = 1;
  }

  if(distanceButton.isClicked()) {
    currentGraph = 2;
  }

  if(caloriesButton.isClicked()) {
    currentGraph = 3;
  }

}

void keyPressed() {

  if(key == '1') {
    currentGraph = 1;
  }

  if(key == '2') {
    currentGraph = 2;
  }

  if(key == '3') {
    currentGraph = 3;
  }
    if(key == 'd' || key == 'D') {
    showDashboard = !showDashboard;
  }

}
