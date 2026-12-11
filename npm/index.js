/** Calculate the corrected print setting. Supply lengths in the same unit. */
export function correctedSize(desired, nominal, measured) {
  for (const length of [desired, nominal, measured]) {
    if (!Number.isFinite(length) || length <= 0) {
      throw new RangeError("Lengths must be finite and positive.");
    }
  }

  const corrected = desired * (nominal / measured);
  if (!Number.isFinite(corrected) || corrected <= 0) {
    throw new RangeError("Corrected length is outside the numeric range.");
  }
  return corrected;
}
