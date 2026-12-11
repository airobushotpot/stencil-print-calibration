// Package stencilprint corrects physical artwork sizes from a printed ruler.
package stencilprint

import (
	"errors"
	"math"
)

// CorrectedSize returns the print setting for desired artwork size.
// Supply all lengths in the same unit.
func CorrectedSize(desired, nominal, measured float64) (float64, error) {
	for _, length := range []float64{desired, nominal, measured} {
		if !(length > 0) || math.IsInf(length, 0) {
			return 0, errors.New("lengths must be finite and positive")
		}
	}
	corrected := desired * (nominal / measured)
	if !(corrected > 0) || math.IsInf(corrected, 0) {
		return 0, errors.New("corrected length is outside the numeric range")
	}
	return corrected, nil
}
