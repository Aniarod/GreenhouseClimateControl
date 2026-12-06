# Greenhouse Climate Control System

## Project Overview

A Swift-based temperature conversion and sensor validation
system developed for greenhouse climate monitoring.

This project was created for the CS 4405 Mobile Applications
course at the University of the People.

## Features

- Kelvin to Celsius conversion.
- Kelvin to Fahrenheit conversion.
- Missing temperature detection.
- Absolute zero validation.
- Non-finite value detection.
- Operational temperature range validation.
- Sudden temperature spike detection.

## Technologies

- Swift
- Swift Package Manager
- XCTest
- Git
- GitHub Actions

## Unit Testing

The project includes 15 XCTest test methods covering:

- Standard temperature conversions.
- Multiple temperature values.
- Conversion consistency.
- Edge cases and invalid inputs.
- Sensor validation.
- Operational boundaries.

## Running the Tests

Execute the following command in a compatible Swift environment:

    swift test

GitHub Actions automatically builds the project and runs
the unit tests on macOS.

## Design Assumptions

The operational temperature range is 250–330 K, with a
maximum change of 15 K between consecutive readings.

These thresholds are illustrative academic assumptions,
not validated agricultural recommendations.

## Author

Arleen Stefania Rodriguez Huamani

University of the People

CS 4405 - Mobile Applications

AY2027-T2
