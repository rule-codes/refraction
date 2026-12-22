# refraction

Use this package when light crosses from one medium into another and you need the physics of it: which way it bends, how much of it the boundary sends back, how a medium's index varies with the wavelength, and what a lens or a ball of such a medium does to what is seen through it.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/refraction", branch: "main")`
- `.product(name: "Refraction", package: "refraction")`

## Products

- `Refraction` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Refraction

- `Refraction` (enum)
- `Refraction.Ball` (struct)
- `Refraction.Ball.Focal` (struct)
- `Refraction.Cauchy` (struct)
- `Refraction.Index` (struct)
- `Refraction.Interface` (struct)
- `Refraction.Lens` (struct)
- `Refraction.Outcome` (enum)
- `Refraction.Schlick` (struct)
- `Refraction.Trace` (struct)
- `Refraction.Trace.Ray` (struct)
- `Refraction.Trace.Rays` (struct)
- `Refraction.Trace.Surface` (struct)
- `Refraction.Waiting` (protocol)
- `Refraction.Wavelength` (struct)
