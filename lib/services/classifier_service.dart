import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

import '../models/prediction_result.dart';

class ClassifierService {
  static final ClassifierService instance = ClassifierService._();
  ClassifierService._();

  static const int inputSize = 256;

  // WAJIB sama dengan urutan CLASS_NAMES ketika training.
  static const List<String> labels = [
    'Flea',
    'Health',
    'Ringworm',
    'Scabies',
  ];

  Interpreter? _interpreter;

  Future<void> load() async {
    if (_interpreter != null) return;

    _interpreter = await Interpreter.fromAsset(
      'assets/models/mobilevit_xxs.tflite',
      options: InterpreterOptions()..threads = 4,
    );

    final input = _interpreter!.getInputTensor(0);
    final output = _interpreter!.getOutputTensor(0);

    debugPrint('TFLite input : ${input.shape} ${input.type}');
    debugPrint('TFLite output: ${output.shape} ${output.type}');

    if (input.shape.length != 4 ||
        input.shape[1] != inputSize ||
        input.shape[2] != inputSize ||
        input.shape[3] != 3) {
      throw StateError(
        'Shape input model tidak sesuai. Expected [1,256,256,3], '
        'got ${input.shape}.',
      );
    }

    if (output.shape.last != labels.length) {
      throw StateError(
        'Output model tidak sesuai. Expected 4 kelas, got ${output.shape}.',
      );
    }
  }

  Future<PredictionResult> classify(Uint8List bytes) async {
    await load();

    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      throw const FormatException('Gambar tidak dapat dibaca.');
    }

    final oriented = img.bakeOrientation(decoded);

    final resized = img.copyResize(
      oriented,
      width: inputSize,
      height: inputSize,
      interpolation: img.Interpolation.linear,
    );

    // Preprocessing sesuai notebook MobileViT-XXS:
    // RGB, float32, pixel / 255.0 -> [0,1].
    final input = List.generate(
      1,
      (_) => List.generate(
        inputSize,
        (y) => List.generate(
          inputSize,
          (x) {
            final p = resized.getPixel(x, y);
            return <double>[
              p.r.toDouble() / 255.0,
              p.g.toDouble() / 255.0,
              p.b.toDouble() / 255.0,
            ];
          },
        ),
      ),
    );

    final output = [
      List<double>.filled(labels.length, 0.0),
    ];

    final sw = Stopwatch()..start();
    _interpreter!.run(input, output);
    sw.stop();

    final probabilities = List<double>.from(output.first);

    var bestIndex = 0;
    for (var i = 1; i < probabilities.length; i++) {
      if (probabilities[i] > probabilities[bestIndex]) {
        bestIndex = i;
      }
    }

    return PredictionResult(
      label: labels[bestIndex],
      confidence: probabilities[bestIndex],
      probabilities: probabilities,
      inferenceMs: sw.elapsedMilliseconds,
    );
  }

  void close() {
    _interpreter?.close();
    _interpreter = null;
  }
}
