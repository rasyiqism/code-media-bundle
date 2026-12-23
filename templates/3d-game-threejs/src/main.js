import * as THREE from 'three';
import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';

const scene = new THREE.Scene();
scene.background = new THREE.Color(0x87b5ff);
scene.fog = new THREE.Fog(0x87b5ff, 10, 60);

const camera = new THREE.PerspectiveCamera(75, innerWidth / innerHeight, 0.1, 200);
camera.position.set(0, 1.7, 5);
const renderer = new THREE.WebGLRenderer({ antialias: true });
renderer.setSize(innerWidth, innerHeight);
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
document.body.appendChild(renderer.domElement);

scene.add(new THREE.HemisphereLight(0xffffff, 0x445533, 1.0));
const sun = new THREE.DirectionalLight(0xffffff, 1.0);
sun.position.set(5, 10, 2);
scene.add(sun);

const floor = new THREE.Mesh(new THREE.PlaneGeometry(100, 100), new THREE.MeshStandardMaterial({ color: 0x4b7a3f }));
floor.rotation.x = -Math.PI / 2;
scene.add(floor);
scene.add(new THREE.GridHelper(100, 100, 0x000000, 0x000000));

const box = new THREE.Mesh(new THREE.BoxGeometry(1, 1, 1), new THREE.MeshStandardMaterial({ color: 0xff8844 }));
box.position.set(0, 0.5, 0);
scene.add(box);

// Optional: load a GLB model (e.g. exported from GeoMeshy/Blender)
// new GLTFLoader().load('/assets/model.glb', (g) => { g.scene.position.set(2,0,0); scene.add(g.scene); });

const keys = new Set();
addEventListener('keydown', (e) => keys.add(e.code));
addEventListener('keyup', (e) => keys.delete(e.code));
addEventListener('click', () => renderer.domElement.requestPointerLock());
let yaw = 0, pitch = 0;
addEventListener('mousemove', (e) => {
  if (document.pointerLockElement !== renderer.domElement) return;
  yaw -= e.movementX * 0.002;
  pitch -= e.movementY * 0.002;
  pitch = Math.max(-1.4, Math.min(1.4, pitch));
});

const velocity = new THREE.Vector3();
let canJump = false;
const clock = new THREE.Clock();

function update(dt) {
  const speed = 5;
  const forward = new THREE.Vector3(Math.sin(yaw), 0, Math.cos(yaw)).negate();
  const right = new THREE.Vector3().crossVectors(forward, new THREE.Vector3(0, 1, 0)).negate();
  const move = new THREE.Vector3();
  if (keys.has('KeyW')) move.add(forward);
  if (keys.has('KeyS')) move.sub(forward);
  if (keys.has('KeyA')) move.sub(right);
  if (keys.has('KeyD')) move.add(right);
  if (move.lengthSq() > 0) move.normalize().multiplyScalar(speed);
  velocity.x = move.x;
  velocity.z = move.z;
  velocity.y -= 9.8 * dt;
  if (keys.has('Space') && canJump) { velocity.y = 4.5; canJump = false; }
  camera.position.addScaledVector(velocity, dt);
  if (camera.position.y < 1.7) { camera.position.y = 1.7; velocity.y = 0; canJump = true; }
  camera.rotation.order = 'YXZ';
  camera.rotation.y = yaw;
  camera.rotation.x = pitch;
  box.rotation.y += dt;
}

function animate() {
  requestAnimationFrame(animate);
  update(Math.min(clock.getDelta(), 0.05));
  renderer.render(scene, camera);
}
animate();

addEventListener('resize', () => {
  camera.aspect = innerWidth / innerHeight;
  camera.updateProjectionMatrix();
  renderer.setSize(innerWidth, innerHeight);
});
