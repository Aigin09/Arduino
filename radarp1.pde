import processing.serial.*; 

Serial myPort;

String data = "";
int iAngle = 0;
int iDistance = 0;

float pixsDistance;
String noObject;

void setup() {
  size(1200, 700);
  smooth();

  // ⚠️ ndrysho COM port sipas kompjuterit tënd
  myPort = new Serial(this, "COM4", 9600); 
  myPort.bufferUntil('.');
}

void draw() {
  // background me efekte blur për radar
  fill(0, 4);
  noStroke();
  rect(0, 0, width, height-height*0.065);

  drawRadar();
  drawLine();
  drawObject();
  drawText();
}

void serialEvent(Serial myPort) {
  data = myPort.readStringUntil('.');
  if (data != null) {
    data = trim(data);
    if (data.length() > 0) {
      int index1 = data.indexOf(",");
      if (index1 != -1) {
        try {
          iAngle = int(data.substring(0, index1));
          iDistance = int(data.substring(index1 + 1));
        } catch(Exception e) {
          println("Bad data: " + data);
        }
      }
    }
  }
}

void drawRadar() {
  pushMatrix();
  translate(width/2, height-height*0.074);
  noFill();
  strokeWeight(2);
  stroke(98, 245, 31);

  arc(0,0,width*0.9375,width*0.9375,PI,TWO_PI);
  arc(0,0,width*0.73,width*0.73,PI,TWO_PI);
  arc(0,0,width*0.521,width*0.521,PI,TWO_PI);
  arc(0,0,width*0.313,width*0.313,PI,TWO_PI);

  line(-width/2,0,width/2,0);
  line(0,0,(-width/2)*cos(radians(30)),(-width/2)*sin(radians(30)));
  line(0,0,(-width/2)*cos(radians(60)),(-width/2)*sin(radians(60)));
  line(0,0,(-width/2)*cos(radians(90)),(-width/2)*sin(radians(90)));
  line(0,0,(-width/2)*cos(radians(120)),(-width/2)*sin(radians(120)));
  line(0,0,(-width/2)*cos(radians(150)),(-width/2)*sin(radians(150)));
  popMatrix();
}

void drawObject() {
  if(iDistance > 40) return; // kufizo radarin deri 40cm

  pushMatrix();
  translate(width/2, height-height*0.074);
  strokeWeight(9);
  stroke(255, 10, 10);

  pixsDistance = iDistance * ((height-height*0.1666)*0.025);

  line(
    pixsDistance*cos(radians(iAngle)), 
    -pixsDistance*sin(radians(iAngle)), 
    (width-width*0.505)*cos(radians(iAngle)), 
    -(width-width*0.505)*sin(radians(iAngle))
  );
  popMatrix();
}

void drawLine() {
  pushMatrix();
  translate(width/2, height-height*0.074);
  strokeWeight(9);
  stroke(30, 250, 60);

  float r = height-height*0.12;
  line(0, 0, r*cos(radians(iAngle)), -r*sin(radians(iAngle)));
  popMatrix();
}

void drawText() {
  pushMatrix();
  if(iDistance>40) noObject = "Out of Range";
  else noObject = "In Range";

  fill(0,0,0);
  noStroke();
  rect(0, height-height*0.065, width, height);

  fill(98,245,31);
  textSize(25);
  text("10cm", width-width*0.3854, height-height*0.0833);
  text("20cm", width-width*0.281, height-height*0.0833);
  text("30cm", width-width*0.177, height-height*0.0833);
  text("40cm", width-width*0.0729, height-height*0.0833);

  textSize(40);
  text("N_Tech Radar", width-width*0.875, height-height*0.0277);
  text("Angle: " + iAngle + "°", width-width*0.48, height-height*0.0277);
  text("Distance: " + (iDistance<40 ? iDistance+" cm" : "Out of range"), width-width*0.26, height-height*0.0277);

  popMatrix();
}
