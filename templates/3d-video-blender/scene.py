# Headless Blender scene: simple animated 3D shot -> frames
# Run: blender -b -P scene.py -- --out ./frames --fps 24 --frames 120
import argparse
import math
import sys
import bpy

def arg_after_double_dash():
    argv = sys.argv
    return argv[argv.index("--") + 1:] if "--" in argv else []

parser = argparse.ArgumentParser()
parser.add_argument("--out", default="./frames")
parser.add_argument("--fps", type=int, default=24)
parser.add_argument("--frames", type=int, default=120)
args = parser.parse_args(arg_after_double_dash())

# reset scene
bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
scene.render.engine = "BLENDER_EEVEE"
scene.render.resolution_x = 1280
scene.render.resolution_y = 720
scene.render.fps = args.fps
scene.frame_start = 1
scene.frame_end = args.frames
scene.render.filepath = args.out.rstrip("/") + "/frame_"
scene.render.image_settings.file_format = "PNG"

# object
bpy.ops.mesh.primitive_monkey_add(location=(0, 0, 0))
obj = bpy.context.active_object
mat = bpy.data.materials.new(name="Mat")
mat.use_nodes = True
bsdf = mat.node_tree.nodes["Principled BSDF"]
bsdf.inputs["Base Color"].default_value = (0.2, 0.5, 1.0, 1)
bsdf.inputs["Roughness"].default_value = 0.3
obj.data.materials.append(mat)

# light & camera
bpy.ops.object.light_add(type='SUN', location=(4, -4, 6))
bpy.context.object.data.energy = 3
bpy.ops.object.camera_add(location=(4, -4, 2.5), rotation=(math.radians(70), 0, math.radians(45)))
scene.camera = bpy.context.object

# animation
for frame in (1, args.frames):
    scene.frame_set(frame)
    t = frame / args.frames
    obj.rotation_euler = (0.3, 0, t * math.tau)
    obj.keyframe_insert(data_path="rotation_euler")

for fcurve in obj.animation_data.action.fcurves:
    for kp in fcurve.keyframe_points:
        kp.interpolation = 'LINEAR'

bpy.ops.render.render(animation=True)
print("Rendered frames to", scene.render.filepath)
