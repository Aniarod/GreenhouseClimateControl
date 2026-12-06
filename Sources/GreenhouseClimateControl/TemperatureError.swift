enum TemperatureError: Error, Equatable {
    case missingReading
    case belowAbsoluteZero
    case nonFiniteValue
    case outOfRange
    case suddenSpike
}