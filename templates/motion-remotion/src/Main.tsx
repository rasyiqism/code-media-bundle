import {AbsoluteFill, interpolate, spring, useCurrentFrame, useVideoConfig} from 'remotion';

export const Main: React.FC<{title: string}> = ({title}) => {
  const frame = useCurrentFrame();
  const {fps} = useVideoConfig();
  const y = spring({frame, fps, from: 120, to: 0, config: {damping: 12}});
  const opacity = interpolate(frame, [0, 20], [0, 1], {extrapolateRight: 'clamp'});

  return (
    <AbsoluteFill
      style={{
        backgroundColor: '#0f172a',
        color: '#f8fafc',
        justifyContent: 'center',
        alignItems: 'center',
        fontFamily: 'Inter, system-ui, sans-serif'
      }}
    >
      <div style={{opacity, transform: `translateY(${y}px)`, textAlign: 'center'}}>
        <div style={{fontSize: 96, fontWeight: 800}}>{title}</div>
        <div style={{fontSize: 36, marginTop: 16, color: '#93c5fd'}}>built with code</div>
      </div>
    </AbsoluteFill>
  );
};
