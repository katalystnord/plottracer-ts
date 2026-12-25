#!/usr/bin/env bash
# Builds rust/wasm/pkg/: the plottracer-wasm module for the bridge files in rust/wasm/bridge/.
#
# Needs Rust 1.96 with wasm32-unknown-unknown, and the wasm-bindgen of the crate's version (0.2.130; WASM_BINDGEN names it).
# The wasm is also written as base64 in wasmBytes.js, so the bridge can start it at once in Node.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
bindgen=${WASM_BINDGEN:-$HOME/.local/share/plottracer-rust/cargo/bin/wasm-bindgen}
target=${CARGO_TARGET_DIR:-$HOME/.cache/plottracer-rust-target/wasm}
cd "${PLOTTRACER:-$here/../../../plottracer}/rust"
CARGO_TARGET_DIR=$target cargo build -q --release --target wasm32-unknown-unknown -p plottracer-wasm
rm -rf "$here/pkg"
"$bindgen" --target web --out-dir "$here/pkg" "$target/wasm32-unknown-unknown/release/plottracer_wasm.wasm"
node -e '
const fs = require("fs");
const b = fs.readFileSync(process.argv[1]).toString("base64");
fs.writeFileSync(process.argv[2], "export const wasmBase64 = \"" + b + "\";\n");
' "$here/pkg/plottracer_wasm_bg.wasm" "$here/pkg/wasmBytes.js"
echo "built $here/pkg ($(du -h "$here/pkg/plottracer_wasm_bg.wasm" | cut -f1) wasm)"
