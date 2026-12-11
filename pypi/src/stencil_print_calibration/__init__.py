"""Scale physical stencil dimensions using a measured test print."""

from math import isfinite


def corrected_size(desired: float, nominal: float, measured: float) -> float:
    """Return the print setting for the desired size, in the same units."""
    if any(not isfinite(length) or length <= 0 for length in (desired, nominal, measured)):
        raise ValueError("lengths must be finite and positive")

    corrected = desired * (nominal / measured)
    if not isfinite(corrected) or corrected <= 0:
        raise ValueError("corrected length is outside the numeric range")
    return corrected
