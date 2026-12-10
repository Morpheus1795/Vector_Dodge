class Player {
  PVector pos;
  float size = 20;
  float rotation = 0; 
  
  // Array to store old positions to create the trail effect
  PVector[] trail = new PVector[15]; 

  Player() {
    pos = new PVector(width/2, height/2); 
    
    // Set up the trail array so it doesn't start with null values
    for (int i = 0; i < trail.length; i++) {
      trail[i] = new PVector(width/2, height/2);
    }
  }

  void update() {
    // Player follows the mouse cursor
    pos.x = mouseX;
    pos.y = mouseY;
    rotation += 0.05; // Rotate the player square slightly every frame
    
    // Shift the old trail positions backwards in the array
    // E.g., trail[14] gets the position of trail[13]
    for (int i = trail.length - 1; i > 0; i--) {
      trail[i].x = trail[i - 1].x;
      trail[i].y = trail[i - 1].y;
    }
    // Save the current position at the front of the array
    trail[0].x = pos.x;
    trail[0].y = pos.y;
  }

  void display() {
    noStroke();
    
    // Loop through the trail array to draw the fading effect
    for (int i = 0; i < trail.length; i++) {
      // The further back in the array, the lower the alpha (transparency)
      float alpha = map(i, 0, trail.length - 1, 200, 0); 
      fill(255, alpha); 
      
      // Make older trail pieces slightly smaller
      float currentSize = map(i, 0, trail.length - 1, size, 5);
      
      // Use push/translate/rotate to draw the trail squares
      pushMatrix();
      translate(trail[i].x, trail[i].y);
      rotate(rotation - i * 0.1); // Add a cool offset rotation
      rectMode(CENTER);
      rect(0, 0, currentSize, currentSize);
      popMatrix();
    }

    // Draw the actual player square on top of the trail
    pushMatrix(); 
    translate(pos.x, pos.y); 
    rotate(rotation); 
    fill(255); 
    stroke(100, 200, 255); // Light blue border
    strokeWeight(2);
    rectMode(CENTER);
    rect(0, 0, size, size); 
    popMatrix();
  }
}
