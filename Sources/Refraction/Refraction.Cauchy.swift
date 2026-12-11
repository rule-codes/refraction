extension Refraction {
    public struct Cauchy<Scalar: BinaryFloatingPoint> {
        public var index: Refraction.Index<Scalar>

        public var abbe: Scalar

        @inlinable
        public init(index: Refraction.Index<Scalar>, abbe: Scalar = .infinity) {
            self.index = index
            self.abbe = abbe
        }
    }
}

extension Refraction.Cauchy {
    @inlinable
    public var isDispersive: Bool { abbe.isFinite && abbe > 0 }

    @inlinable
    public var b: Scalar {
        guard isDispersive else { return 0 }
        let f = Refraction.Wavelength<Scalar>.F.nanometres
        let c = Refraction.Wavelength<Scalar>.C.nanometres
        return (index.value - 1) / abbe / (1 / (f * f) - 1 / (c * c))
    }

    @inlinable
    public var a: Scalar {
        let d = Refraction.Wavelength<Scalar>.d.nanometres
        return index.value - b / (d * d)
    }

    @inlinable
    public func index(at wavelength: Refraction.Wavelength<Scalar>) -> Refraction.Index<Scalar> {
        let lambda = wavelength.nanometres
        guard isDispersive, lambda > 0, lambda.isFinite else { return index }
        let d = Refraction.Wavelength<Scalar>.d.nanometres
        return Refraction.Index(index.value + b * (1 / (lambda * lambda) - 1 / (d * d)))
    }
}

extension Refraction.Cauchy: Sendable where Scalar: Sendable {}

extension Refraction.Cauchy: Equatable {}

extension Refraction.Cauchy: Hashable {}
