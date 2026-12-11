defmodule StencilPrintCalibration do
  @moduledoc "Scale physical stencil dimensions from a printed calibration ruler."

  @doc "Return the corrected print setting. Supply lengths in the same unit."
  def corrected_size(desired, nominal, measured)
      when is_number(desired) and desired > 0 and is_number(nominal) and nominal > 0 and
             is_number(measured) and measured > 0 do
    corrected = desired * (nominal / measured)

    if corrected > 0 do
      corrected
    else
      raise ArithmeticError, "corrected length is outside the numeric range"
    end
  end

  def corrected_size(_, _, _), do: raise(ArgumentError, "lengths must be positive numbers")
end
