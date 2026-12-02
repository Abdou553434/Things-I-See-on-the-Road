
Table data;
RoadObservation[] observations;

String[] categories = {
  "Transport", "Nature", "Building", "People", "Sign/Advertisement"
};

int[] categoryCounts = new int[5];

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

  calculateStatistics();

  println("Number of observations: " + observations.length);
}

void draw() {
  background(245, 247, 250);

  // Header
  fill(30, 40, 55);
  textAlign(LEFT);
  textSize(30);
  text("Things I See on the Road", 35, 45);

  fill(100);
  textSize(15);
  text("A visual record of everyday road observations", 35, 72);

  fill(40);
  textSize(15);
  text("Total observations: " + observations.length, 35, 105);

  // Statistics
  drawStatistics();

  // Observation grid
  float startX = 35;
  float startY = 220;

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


// ---------------- STATISTICS ----------------

void calculateStatistics() {

  for (int i = 0; i < categoryCounts.length; i++) {
    categoryCounts[i] = 0;
  }

  for (int i = 0; i < observations.length; i++) {

    int index = getCategoryIndex(observations[i].category);

    if (index != -1) {
      categoryCounts[index]++;
    }
  }
}


int getCategoryIndex(String category) {

  for (int i = 0; i < categories.length; i++) {

    if (categories[i].equals(category)) {
      return i;
    }
  }

  return -1;
}


int getCategoryColour(String category) {

  if (category.equals("Transport")) {
    return color(220, 60, 60);
  }

  if (category.equals("Nature")) {
    return color(70, 170, 90);
  }

  if (category.equals("Building")) {
    return color(160);
  }

  if (category.equals("People")) {
    return color(70, 120, 220);
  }

  return color(235, 190, 50);
}


void drawStatistics() {

  float x = 35;
  float y = 125;

  float boxWidth = 220;
  float boxHeight = 65;
  float gap = 15;

  for (int i = 0; i < categories.length; i++) {

    float bx = x + i * (boxWidth + gap);

    fill(255);
    stroke(220);
    strokeWeight(1);
    rect(bx, y, boxWidth, boxHeight, 10);

    fill(getCategoryColour(categories[i]));
    noStroke();
    rect(bx + 12, y + 12, 8, 40, 4);

    fill(40);
    textAlign(LEFT);
    textSize(13);
    text(categories[i], bx + 28, y + 25);

    textSize(23);
    text(categoryCounts[i], bx + 28, y + 52);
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

    // Card
    fill(255);
    stroke(220);
    strokeWeight(1);
    rect(x, y, w, h, 8);

    // Observation number
    fill(100);
    noStroke();
    textAlign(LEFT);
    textSize(9);
    text("#" + number, x + 5, y + 11);

    // Shape
    drawObject(x + w / 2, y + 28, category, colour);

    // Object name
    fill(30);
    textAlign(CENTER);
    textSize(10);
    text(object, x + 4, y + 48, w - 8, 12);

    // Date and time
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
  strokeWeight(1);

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

    quad(x, y - 13, x + 13, y,
         x, y + 13, x - 13, y);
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
    return color(245, 245, 245);
  } else if (colourName.equals("Black")) {
    return color(40, 40, 40);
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
