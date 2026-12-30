import {loadFont} from "@remotion/fonts";
import {Audio} from "@remotion/media";
import {ThreeCanvas} from "@remotion/three";
import {TransitionSeries, linearTiming} from "@remotion/transitions";
import {fade} from "@remotion/transitions/fade";
import {glow} from "@remotion/effects/glow";
import {AbsoluteFill, Easing, HtmlInCanvas, Solid, interpolate, staticFile, useCurrentFrame, useVideoConfig} from "remotion";

loadFont({family: "Anton", url: staticFile("fonts/Anton-Regular.ttf")});

const Three: React.FC = () => {
  const frame = useCurrentFrame();
  const {width, height} = useVideoConfig();
  return (
    <AbsoluteFill style={{backgroundColor: "#101418"}}>
      <ThreeCanvas width={width} height={height}>
        <ambientLight intensity={0.6} />
        <directionalLight position={[4, 5, 6]} intensity={2.5} />
        <mesh rotation={[0.5, frame * 0.05, 0]}>
          <torusKnotGeometry args={[1.3, 0.42, 160, 24]} />
          <meshStandardMaterial color="#ff501b" roughness={0.35} />
        </mesh>
      </ThreeCanvas>
    </AbsoluteFill>
  );
};

const Type: React.FC = () => {
  const frame = useCurrentFrame();
  const y = interpolate(frame, [0, 18], [160, 0], {extrapolateRight: "clamp", easing: Easing.bezier(0.16, 1, 0.3, 1)});
  return (
    <AbsoluteFill style={{backgroundColor: "#f3efe6", alignItems: "center", justifyContent: "center"}}>
      <div style={{overflow: "hidden", fontFamily: "Anton", fontSize: 150, color: "#101418"}}>
        <div style={{translate: `0px ${y}px`}}>READY TO ROLL</div>
      </div>
    </AbsoluteFill>
  );
};

export const SetupTest: React.FC = () => (
  <AbsoluteFill>
    <TransitionSeries>
      <TransitionSeries.Sequence durationInFrames={40}><Three /></TransitionSeries.Sequence>
      <TransitionSeries.Transition presentation={fade()} timing={linearTiming({durationInFrames: 10})} />
      <TransitionSeries.Sequence durationInFrames={45}><Type /></TransitionSeries.Sequence>
    </TransitionSeries>
    <Audio src={staticFile("score.wav")} />
  </AbsoluteFill>
);

export const EffectTest: React.FC = () => (
  <Solid width={1280} height={720} color="#ff501b" effects={[glow({})]} />
);
export const HtmlCanvasTest: React.FC = () => (
  <HtmlInCanvas width={1280} height={720}><div style={{fontSize: 100, color: "red"}}>canvas</div></HtmlInCanvas>
);
