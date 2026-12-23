import {ThreeCanvas} from '@remotion/three';
import {useCurrentFrame, useVideoConfig} from 'remotion';

export const Scene3D: React.FC = () => {
  const frame = useCurrentFrame();
  const {fps, width, height} = useVideoConfig();
  const t = frame / fps;
  return (
    <ThreeCanvas width={width} height={height} style={{backgroundColor: '#0b1020'}} camera={{position: [3, 2, 4], fov: 45}}>
      <ambientLight intensity={0.6} />
      <directionalLight position={[3, 5, 2]} intensity={1.2} />
      <mesh rotation={[t * 0.6, t * 1.2, 0]} position={[0, Math.sin(t * 2) * 0.2, 0]}>
        <boxGeometry args={[1, 1, 1]} />
        <meshStandardMaterial color="#4f8cff" />
      </mesh>
    </ThreeCanvas>
  );
};
