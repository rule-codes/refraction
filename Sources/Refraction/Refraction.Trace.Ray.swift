extension Refraction.Trace {
    public struct Ray {
        public var origin: Vector<3, Scalar>
        public var direction: Vector<3, Scalar>
        public var weight: Scalar
        public var length: Scalar
        public var depth: Int32
        public var from: Int32
        public var inside: Bool

        @inlinable
        public init(
            origin: Vector<3, Scalar>,
            direction: Vector<3, Scalar>,
            weight: Scalar = 1,
            length: Scalar = 0,
            depth: Int32 = 0,
            from: Int32 = -1,
            inside: Bool = false
        ) {
            self.origin = origin
            self.direction = direction
            self.weight = weight
            self.length = length
            self.depth = depth
            self.from = from
            self.inside = inside
        }
    }
}
