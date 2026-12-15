import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'wamr.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const hasWamr = String.fromEnvironment('WAMR_LIB') != '';
  var message = 'P!CON Edge';
  if (hasWamr) {
    final data = await rootBundle.load('assets/add.wasm');
    final runtime = WasmRuntime();
    final result = runtime.add(
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      10,
      20,
    );
    message = '10 + 20 = $result';
  }

  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text(hasWamr ? 'WAMR PoC' : 'P!CON')),
        body: Center(child: Text(message)),
      ),
    ),
  );
}
