import 'dart:ffi';
import 'dart:typed_data';
import 'package:ffi/ffi.dart';

typedef NativeAdd = Int32 Function(
  Pointer<Uint8>,
  Uint32,
  Uint32,
  Uint32,
  Pointer<Uint32>,
);

typedef DartAdd = int Function(
  Pointer<Uint8>,
  int,
  int,
  int,
  Pointer<Uint32>,
);

class WasmRuntime {
  final DynamicLibrary _library =
      DynamicLibrary.open(
        const String.fromEnvironment('WAMR_LIB'),
      );

  int add(Uint8List wasm, int a, int b) {
    final run = _library
        .lookupFunction<NativeAdd, DartAdd>(
          'run_wasm_add',
        );

    final buffer = calloc<Uint8>(wasm.length);
    final result = calloc<Uint32>();

    try {
      buffer.asTypedList(wasm.length).setAll(0, wasm);

      final status = run(
        buffer, wasm.length, a, b, result,
      );

      if (status != 0) {
        throw StateError('Wasm execution failed');
      }

      return result.value;
    } finally {
      calloc.free(buffer);
      calloc.free(result);
    }
  }
}