
Table data;
RoadObservation[] observations;

String selectedCategory = "All";

String[] categories = {
  "Transport", "Nature", "Building", "People", "Sign/Advertisement"
};

int[] categoryCounts = new int[5];

void setup() {
  size(1200, 1050);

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

  drawHeader();
  drawStatistics();
  drawLegend();
  drawObservationGrid();
}


// ---------------- HEADER ----------------

void drawHeader() {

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

  fill(100);
  textSize(12);
  text("Click a category below to explore the observations.", 35, 130);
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


void drawStatistics() {

  float x = 35;
  float y = 155;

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


// ---------------- LEGEND / FILTER ----------------

void drawLegend() {

  float y = 245;

  fill(40);
  textAlign(LEFT);
  textSize(14);
  text("FILTER:", 35, y);

  drawFilterButton("All", 105, y - 23, 75,
                   selectedCategory.equals("All"));

  drawFilterButton("Transport", 190, y - 23, 115,
                   selectedCategory.equals("Transport"));

  drawFilterButton("Nature", 315, y - 23, 90,
                   selectedCategory.equals("Nature"));

  drawFilterButton("Building", 415, y - 23, 105,
                   selectedCategory.equals("Building"));

  drawFilterButton("People", 530, y - 23, 90,
                   selectedCategory.equals("People"));

  drawFilterButton("Sign/Advertisement", 630, y - 23, 180,
                   selectedCategory.equals("Sign/Advertisement"));
}


void drawFilterButton(String label, float x, float y,
                      float w, boolean active) {

  if (active) {
    fill(40, 60, 85);
  } else {
    fill(255);
  }

  stroke(210);
  rect(x, y, w, 30, 8);

  if (active) {
    fill(255);
  } else {
    fill(50);
  }

  textAlign(CENTER, CENTER);
  textSize(12);
  text(label, x + w / 2, y + 15);
}


// ---------------- OBSERVATION GRID ----------------

void drawObservationGrid() {

  float startX = 35;
  float startY = 295;

  float cellWidth = 108;
  float cellHeight = 65;

  float gapX = 9;
  float gapY = 9;

  int displayed = 0;

  for (int i = 0; i < observations.length; i++) {

    RoadObservation obs = observations[i];

    if (!selectedCategory.equals("All") &&
        !obs.category.equals(selectedCategory)) {
      continue;
    }

    int column = displayed % 10;
    int rowNumber = displayed / 10;

    float x = startX + column * (cellWidth + gapX);
    float y = startY + rowNumber * (cellHeight + gapY);

    obs.display(x, y, cellWidth, cellHeight);

    displayed++;
  }

  fill(90);
  textAlign(LEFT);
  textSize(12);

  if (selectedCategory.equals("All")) {
    text("Showing all observations", 35, 285);
  } else {
    text("Showing: " + selectedCategory, 35, 285);
  }
}


// ---------------- INTERACTION ----------------

void mousePressed() {

  float y = 245 - 23;

  if (mouseY >= y && mouseY <= y + 30) {

    if (mouseX >= 105 && mouseX <= 180) {
      selectedCategory = "All";
    }

    else if (mouseX >= 190 && mouseX <= 305) {
      toggleCategory("Transport");
    }

    else if (mouseX >= 315 && mouseX <= 405) {
      toggleCategory("Nature");
    }

    else if (mouseX >= 415 && mouseX <= 520) {
      toggleCategory("Building");
    }

    else if (mouseX >= 530 && mouseX <= 620) {
      toggleCategory("People");
    }

    else if (mouseX >= 630 && mouseX <= 810) {
      toggleCategory("Sign/Advertisement");
    }
  }
}


void toggleCategory(String category) {

  if (selectedCategory.equals(category)) {
    selectedCategory = "All";
  } else {
    selectedCategory = category;
  }
}


// ---------------- CATEGORY METHODS ----------------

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


// ==================================================
// ROAD OBSERVATION CLASS
// ==================================================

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
