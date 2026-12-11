public enum Refraction {}

extension Refraction {
    @inlinable
    public static func reflected<let N: Int, Scalar: BinaryFloatingPoint>(
        _ direction: Vector<N, Scalar>,
        at normal: Vector<N, Scalar>
    ) -> Vector<N, Scalar> {
        let twice = 2 * Self.dot(direction, normal)
        return Vector(InlineArray { direction[Ordinal(UInt($0))] - twice * normal[Ordinal(UInt($0))] })
    }

    @inlinable
    static func dot<let N: Int, Scalar: BinaryFloatingPoint>(_ a: Vector<N, Scalar>, _ b: Vector<N, Scalar>) -> Scalar {
        guard N > 0 else { return 0 }
        var sum = a[0] * b[0]
        var index = 1
        while index < N {
            sum += a[Ordinal(UInt(index))] * b[Ordinal(UInt(index))]
            index += 1
        }
        return sum
    }
}
