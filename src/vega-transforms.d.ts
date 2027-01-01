declare module "vega-encode" {
  import type { Transform } from "vega";
  export const axisticks: typeof Transform;
  export const datajoin: typeof Transform;
  export const encode: typeof Transform;
  export const scale: typeof Transform;
  export const stack: typeof Transform;
}

declare module "vega-transforms" {
  import type { Transform } from "vega";
  export const aggregate: typeof Transform;
  export const collect: typeof Transform;
  export const extent: typeof Transform;
  export const filter: typeof Transform;
  export const formula: typeof Transform;
  export const multiextent: typeof Transform;
  export const proxy: typeof Transform;
  export const relay: typeof Transform;
  export const sieve: typeof Transform;
  export const timeunit: typeof Transform;
  export const values: typeof Transform;
}

declare module "vega-view-transforms" {
  import type { Transform } from "vega";
  export const bound: typeof Transform;
  export const mark: typeof Transform;
  export const overlap: typeof Transform;
  export const render: typeof Transform;
  export const viewlayout: typeof Transform;
}
