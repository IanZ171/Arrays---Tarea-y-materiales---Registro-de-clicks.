int maxPuntos = 10;
float[] x = new float[maxPuntos];
float[] y = new float[maxPuntos];
int indice = 0; 
int totalPuntos = 0; 
float diametro = 25; 

void setup() {
  size(800, 600);
  background(255);
}

void draw() {
  background(255);
  
  for (int i = 0; i < totalPuntos; i++) {
    fill(100, 150, 255);
    ellipse(x[i], y[i], diametro, diametro);
  }
}

void mousePressed() {
  x[indice] = mouseX;
  y[indice] = mouseY;
  
  indice = (indice + 1) % maxPuntos; 
  
  if (totalPuntos < maxPuntos) {
    totalPuntos++;
  }
}
