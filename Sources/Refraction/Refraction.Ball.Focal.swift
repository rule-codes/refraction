extension Refraction.Ball {
    public struct Focal {
        public let length: Scalar

        public let back: Scalar

        @inlinable
        public init(_ ball: Refraction.Ball<Scalar>) {
            let n = ball.index.value / ball.surroundings.value
            self.length = n * ball.radius / (2 * (n - 1))
            self.back = self.length - ball.radius
        }
    }
}

extension Refraction.Ball.Focal: Sendable where Scalar: Sendable {}

extension Refraction.Ball.Focal: Swift.Equatable where Scalar: Swift.Equatable {}
extension Refraction.Ball.Focal: Swift.Hashable where Scalar: Swift.Hashable {}
