
Observation[] observations = new Observation[100];

void setup() {
  size(800, 800);
  background(255);
  noStroke();

  int s = 80;

  Table data = loadTable("data.csv", "header");

  for (int i = 0; i < 100; i++) {
    TableRow row = data.getRow(i);

    String drink = row.getString("Drink");
    String weather = row.getString("Weather");
    String activity = row.getString("Activity");

    observations[i] = new Observation(drink, weather, activity);
  }

  for (int i = 0; i < 100; i++) {
    int x = (i % 10) * s;
    int y = (i / 10) * s;

    observations[i].display(x, y, s);
  }
}


class Observation {
  String drink;
  String weather;
  String activity;

  Observation(String d, String w, String a) {
    drink = d;
    weather = w;
    activity = a;
  }

  void display(float x, float y, float s) {
    drawTile(x, y, s, getShape(drink),
             getWeatherColor(weather),
             getActivityColor(activity));
  }
}

void drawTile(float x, float y, float s, int type, color weather, color activity) {

  noStroke();

  fill(weather);
  rect(x, y, s, s);

  fill(activity);

  if (type == 1) {
    arc(x, y + s, s * 2, s * 2, radians(-90), radians(0), PIE);
  }
  else if (type == 2) {
    arc(x, y, s * 2, s * 2, radians(0), radians(90), PIE);
  }
  else if (type == 3) {
    arc(x + s, y, s * 2, s * 2, radians(90), radians(180), PIE);
  }
  else if (type == 4) {
    arc(x + s, y + s, s * 2, s * 2, radians(180), radians(270), PIE);
  }
  else if (type == 5) {
    circle(x + s / 2, y + s / 2, s);
  }
  else if (type == 6) {
    triangle(x, y, x + s, y + s, x, y + s);
  }
}

int getShape(String drink) {
  if (drink.equals("W")) {
    return 1;
  }
  else if (drink.equals("E")) {
    return 2;
  }
  else if (drink.equals("S")) {
    return 3;
  }
  else if (drink.equals("C")) {
    return 4;
  }
  else if (drink.equals("T")) {
    return 5;
  }
  else {
    return 6;
  }
}


color getWeatherColor(String weather) {
  if (weather.equals("W")) {
    return #081C36;
  }
  else if (weather.equals("E")) {
    return #123D70;
  }
  else if (weather.equals("S")) {
    return #00509D;
  }
  else if (weather.equals("C")) {
    return #176B87;
  }
  else if (weather.equals("T")) {
    return #373B83;
  }
  else {
    return #49617D;
  }
}


color getActivityColor(String activity) {
  if (activity.equals("W")) {
    return #5DADE2;
  }
  else if (activity.equals("E")) {
    return #82D4F4;
  }
  else if (activity.equals("S")) {
    return #329BEB;
  }
  else if (activity.equals("C")) {
    return #A8BFF0;
  }
  else if (activity.equals("T")) {
    return #D0E5FA;
  }
  else {
    return #EDF6FF;
  }
}
