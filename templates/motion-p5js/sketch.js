const W = 1280;
const H = 720;
const FPS = 30;
const DURATION = 5; // seconds

function setup() {
  createCanvas(W, H);
  frameRate(FPS);
}

function draw() {
  background(11, 16, 32);
  const t = frameCount / FPS;
  translate(width / 2, height / 2);
  noFill();
  stroke(79, 140, 255);
  strokeWeight(4);
  const r = 120 + sin(t * 2) * 30;
  circle(0, 0, r * 2);
  fill(226, 232, 240);
  noStroke();
  textAlign(CENTER, CENTER);
  textSize(64);
  text('p5.js motion', 0, 0);

  // stop after duration (useful for frame capture)
  if (t >= DURATION) noLoop();
}
