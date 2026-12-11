extension Refraction {
    public struct Wavelength<Scalar: BinaryFloatingPoint> {
        public var nanometres: Scalar

        @inlinable
        public init(nanometres: Scalar) {
            self.nanometres = nanometres
        }
    }
}

extension Refraction.Wavelength {
    @inlinable
    public init(metres: Scalar) {
        self.init(nanometres: metres * 1_000_000_000)
    }

    @inlinable
    public var metres: Scalar { nanometres / 1_000_000_000 }
}

extension Refraction.Wavelength {
    @inlinable
    public static var d: Self { Self(nanometres: 587.5618) }

    @inlinable
    public static var F: Self { Self(nanometres: 486.1327) }

    @inlinable
    public static var C: Self { Self(nanometres: 656.2725) }
}

extension Refraction.Wavelength: Sendable where Scalar: Sendable {}

extension Refraction.Wavelength: Equatable {}

extension Refraction.Wavelength: Hashable {}

extension Refraction.Wavelength: Comparable {
    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.nanometres < rhs.nanometres
    }
}
