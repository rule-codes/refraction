extension Refraction {
    public struct Ball<Scalar: BinaryFloatingPoint> {
        public var index: Refraction.Index<Scalar>

        public var radius: Scalar

        public var surroundings: Refraction.Index<Scalar>

        @inlinable
        public init(
            index: Refraction.Index<Scalar>,
            radius: Scalar,
            surroundings: Refraction.Index<Scalar> = .vacuum
        ) {
            self.index = index
            self.radius = radius
            self.surroundings = surroundings
        }
    }
}

extension Refraction.Ball {
    @inlinable
    public var lens: Refraction.Lens<Scalar> {
        Refraction.Lens(index: index, front: radius, back: -radius, thickness: 2 * radius, surroundings: surroundings)
    }

    @inlinable
    public var focal: Refraction.Ball<Scalar>.Focal { .init(self) }

    @inlinable
    public func enlargement(at distance: Scalar) -> Scalar {
        let f = focal.length
        return f / (f - radius - distance)
    }
}

extension Refraction.Ball: Sendable where Scalar: Sendable {}

extension Refraction.Ball: Equatable {}

extension Refraction.Ball: Hashable {}
