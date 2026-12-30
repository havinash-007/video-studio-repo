import {Composition} from "remotion";
import {EffectTest, HtmlCanvasTest, SetupTest} from "./SetupTest";

export const RemotionRoot: React.FC = () => (
  <>
    <Composition id="SetupTest" component={SetupTest} durationInFrames={75} fps={30} width={1280} height={720} />
    <Composition id="EffectTest" component={EffectTest} durationInFrames={10} fps={30} width={1280} height={720} />
    <Composition id="HtmlCanvasTest" component={HtmlCanvasTest} durationInFrames={10} fps={30} width={1280} height={720} />
  </>
);
