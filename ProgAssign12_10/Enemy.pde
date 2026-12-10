class Enemy {
  PVector pos;
  PVector vel;
  PVector acc;
  float radius;
  float maxRadius; 
  boolean isCharging; 
  float rotation = 0; 
  
  // Timer used for the sine wave pulsing effect
  float pulseTimer = random(TWO_PI); 

  Enemy() {
    // Pick a random edge of the screen to spawn (0=top, 1=bottom, 2=left, 3=right)
    int edge = int(random(4));
    if (edge == 0) pos = new PVector(random(width), -20);
    else if (edge == 1) pos = new PVector(random(width), height + 20);
    else if (edge == 2) pos = new PVector(-20, random(height));
    else pos = new PVector(width + 20, random(height));

    vel = new PVector(0, 0);
    radius = random(15, 25); 
    maxRadius = random(30, 50); 
    isCharging = false; // Enemy starts by growing, not moving

    // Calculate the acceleration vector pointing towards the center
    PVector center = new PVector(width/2, height/2);
    PVector direction = PVector.sub(center, pos); // Vector from enemy to center
    direction.normalize(); // Make it length 1
    acc = direction.mult(0.15); // Scale it to act as acceleration
  }

  void update() {
    rotation += 0.1; // Spin continuously
    pulseTimer += 0.1; // Advance the pulse timer

    // Phase 1: Grow at the edge of the screen
    if (!isCharging) {
      radius += 0.5; 
      // Once it hits max size, start charging
      if (radius >= maxRadius) {
        radius = maxRadius;
        isCharging = true; 
      }
    } 
    // Phase 2: Rush towards the center
    else {
      vel.add(acc); // Add acceleration to velocity
      pos.add(vel); // Add velocity to position
    }
  }

  void display() {
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(rotation);
    
    // Use sin() to create a pulse wave between -1 and 1
    // Then use map() to convert that into a size scale between 0.8 and 1.2
    float pulseSize = map(sin(pulseTimer), -1, 1, 0.8, 1.2);
    
    // 1. Draw the glowing halo behind the enemy
    noStroke();
    fill(200, 0, 0, 60); // Red with low opacity
    drawHexagon(radius * pulseSize * 1.4); // Draw it slightly larger
    
    // 2. Draw the main solid enemy body
    fill(200, 0, 0); 
    drawHexagon(radius * pulseSize); // Apply the pulse size
    
    popMatrix();
  }
  
  // Helper function to draw a hexagon instead of a basic circle
  void drawHexagon(float r) {
    beginShape();
    for (int i = 0; i < 6; i++) {
      // Calculate the coordinates of each of the 6 points
      float angle = TWO_PI / 6 * i;
      float x = cos(angle) * r;
      float y = sin(angle) * r;
      vertex(x, y);
    }
    endShape(CLOSE);
  }
}
