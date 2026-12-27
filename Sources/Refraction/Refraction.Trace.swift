extension Refraction {
    public struct Trace<Scalar: BinaryFloatingPoint> {
        public var interfaces: Int32

        public var least: Scalar

        public var branch: Scalar

        @inlinable
        public init(interfaces: Int32 = 8, least: Scalar = 1 / 512, branch: Scalar = 1 / 16) {
            self.interfaces = interfaces
            self.least = least
            self.branch = branch
        }
    }
}

extension Refraction.Trace {
    @inlinable
    @inline(always)
    public func run(
        entering ray: Refraction.Trace<Scalar>.Ray,
        normal: Vector<3, Scalar>,
        index: Refraction.Index<Scalar>,
        next: (Refraction.Trace<Scalar>.Ray) -> Refraction.Trace<Scalar>.Surface?,
        leaving: (Refraction.Trace<Scalar>.Ray) -> Void
    ) {
        run(entering: ray, normal: normal, index: index, keeping: Refraction.Trace<Scalar>.Rays.self, next: next, leaving: leaving)
    }

    @inlinable
    @inline(always)
    public func run<Kept: Refraction.Waiting>(
        entering ray: Refraction.Trace<Scalar>.Ray,
        normal: Vector<3, Scalar>,
        index: Refraction.Index<Scalar>,
        keeping: Kept.Type,
        next: (Refraction.Trace<Scalar>.Ray) -> Refraction.Trace<Scalar>.Surface?,
        leaving: (Refraction.Trace<Scalar>.Ray) -> Void
    ) where Kept.Scalar == Scalar {
        guard ray.depth < .max else { return leaving(ray) }
        let index = Swift.max(index, .vacuum)
        var pending = Refraction.Trace<Scalar>.Pending<Kept>()
        var ray = ray
        var surface = Refraction.Trace<Scalar>.Surface(distance: 0, normal: normal, number: ray.from)
        while true {
            let against = Refraction.dot(ray.direction, surface.normal) > 0 ? surface.normal.scaled(by: -1) : surface.normal
            let cosine = Swift.min(Swift.max(-Refraction.dot(ray.direction, against), 0), 1)
            let interface =
                ray.inside ? Refraction.Interface(from: index, into: .vacuum) : Refraction.Interface(from: .vacuum, into: index)
            let mirrored = interface.reflectance(cosine: cosine)
            let through = ray.weight * (1 - mirrored)
            let kept = ray.weight * mirrored
            var on = ray
            on.length = ray.length + (ray.inside ? surface.distance : 0)
            on.depth = ray.depth &+ 1
            if through >= least, let crossed = interface.refracted(ray.direction, at: against).transmission {
                var across = on
                across.weight = through
                across.inside = !ray.inside
                across.direction = crossed
                pending.append(across)
            }
            if kept >= least {
                on.weight = kept
                on.direction = Refraction.reflected(ray.direction, at: against)
                if kept >= branch { pending.append(on) } else { leaving(on) }
            }
            var met = false
            while !met {
                guard let following = pending.removeLast() else { return }
                ray = following
                if ray.depth < interfaces, let found = next(ray) {
                    ray.origin += ray.direction.scaled(by: found.distance)
                    ray.from = found.number
                    surface = found
                    met = true
                } else {
                    leaving(ray)
                }
            }
        }
    }
}

extension Refraction.Trace: Swift.Sendable where Scalar: Swift.Sendable {}
extension Refraction.Trace: Swift.Equatable where Scalar: Swift.Equatable {}
extension Refraction.Trace: Swift.Hashable where Scalar: Swift.Hashable {}
