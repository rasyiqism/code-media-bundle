import {makeScene2D, Txt} from '@motion-canvas/2d';
import {createRef, waitFor} from '@motion-canvas/core';

export default makeScene2D(function* (view) {
  const title = createRef<Txt>();
  view.add(
    <Txt ref={title} fontSize={96} fill={'#e2e8f0'} fontFamily={'Inter, sans-serif'}>
      Motion Canvas
    </Txt>,
  );
  yield* title().scale(1.2, 0.6).to(1, 0.6);
  yield* waitFor(1);
});
