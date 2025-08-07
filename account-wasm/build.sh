#!/bin/sh

set -ex

# # Ensure wasm-opt is installed
# if ! command -v wasm-opt &>/dev/null; then
#     echo "Installing wasm-opt..."
#     npm install -g wasm-opt
# fi

# # Build account bundle
# RUSTFLAGS='-C link-arg=-s -C opt-level=z -C codegen-units=1' \
#     wasm-pack build --target no-modules --out-dir ./pkg-controller --release --features "controller_account,wee_alloc"

# # Optimize controller bundle
# wasm-opt -Oz --enable-bulk-memory -o ./pkg-controller/account_wasm_bg.wasm ./pkg-controller/account_wasm_bg.wasm

# # Build session bundle
# RUSTFLAGS='-C link-arg=-s -C opt-level=z -C codegen-units=1' \
#     wasm-pack build --target no-modules --out-dir ./pkg-session --out-name session_wasm --release --features "session_account,wee_alloc"

# # Optimize session bundle
# wasm-opt -Oz --enable-bulk-memory -o ./pkg-session/session_wasm_bg.wasm ./pkg-session/session_wasm_bg.wasm

# rm -f pkg-controller/.gitignore
# rm -f pkg-session/.gitignore

CARGO_TARGET_DIR=pkg-controller cargo build --target wasm32-unknown-unknown --release --features "controller_account,wee_alloc"
CARGO_TARGET_DIR=pkg-session cargo build --target wasm32-unknown-unknown --release --features "session_account,wee_alloc"

cp ./pkg-controller/wasm32-unknown-unknown/release/account_wasm.wasm controller.wasm
cp ./pkg-session/wasm32-unknown-unknown/release/account_wasm.wasm session.wasm
