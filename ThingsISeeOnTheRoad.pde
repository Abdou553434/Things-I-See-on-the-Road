
Table data;
RoadObservation[] observations;

void setup() {
  size(1200, 1000);

  data = loadTable("road_observations.csv", "header");

  observations = new RoadObservation[data.getRowCount()];

  for (int i = 0; i < data.getRowCount(); i++) {
    TableRow row = data.getRow(i);

    observations[i] = new RoadObservation(
      i + 1,
      row.getString("Object"),
      row.getString("Category"),
      row.getString("Colour"),
      row.getString("Date"),
      row.getString("Time")
    );
  }

  println("Number of observations: " + observations.length);
}

void draw() {
  background(245);

  fill(30);
  textAlign(LEFT);
  textSize(30);
  text("Things I See on the Road", 35, 45);

  textSize(15);
  fill(80);
  text("Visualising my 100 daily road observations", 35, 75);

  textSize(16);
  fill(30);
  text("Total observations: " + observations.length, 35, 110);

  float startX = 35;
  float startY = 150;
  float cellWidth = 108;
  float cellHeight = 65;
  float gapX = 9;
  float gapY = 9;

  for (int i = 0; i < observations.length; i++) {

    int column = i % 10;
    int rowNumber = i / 10;

    float x = startX + column * (cellWidth + gapX);
    float y = startY + rowNumber * (cellHeight + gapY);

    observations[i].display(x, y, cellWidth, cellHeight);
  }
}


// ---------------- ROAD OBSERVATION CLASS ----------------

class RoadObservation {

  int number;
  String object;
  String category;
  String colour;
  String date;
  String time;

  RoadObservation(int number, String object, String category,
                 String colour, String date, String time) {

    this.number = number;
    this.object = object;
    this.category = category;
    this.colour = colour;
    this.date = date;
    this.time = time;
  }

  void display(float x, float y, float w, float h) {

    fill(255);
    stroke(220);
    rect(x, y, w, h, 8);

    fill(100);
    noStroke();
    textAlign(LEFT);
    textSize(9);
    text("#" + number, x + 5, y + 11);

    drawObject(x + w/2, y + 28, category, colour);

    fill(30);
    textAlign(CENTER);
    textSize(10);
    text(object, x + 4, y + 48, w - 8, 12);

    fill(100);
    textSize(8);
    text(date + " | " + time, x + 3, y + 60, w - 6, 10);
  }
}


// ---------------- SHAPE DRAWING ----------------

void drawObject(float x, float y, String category, String colour) {

  int c = getColour(colour);

  fill(c);
  stroke(70);

  if (category.equals("Transport")) {
    ellipse(x, y, 23, 23);

  } else if (category.equals("Nature")) {
    triangle(x, y - 13, x - 13, y + 11, x + 13, y + 11);

  } else if (category.equals("Building")) {
    rectMode(CENTER);
    rect(x, y, 23, 23);
    rectMode(CORNER);

  } else if (category.equals("People")) {
    ellipse(x, y - 7, 8, 8);
    line(x, y - 3, x, y + 9);
    line(x, y + 2, x - 7, y + 7);
    line(x, y + 2, x + 7, y + 7);

  } else {
    quad(x, y - 13, x + 13, y, x, y + 13, x - 13, y);
  }
}


// ---------------- COLOUR MAPPING ----------------

int getColour(String colourName) {

  if (colourName.equals("Red")) {
    return color(220, 60, 60);
  } else if (colourName.equals("Green")) {
    return color(70, 170, 90);
  } else if (colourName.equals("Blue")) {
    return color(70, 120, 220);
  } else if (colourName.equals("White")) {
    return color(245);
  } else if (colourName.equals("Black")) {
    return color(40);
  } else if (colourName.equals("Yellow")) {
    return color(235, 200, 50);
  } else if (colourName.equals("Silver")) {
    return color(170, 175, 180);
  } else if (colourName.equals("Pink")) {
    return color(230, 120, 170);
  } else if (colourName.equals("Beige")) {
    return color(210, 190, 150);
  } else if (colourName.equals("Grey")) {
    return color(160);
  }

  return color(150);
}
