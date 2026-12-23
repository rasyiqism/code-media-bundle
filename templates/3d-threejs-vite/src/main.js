import * as THREE from 'three';

const W = 1280;
const H = 720;
const FPS = 30;
const DURATION = 5; // seconds

const renderer = new THREE.WebGLRenderer({antialias: true, preserveDrawingBuffer: true});
renderer.setSize(W, H, false);
renderer.setPixelRatio(1);
document.querySelector('#app').appendChild(renderer.domElement);

const scene = new THREE.Scene();
scene.background = new THREE.Color(0x0b1020);
const camera = new THREE.PerspectiveCamera(45, W / H, 0.1, 100);
camera.position.set(3, 2, 4);
camera.lookAt(0, 0, 0);

scene.add(new THREE.AmbientLight(0xffffff, 0.6));
const dir = new THREE.DirectionalLight(0xffffff, 1.2);
dir.position.set(3, 5, 2);
scene.add(dir);

const mesh = new THREE.Mesh(
  new THREE.BoxGeometry(1, 1, 1),
  new THREE.MeshStandardMaterial({color: 0x4f8cff, metalness: 0.2, roughness: 0.3})
);
scene.add(mesh);
scene.add(new THREE.GridHelper(10, 10, 0x334155, 0x1e293b));

export function renderAtTime(t) {
  mesh.rotation.y = t * 1.2;
  mesh.rotation.x = t * 0.6;
  mesh.position.y = Math.sin(t * 2) * 0.2;
  renderer.render(scene, camera);
}

// expose for headless frame capture
window.__RENDER__ = {
  fps: FPS,
  duration: DURATION,
  width: W,
  height: H,
  renderAtTime
};

function loop() {
  renderAtTime(performance.now() / 1000);
  requestAnimationFrame(loop);
}
loop();
