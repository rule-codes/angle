# angle

Use this package when a value is a plane angle and its unit must not be lost: measures tagged as radians or degrees, exact rational fractions of π or of a right, straight or full angle, normalization into one turn, quarter-turn phases, and directed angular sweeps.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/angle", branch: "main")`
- `.product(name: "Angle", package: "angle")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Angle` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Angle

- `Angle` (enum)
- `Angle.Degree` (enum)
- `Angle.Degree.Full` (struct)
- `Angle.Degree.Right` (struct)
- `Angle.Degree.Straight` (struct)
- `Angle.Degree.Value` (typealias)
- `Angle.Phase` (enum)
- `Angle.Radian` (enum)
- `Angle.Radian.Pi` (struct)
- `Angle.Radian.Value` (typealias)
- `Angle.Sweep` (struct)
- `Angle.Sweep.Error` (enum)
