# Comparing PlotTracer 3 with this code

PlotTracer 3 (github.com/katalystnord/plottracer) is a port of this program to Rust. What compares the two is here. It
expects that repository beside this one, or at `PLOTTRACER`.

- **This program's unit tests, run on the Rust:**

  ```sh
  rust/wasm/build.sh
  npx vitest run --config rust/wasm/vitest.rust.config.ts
  ```

- **Recorded answers:** `golden/gen` calls the TypeScript and writes `rust/golden/data/<module>.json`, which PlotTracer 3
  replays. To take over a file made again: put the figures' new folder in its paths (`engine/__tests__/fixtures` is
  `rust/fixtures/engine` there), and run `golden/american.py` for the texts that are in American spelling in PlotTracer 3.
