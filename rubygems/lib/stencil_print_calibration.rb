module StencilPrintCalibration
  def self.corrected_size(desired, nominal, measured)
    desired, nominal, measured = [desired, nominal, measured].map { |value| Float(value) }
    unless [desired, nominal, measured].all? { |length| length.finite? && length.positive? }
      raise ArgumentError, "lengths must be finite and positive"
    end

    corrected = desired * (nominal / measured)
    unless corrected.finite? && corrected.positive?
      raise RangeError, "corrected length is outside the numeric range"
    end
    corrected
  end
end
