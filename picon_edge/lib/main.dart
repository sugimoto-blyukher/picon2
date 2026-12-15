import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'wamr.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final data = await rootBundle.load('assets/add.wasm');

  final runtime = WasmRuntime();

  final result = runtime.add(
    data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    ),
    10,
    20,
  );

  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('WAMR PoC')),
        body: Center(
          child: Text('10 + 20 = $result'),
        ),
      ),
    ),
  );
}
