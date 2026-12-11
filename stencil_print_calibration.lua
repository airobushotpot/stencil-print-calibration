local calibration = {}

local function positive_finite(value)
    return type(value) == "number" and value > 0 and value < math.huge
end

function calibration.corrected_size(desired, nominal, measured)
    assert(positive_finite(desired) and positive_finite(nominal) and positive_finite(measured),
        "lengths must be finite and positive")
    local corrected = desired * (nominal / measured)
    assert(positive_finite(corrected), "corrected length is outside the numeric range")
    return corrected
end

return calibration
