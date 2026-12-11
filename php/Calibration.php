<?php
declare(strict_types=1);

namespace StencilPrint;

final class Calibration
{
    public static function correctedSize(float $desired, float $nominal, float $measured): float
    {
        foreach ([$desired, $nominal, $measured] as $length) {
            if (!is_finite($length) || $length <= 0) {
                throw new \InvalidArgumentException('Lengths must be finite and positive.');
            }
        }

        $corrected = $desired * ($nominal / $measured);
        if (!is_finite($corrected) || $corrected <= 0) {
            throw new \RangeException('Corrected length is outside the numeric range.');
        }

        return $corrected;
    }
}
