class PredictionResult {
  final String label;
  final double confidence;
  final List<double> probabilities;
  final int inferenceMs;

  const PredictionResult({
    required this.label,
    required this.confidence,
    required this.probabilities,
    required this.inferenceMs,
  });
}
