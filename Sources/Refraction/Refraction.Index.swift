extension Refraction {
    public struct Index<Scalar: BinaryFloatingPoint> {
        public var value: Scalar

        @inlinable
        public init(_ value: Scalar) {
            self.value = value
        }
    }
}

extension Refraction.Index {
    @inlinable
    public static var vacuum: Self { Self(1) }
}

extension Refraction.Index: Sendable where Scalar: Sendable {}

extension Refraction.Index: Equatable {}

extension Refraction.Index: Hashable {}

extension Refraction.Index: Comparable {
    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.value < rhs.value
    }
}

extension Refraction.Index: ExpressibleByFloatLiteral {
    @inlinable
    public init(floatLiteral value: Scalar.FloatLiteralType) {
        self.init(Scalar(floatLiteral: value))
    }
}

extension Refraction.Index: ExpressibleByIntegerLiteral {
    @inlinable
    public init(integerLiteral value: Scalar.IntegerLiteralType) {
        self.init(Scalar(integerLiteral: value))
    }
}
