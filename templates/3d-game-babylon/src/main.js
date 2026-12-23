import { Engine, Scene, Vector3, HemisphericLight, MeshBuilder, StandardMaterial, Color3, UniversalCamera } from '@babylonjs/core';
import '@babylonjs/loaders/glTF';

const canvas = document.getElementById('renderCanvas');
const engine = new Engine(canvas, true);
const scene = new Scene(engine);
scene.clearColor = new BABYLON.Color4(0.53, 0.71, 1, 1);

const camera = new UniversalCamera('cam', new Vector3(0, 1.7, -6), scene);
camera.attachControl(canvas, true);
camera.speed = 0.25;
camera.keysUp = [87]; camera.keysDown = [83]; camera.keysLeft = [65]; camera.keysRight = [68];
canvas.addEventListener('click', () => canvas.requestPointerLock());

new HemisphericLight('light', new Vector3(0, 1, 0), scene);
const ground = MeshBuilder.CreateGround('ground', {width: 100, height: 100}, scene);
const gmat = new StandardMaterial('gmat', scene); gmat.diffuseColor = new Color3(0.3, 0.48, 0.25); ground.material = gmat;
const box = MeshBuilder.CreateBox('box', {size: 1}, scene); box.position = new Vector3(0, 0.5, 2);
const mat = new StandardMaterial('mat', scene); mat.diffuseColor = new Color3(1, 0.53, 0.27); box.material = mat;

// Optional GLTF load:
// SceneLoader.ImportMeshAsync('', '/assets/', 'model.glb', scene);

engine.runRenderLoop(() => { box.rotation.y += 0.01; scene.render(); });
addEventListener('resize', () => engine.resize());
