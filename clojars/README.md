# Stencil Print Calibration

Calculate a corrected stencil print size from a measured calibration ruler.

Print a ruler at Actual Size and measure it on the printed sheet. Pass the
desired artwork size, the ruler's nominal length and the ruler's measured
length to the calibration function. All lengths must use the same unit.
The function returns desired × nominal / measured. For example, a desired
width of 95 mm and a 100 mm ruler that prints at 95 mm give a corrected
width of 100 mm.

Use a new test print to check the correction. If horizontal and vertical
scaling differ, measure and calibrate each axis separately. This works
for consistent proportional scaling. Paper handling and driver settings
can change the result.

Use [Tattoo Stencil Maker](https://tattoostencilmaker.art/tattoo-stencil-printing) to set the physical
size, mirror the stencil for transfer and export a true-size PDF with a
calibration ruler. This library calculates dimensions locally and takes
only numeric inputs.

## Usage

Add `net.clojars.js-upup/stencil-print-calibration` version `0.1.0` from Clojars.
```
(require '[stencil-print-calibration.core :as calibration])

(calibration/corrected-size 95 100 95) ; 100.0
```
