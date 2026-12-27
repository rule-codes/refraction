extension Refraction.Trace {
    @usableFromInline
    internal struct Rays: Refraction.Waiting {
        @usableFromInline
        internal var rays: InlineArray<16, Refraction.Trace<Scalar>.Ray>

        @inlinable
        internal init() {
            rays = InlineArray(repeating: Refraction.Trace<Scalar>.Ray(origin: .zero, direction: .zero, weight: 0))
        }
    }
}

extension Refraction.Trace.Rays {
    @inlinable
    internal subscript(index: Int32) -> Refraction.Trace<Scalar>.Ray {
        get { rays[Int(index)] }
        set { rays[Int(index)] = newValue }
    }
}

extension Refraction.Trace.Rays: Swift.Sendable where Scalar: Swift.Sendable {}
