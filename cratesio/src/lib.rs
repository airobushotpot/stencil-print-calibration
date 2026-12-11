//! Physical print size correction from a measured calibration ruler.

/// Return the corrected print setting. Supply lengths in the same unit.
pub fn corrected_size(desired: f64, nominal: f64, measured: f64) -> Result<f64, &'static str> {
    for length in [desired, nominal, measured] {
        if !length.is_finite() || length <= 0.0 {
            return Err("lengths must be finite and positive");
        }
    }

    let corrected = desired * (nominal / measured);
    if !corrected.is_finite() || corrected <= 0.0 {
        return Err("corrected length is outside the numeric range");
    }
    Ok(corrected)
}
