import XCTest
@testable import GreenhouseClimateControl

final class TemperatureConverterTests: XCTestCase {

    private let tolerance = 0.001

    // Q1a: Standard conversion tests

    func testKelvinToCelsius() throws {
        let result = try TemperatureConverter.toCelsius(300)

        XCTAssertEqual(result, 26.85, accuracy: tolerance)
    }

    func testKelvinToFahrenheit() throws {
        let result = try TemperatureConverter.toFahrenheit(300)

        XCTAssertEqual(result, 80.33, accuracy: tolerance)
    }

    func testMultipleConversions() throws {

        let cases: [(Double, Double, Double)] = [
            (263.15, -10.0, 14.0),
            (273.15, 0.0, 32.0),
            (283.15, 10.0, 50.0),
            (293.15, 20.0, 68.0),
            (300.0, 26.85, 80.33),
            (310.15, 37.0, 98.6),
            (313.15, 40.0, 104.0)
        ]

        for (kelvin, expectedCelsius, expectedFahrenheit) in cases {

            let celsius = try TemperatureConverter.toCelsius(kelvin)
            let fahrenheit = try TemperatureConverter.toFahrenheit(kelvin)

            XCTAssertEqual(
                celsius,
                expectedCelsius,
                accuracy: tolerance,
                "Incorrect Celsius conversion for \(kelvin) K"
            )

            XCTAssertEqual(
                fahrenheit,
                expectedFahrenheit,
                accuracy: tolerance,
                "Incorrect Fahrenheit conversion for \(kelvin) K"
            )
        }
    }

    func testConversionConsistency() throws {

        let temperatures = [273.15, 293.15, 300.0, 313.15]

        for kelvin in temperatures {

            let celsius = try TemperatureConverter.toCelsius(kelvin)
            let fahrenheit = try TemperatureConverter.toFahrenheit(kelvin)

            XCTAssertEqual(
                fahrenheit,
                celsius * 9.0 / 5.0 + 32.0,
                accuracy: tolerance
            )
        }
    }

    // Q1b: Edge cases and invalid inputs

    func testAbsoluteZero() throws {

        XCTAssertEqual(
            try TemperatureConverter.toCelsius(0),
            -273.15,
            accuracy: tolerance
        )

        XCTAssertEqual(
            try TemperatureConverter.toFahrenheit(0),
            -459.67,
            accuracy: tolerance
        )
    }

    func testMissingReading() {
        assertInvalidReading(nil, expected: .missingReading)
    }

    func testNegativeKelvin() {
        assertInvalidReading(-1.0, expected: .belowAbsoluteZero)
        assertInvalidReading(-100.0, expected: .belowAbsoluteZero)
    }

    func testNaNTemperature() {
        assertInvalidReading(Double.nan, expected: .nonFiniteValue)
    }

    func testInfiniteTemperature() {
        assertInvalidReading(Double.infinity, expected: .nonFiniteValue)
        assertInvalidReading(-Double.infinity, expected: .nonFiniteValue)
    }

    // Reusable error assertion

    private func assertInvalidReading(
        _ reading: Double?,
        expected: TemperatureError
    ) {

        XCTAssertThrowsError(
            try TemperatureConverter.toCelsius(reading)
        ) { error in
            XCTAssertEqual(error as? TemperatureError, expected)
        }

        XCTAssertThrowsError(
            try TemperatureConverter.toFahrenheit(reading)
        ) { error in
            XCTAssertEqual(error as? TemperatureError, expected)
        }
    }
}
