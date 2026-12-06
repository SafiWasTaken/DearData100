class Button {

  float x;
  float y;
  float w;
  float h;

  String label;
  

  Button(float xPos, float yPos, float width, float height, String text) {

    
    
    x = xPos;
    y = yPos;
    w = width;
    h = height;

    label = text;
  }
  
  
  void display() {

  fill(220);

  rect(x, y, w, h);

  fill(0);

  textSize(12);

  text(label, x + 20, y + 25);

}


boolean isClicked() {

  if(mouseX > x &&
     mouseX < x + w &&
     mouseY > y &&
     mouseY < y + h) {

    return true;
  }

  return false;
}

}
