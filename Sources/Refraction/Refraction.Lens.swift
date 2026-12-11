extension Refraction {
    public struct Lens<Scalar: BinaryFloatingPoint> {
        public var index: Refraction.Index<Scalar>

        public var front: Scalar

        public var back: Scalar

        public var thickness: Scalar

        public var surroundings: Refraction.Index<Scalar>

        @inlinable
        public init(
            index: Refraction.Index<Scalar>,
            front: Scalar,
            back: Scalar,
            thickness: Scalar,
            surroundings: Refraction.Index<Scalar> = .vacuum
        ) {
            self.index = index
            self.front = front
            self.back = back
            self.thickness = thickness
            self.surroundings = surroundings
        }
    }
}

extension Refraction.Lens {
    @inlinable
    public var power: Scalar {
        let n = index.value / surroundings.value
        return (n - 1) * (1 / front - 1 / back + (n - 1) * thickness / (n * front * back))
    }

    @inlinable
    public var focalLength: Scalar { 1 / power }
}

extension Refraction.Lens: Sendable where Scalar: Sendable {}

extension Refraction.Lens: Equatable {}

extension Refraction.Lens: Hashable {}
