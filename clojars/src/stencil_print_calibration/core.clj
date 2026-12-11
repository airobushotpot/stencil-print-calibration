(ns stencil-print-calibration.core)

(defn- positive-finite? [value]
  (and (number? value)
       (Double/isFinite (double value))
       (pos? (double value))))

(defn corrected-size
  "Calculate the print setting using lengths expressed in the same unit."
  [desired nominal measured]
  (when-not (every? positive-finite? [desired nominal measured])
    (throw (IllegalArgumentException. "lengths must be finite and positive")))
  (let [corrected (* (double desired) (/ (double nominal) (double measured)))]
    (when-not (positive-finite? corrected)
      (throw (ArithmeticException. "corrected length is outside the numeric range")))
    corrected))
