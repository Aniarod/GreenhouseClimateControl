import XCTest
@testable import GreenhouseClimateControl

final class SensorValidatorTests: XCTestCase {

    private let validator = SensorValidator()

    func testValidSensorReading() throws {

        let result = try validator.validate(
            300.0,
            previousReading: 295.0
        )

        XCTAssertEqual(result, 300.0, accuracy: 0.001)
    }

    func testOutOfRangeTemperature() {

        let invalidReadings = [249.0, 331.0, 1000.0]

        for reading in invalidReadings {

            XCTAssertThrowsError(
                try validator.validate(reading)
            ) { error in
                XCTAssertEqual(
                    error as? TemperatureError,
                    .outOfRange
                )
            }
        }
    }

    func testSuddenTemperatureSpike() {

        XCTAssertThrowsError(
            try validator.validate(
                320.0,
                previousReading: 290.0
            )
        ) { error in
            XCTAssertEqual(
                error as? TemperatureError,
                .suddenSpike
            )
        }

        XCTAssertThrowsError(
            try validator.validate(
                270.0,
                previousReading: 300.0
            )
        ) { error in
            XCTAssertEqual(
                error as? TemperatureError,
                .suddenSpike
            )
        }
    }

    func testOperationalBoundaries() throws {

        XCTAssertEqual(
            try validator.validate(250.0),
            250.0,
            accuracy: 0.001
        )

        XCTAssertEqual(
            try validator.validate(330.0),
            330.0,
            accuracy: 0.001
        )
    }

    func testAbsoluteZeroAsSensorReading() {

        XCTAssertThrowsError(
            try validator.validate(0.0)
        ) { error in
            XCTAssertEqual(
                error as? TemperatureError,
                .outOfRange
            )
        }
    }

    func testSpikeThresholdBoundary() throws {

        XCTAssertEqual(
            try validator.validate(
                315.0,
                previousReading: 300.0
            ),
            315.0,
            accuracy: 0.001
        )

        XCTAssertThrowsError(
            try validator.validate(
                315.01,
                previousReading: 300.0
            )
        ) { error in
            XCTAssertEqual(
                error as? TemperatureError,
                .suddenSpike
            )
        }
    }
}
