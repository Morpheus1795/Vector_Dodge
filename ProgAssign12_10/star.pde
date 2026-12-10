class Star {
  float x;
  float y;
  float speed;
  float size;

  Star() {
    x = random(width);
    y = random(height);
    speed = random(0.5, 2);
    size = random(1, 3);
  }

  void update() {
    // Stars slowly float down
    y += speed;
    
    // If star goes off bottom, wrap it back to top
    if (y > height) {
      y = 0;
      x = random(width);
    }
  }

  void display() {
    // Flickering effect using sin()
    float brightness = map(sin(frameCount * 0.05 + x), -1, 1, 100, 255);
    fill(brightness, brightness, 255, 150);
    ellipse(x, y, size, size);
  }
}
