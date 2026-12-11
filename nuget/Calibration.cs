using System;

namespace StencilPrint;

public static class Calibration
{
    public static double CorrectedSize(double desired, double nominal, double measured)
    {
        foreach (double length in new[] { desired, nominal, measured })
        {
            if (!double.IsFinite(length) || length <= 0)
                throw new ArgumentOutOfRangeException(nameof(length), "Lengths must be finite and positive.");
        }

        double corrected = desired * (nominal / measured);
        if (!double.IsFinite(corrected) || corrected <= 0)
            throw new ArithmeticException("Corrected length is outside the numeric range.");
        return corrected;
    }
}
