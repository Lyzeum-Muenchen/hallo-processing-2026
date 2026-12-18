int x = 250;
int y = 350;

int gx = 3;
int gy = -5;

int SPALTEN = 10;
int ZEILEN = 5;

int kuerbisgroesse = 40;

int schlaegerbreite = 80;
int schlaegerhoehe = 10;

boolean[][] zerstoert = new boolean[SPALTEN][ZEILEN];

int punkte = 0;


void setup() {
  size(500, 700);
}

void draw() {
  background(0, 0, 50);
  int altesX = x;
  int altesY = y;
  x = x + gx;
  y = y + gy;
  if (y - 20 <= 0) {
    gy = -gy;
  }
  if (x - 20 <= 0) {
    gx = -gx;
  }
  if (
    y + kuerbisgroesse / 2 >= height - 50 &&
    x - kuerbisgroesse / 2 <= mouseX + schlaegerbreite / 2 &&
    x + kuerbisgroesse / 2 >= mouseX - schlaegerbreite / 2
  ) {
    gy = -gy;
    gx = (x - mouseX) / 10;
  }
  if (x + 20 >= width) {
    gx = -gx;
  }

  fill(255, 100, 0);
  noStroke();
  ellipse(x-10, y, 20, 38);
  ellipse(x, y, 20, 40);
  ellipse(x+10, y, 20, 38);

  fill(255);
  rect(mouseX - schlaegerbreite / 2, height - 50, schlaegerbreite, schlaegerhoehe);

  float blockbreite = (width - 40)/(SPALTEN + 0.2 * (SPALTEN - 1) );
  float blockhoehe  = (height - 40)/(ZEILEN + 0.2 * (ZEILEN - 1) ) * 0.33;

  boolean abprallenX = false;
  boolean abprallenY = false;

  for (int j = 0; j < ZEILEN; j = j+1) {
    colorMode(HSB);
    fill(255/ZEILEN * j,255,255);
    colorMode(RGB);
    for (int i = 0; i < SPALTEN; i = i+1) {
      if (
        !zerstoert[i][j] &&
        x - kuerbisgroesse / 2 <= 20 + i * 1.2 * blockbreite + blockbreite &&
        y - kuerbisgroesse / 2 <= 20 + j * 1.2 * blockhoehe + blockhoehe &&
        x + kuerbisgroesse / 2 >= 20 + i * 1.2 * blockbreite && 
        y + kuerbisgroesse / 2 >= 20 + j * 1.2 * blockhoehe
      ) {
        zerstoert[i][j] = true;
        punkte = punkte + 1;
        println("kollidiert");
        if (
          altesX - kuerbisgroesse / 2 <= 20 + i * 1.2 * blockbreite + blockbreite &&
          altesX + kuerbisgroesse / 2 >= 20 + i * 1.2 * blockbreite
        ) {
          abprallenY = true;
        } else if (
          altesY - kuerbisgroesse / 2 <= 20 + j * 1.2 * blockhoehe + blockhoehe &&
          altesY + kuerbisgroesse / 2 >= 20 + j * 1.2 * blockhoehe
        ) {
          abprallenX = true;
        } else {
          abprallenX = true;
          abprallenY = true;
        }
      }
      if (! zerstoert[i][j]) {
        rect (20 + i * 1.2 * blockbreite, 20 + j * 1.2 * blockhoehe, blockbreite, blockhoehe);
      }
    }
  }

  if (abprallenX) {
    gx = -gx;
  }
  if (abprallenY) {
    gy = -gy;
  }

  fill(255);
  text("Punkte: " + punkte, 20, height - 20);

  if (y - kuerbisgroesse / 2 > height) {
    textSize(50);
    textAlign(CENTER);
    text("GAME OVER", width / 2, height / 2);
    noLoop();
  }
  if (punkte == SPALTEN * ZEILEN) {
    textSize(50);
    textAlign(CENTER);
    text("GEWONNEN!", width / 2, height / 2);
    noLoop();
  }
}
