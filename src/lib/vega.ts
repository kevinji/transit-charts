// Use `vega/base` to enable tree shaking.
import { transforms } from "vega/base";
import { axisticks, datajoin, encode, scale, stack } from "vega-encode";
import {
  aggregate,
  collect,
  extent,
  filter,
  formula,
  multiextent,
  proxy,
  relay,
  sieve,
  timeunit,
  values,
} from "vega-transforms";
import { bound, mark, overlap, render, viewlayout } from "vega-view-transforms";

Object.assign(transforms, {
  // vega-encode
  axisticks,
  datajoin,
  encode,
  scale,
  stack,
  // vega-transforms
  aggregate,
  collect,
  extent,
  filter,
  formula,
  multiextent,
  proxy,
  relay,
  sieve,
  timeunit,
  values,
  // vega-view-transforms
  bound,
  mark,
  overlap,
  render,
  viewlayout,
});

export { parse, View } from "vega/base";
