import { Engine, Scene, ArcRotateCamera, Vector3, HemisphericLight, MeshBuilder, StandardMaterial, Color3, Color4 } from '@babylonjs/core';

const W = 1280;
const H = 720;
const FPS = 30;
const DURATION = 5;

const canvas = document.getElementById('renderCanvas');
canvas.width = W;
canvas.height = H;
const engine = new Engine(canvas, true, {preserveDrawingBuffer: true, stencil: true});
const scene = new Scene(engine);
scene.clearColor = new Color4(0.04, 0.06, 0.12, 1);

const camera = new ArcRotateCamera('cam', Math.PI / 4, Math.PI / 3, 5, Vector3.Zero(), scene);
camera.attachControl(canvas, false);
new HemisphericLight('light', new Vector3(0, 1, 0), scene);

const box = MeshBuilder.CreateBox('box', {size: 1}, scene);
const mat = new StandardMaterial('mat', scene);
mat.diffuseColor = new Color3(0.31, 0.55, 1);
box.material = mat;
const ground = MeshBuilder.CreateGround('ground', {width: 6, height: 6}, scene);
ground.position.y = -0.5;

export function renderAtTime(t) {
  box.rotation.y = t * 1.2;
  box.rotation.x = t * 0.6;
  box.position.y = Math.sin(t * 2) * 0.2;
  scene.render();
}

window.__RENDER__ = { fps: FPS, duration: DURATION, width: W, height: H, renderAtTime };
engine.runRenderLoop(() => renderAtTime(performance.now() / 1000));
