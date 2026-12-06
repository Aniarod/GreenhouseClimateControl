struct SensorValidator {

    let minimumKelvin: Double = 250.0
    let maximumKelvin: Double = 330.0
    let maximumChange: Double = 15.0

    func validate(
        _ reading: Double?,
        previousReading: Double? = nil
    ) throws -> Double {

        let value = try TemperatureConverter.validate(reading)

        guard value >= minimumKelvin,
              value <= maximumKelvin else {
            throw TemperatureError.outOfRange
        }

        if let previous = previousReading {

            let validPrevious =
                try TemperatureConverter.validate(previous)

            guard validPrevious >= minimumKelvin,
                  validPrevious <= maximumKelvin else {
                throw TemperatureError.outOfRange
            }

            guard abs(value - validPrevious) <= maximumChange else {
                throw TemperatureError.suddenSpike
            }
        }

        return value
    }
}