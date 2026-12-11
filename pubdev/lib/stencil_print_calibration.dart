/// Calculates a corrected print setting. Supply lengths in the same unit.
double correctedSize(double desired, double nominal, double measured) {
  for (final length in [desired, nominal, measured]) {
    if (!length.isFinite || length <= 0) {
      throw ArgumentError('Lengths must be finite and positive.');
    }
  }

  final corrected = desired * (nominal / measured);
  if (!corrected.isFinite || corrected <= 0) {
    throw RangeError('Corrected length is outside the numeric range.');
  }
  return corrected;
}
