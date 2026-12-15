# picon_edge

## WAMR のネイティブビルド

Linux x86_64 と Android ARM64（`arm64-v8a`）向けに `libiwasm.so` を生成する。
WAMR は Git submodule で `WAMR-2.4.6`（`0fa421193212b3fb45c7f59ec53662cc2851fcc7`）に固定している。
実行方式は Fast Interpreter とし、AOT・JIT・WASI は無効にしている。

Linux x86_64 のビルドホストに、CMake 3.16 以上、Ninja、C コンパイラ、GNU binutils を用意する。
Android 向けには Android SDK Command-line Tools の `sdkmanager` も用意し、`ANDROID_HOME` に SDK のパスを設定する。
以下のコマンドはリポジトリルートから実行する。

```bash
git submodule update --init -- picon_edge/native/wamr

cmake -S picon_edge/native/runtime -B build/wamr/linux-x86_64 \
  -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build/wamr/linux-x86_64 --target iwasm

sdkmanager --sdk_root="$ANDROID_HOME" "ndk;30.0.16248370"
cmake -S picon_edge/native/runtime -B build/wamr/android-arm64 \
  -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_TOOLCHAIN_FILE="$ANDROID_HOME/ndk/30.0.16248370/build/cmake/android.toolchain.cmake" \
  -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-24
cmake --build build/wamr/android-arm64 --target iwasm
```

構成ログで、Interpreter と Fast Interpreter が有効で、AOT・Fast JIT・LLVM ORC JIT・Libc WASI が無効であることを確認する。
次に ELF ヘッダー、動的リンク依存、公開シンボルを確認する。

```bash
for target in linux-x86_64 android-arm64; do
  library="build/wamr/$target/libiwasm.so"
  readelf -h "$library"
  readelf -d "$library"
  readelf --dyn-syms --wide "$library"
done
readelf -lW build/wamr/android-arm64/libiwasm.so
```

どちらも `ELF64` の `DYN` で、機械種別は Linux が `X86-64`、Android が `AArch64` になる。
`wasm_runtime_init`、`wasm_runtime_load`、`wasm_runtime_instantiate`、
`wasm_runtime_call_wasm`、`wasm_runtime_deinstantiate`、`wasm_runtime_unload`、
`wasm_runtime_destroy` が定義済みの公開関数として動的シンボル表に現れる。
Android の各 `LOAD` セグメントのアラインメントは `0x4000`（16 KiB）以上になる。
