extension Refraction.Trace {
    public struct Surface {
        public var distance: Scalar
        public var normal: Vector<3, Scalar>
        public var number: Int32

        @inlinable
        public init(distance: Scalar, normal: Vector<3, Scalar>, number: Int32 = -1) {
            self.distance = distance
            self.normal = normal
            self.number = number
        }
    }
}

extension Refraction.Trace.Surface: Swift.Sendable where Scalar: Swift.Sendable {}
extension Refraction.Trace.Surface: Swift.Equatable where Scalar: Swift.Equatable {}
extension Refraction.Trace.Surface: Swift.Hashable where Scalar: Swift.Hashable {}
