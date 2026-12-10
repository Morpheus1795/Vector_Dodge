//If the game is over?
boolean isGameOver = false; 
Player player;
ArrayList<Enemy> enemies = new ArrayList<Enemy>();

// Background stars
ArrayList<Star> stars = new ArrayList<Star>();

void setup() {
  size(400, 400);
  player = new Player();
  
  // Create background stars
  for (int i = 0; i < 50; i++) {
    stars.add(new Star());
  }
}

void draw() {
  // If game over, show red screen and stop updating
  if (isGameOver) {
    background(255, 0, 0); 
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(24);
    // Only 1 text() here
    text("GAME OVER\nPress R to Restart", width/2, height/2); 
    return; 
  }

  background(20); // Very dark grey background
  
  // 1. Draw moving background (Grid & Stars)
  drawBackground();

  player.update();
  player.display();

  // Spawn a new enemy every 45 frames
  if (frameCount % 45 == 0) {
    enemies.add(new Enemy());
  }

  // Loop backwards so we can safely delete items from the list
  for (int i = enemies.size() - 1; i >= 0; i--) {
    Enemy e = enemies.get(i);
    e.update(); 
    e.display();

    // Check collision with player
    if (dist(player.pos.x, player.pos.y, e.pos.x, e.pos.y) < (player.size/2 + e.radius)) {
      isGameOver = true;
    }

    // Delete enemy if it flies way off screen
    if (e.pos.x < -150 || e.pos.x > width + 150 || e.pos.y < -150 || e.pos.y > height + 150) {
      enemies.remove(i);
    }
  }
}

// Complex background drawing
void drawBackground() {
  // 1. Draw scrolling grid lines
  stroke(50, 80, 100); // Dark blue grey
  strokeWeight(1);
  
  // Horizontal lines moving down
  for (int y = 0; y < height; y += 40) {
    // Using frameCount to create a moving effect
    float offsetY = (y + frameCount * 0.5) % height;
    line(0, offsetY, width, offsetY);
  }
  
  // Vertical lines
  for (int x = 0; x < width; x += 40) {
    line(x, 0, x, height);
  }
  
  // 2. Draw and update stars
  noStroke();
  for (Star s : stars) {
    s.update();
    s.display();
  }
}


// Press R to restart
void keyPressed() {
  if (key == 'r' || key == 'R') {
    if (isGameOver) {
      isGameOver = false;
      enemies.clear(); 
      player = new Player(); 
    }
  }
}
