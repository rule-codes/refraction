extension Refraction {
    public struct Schlick<Scalar: BinaryFloatingPoint> {
        public var interface: Refraction.Interface<Scalar>

        @inlinable
        public init(_ interface: Refraction.Interface<Scalar>) {
            self.interface = interface
        }
    }
}

extension Refraction.Schlick {
    @inlinable
    public var normal: Scalar {
        let incident = interface.incident.value
        let transmitted = interface.transmitted.value
        let root = (incident - transmitted) / (incident + transmitted)
        return root * root
    }

    @inlinable
    public func reflectance(cosine: Scalar) -> Scalar {
        var c = Swift.min(Swift.max(cosine, 0), 1)
        if interface.incident > interface.transmitted {
            let ratio = interface.ratio
            let square = 1 - ratio * ratio * (1 - c * c)
            guard square >= 0 else { return 1 }
            c = square.squareRoot()
        }
        let r = normal
        let m = 1 - c
        return r + (1 - r) * m * m * m * m * m
    }
}

extension Refraction.Schlick: Sendable where Scalar: Sendable {}

extension Refraction.Schlick: Equatable {}

extension Refraction.Schlick: Hashable {}
