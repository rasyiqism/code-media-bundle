import * as pc from 'playcanvas';

const W = 1280;
const H = 720;
const FPS = 30;
const DURATION = 5;

const canvas = document.getElementById('application-canvas');
canvas.width = W;
canvas.height = H;
const app = new pc.Application(canvas, {
  graphicsDeviceOptions: { antialias: true, preserveDrawingBuffer: true, alpha: false }
});
app.setCanvasFillMode(pc.FILLMODE_NONE);
app.setCanvasResolution(pc.RESOLUTION_FIXED, W, H);
app.scene.ambientLight = new pc.Color(0.4, 0.4, 0.4);
app.start();

const camera = new pc.Entity('camera');
camera.addComponent('camera', { clearColor: new pc.Color(0.04, 0.06, 0.12) });
camera.setPosition(3, 2, 4);
camera.lookAt(0, 0, 0);
app.root.addChild(camera);

const light = new pc.Entity('light');
light.addComponent('light');
light.setEulerAngles(45, 30, 0);
app.root.addChild(light);

const material = new pc.StandardMaterial();
material.diffuse = new pc.Color(0.31, 0.55, 1);
material.update();
const box = new pc.Entity('box');
box.addComponent('render', { type: 'box', material });
app.root.addChild(box);

export function renderAtTime(t) {
  box.setEulerAngles(t * 34, t * 70, 0);
  box.setLocalPosition(0, Math.sin(t * 2) * 0.2, 0);
  app.renderNextFrame = true;
  app.tick(); // render one frame
}

window.__RENDER__ = { fps: FPS, duration: DURATION, width: W, height: H, renderAtTime };
// preview loop
let start = performance.now();
function loop() { renderAtTime((performance.now() - start) / 1000); requestAnimationFrame(loop); }
loop();
