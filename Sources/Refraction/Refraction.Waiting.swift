extension Refraction {
    public protocol Waiting {
        associatedtype Scalar: BinaryFloatingPoint
        init()
        subscript(index: Int32) -> Refraction.Trace<Scalar>.Ray { get set }
    }
}
