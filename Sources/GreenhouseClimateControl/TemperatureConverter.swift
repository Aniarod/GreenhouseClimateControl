struct TemperatureConverter {

    static func validate(_ kelvin: Double?) throws -> Double {

        guard let value = kelvin else {
            throw TemperatureError.missingReading
        }

        guard value.isFinite else {
            throw TemperatureError.nonFiniteValue
        }

        guard value >= 0 else {
            throw TemperatureError.belowAbsoluteZero
        }

        return value
    }

    static func toCelsius(_ kelvin: Double?) throws -> Double {

        let value = try validate(kelvin)

        return value - 273.15
    }

    static func toFahrenheit(_ kelvin: Double?) throws -> Double {

        let value = try validate(kelvin)

        return (value - 273.15) * 9.0 / 5.0 + 32.0
    }
}