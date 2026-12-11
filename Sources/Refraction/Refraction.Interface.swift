extension Refraction {
    public struct Interface<Scalar: BinaryFloatingPoint> {
        public var incident: Refraction.Index<Scalar>

        public var transmitted: Refraction.Index<Scalar>

        @inlinable
        public init(from incident: Refraction.Index<Scalar>, into transmitted: Refraction.Index<Scalar>) {
            self.incident = incident
            self.transmitted = transmitted
        }
    }
}

extension Refraction.Interface {
    @inlinable
    public var ratio: Scalar { incident.value / transmitted.value }

    @inlinable
    public var reversed: Self { Self(from: transmitted, into: incident) }
}

extension Refraction.Interface {
    @inlinable
    public func refracted<let N: Int>(
        _ direction: Vector<N, Scalar>,
        at normal: Vector<N, Scalar>
    ) -> Refraction.Outcome<Vector<N, Scalar>> {
        let ratio = ratio
        let cosine = -Refraction.dot(direction, normal)
        let inside = 1 - ratio * ratio * (1 - cosine * cosine)
        guard inside >= 0 else {
            return .totalInternalReflection(Refraction.reflected(direction, at: normal))
        }
        let along = ratio * cosine - inside.squareRoot()
        return .transmitted(Vector(InlineArray { ratio * direction[Ordinal(UInt($0))] + along * normal[Ordinal(UInt($0))] }))
    }
}

extension Refraction.Interface where Scalar: Trigonometry.Circular {
    @inlinable
    public func refracted(incidence: Angle.Radian.Value<Scalar>) -> Refraction.Outcome<Angle.Radian.Value<Scalar>> {
        let sine = ratio * incidence.sin.value
        guard abs(sine) <= 1 else { return .totalInternalReflection(incidence) }
        return .transmitted(Angle.Radian.Value<Scalar>.asin(Scale(sine)))
    }

    @inlinable
    public var critical: Angle.Radian.Value<Scalar>? {
        guard incident > transmitted else { return nil }
        return Angle.Radian.Value<Scalar>.asin(Scale(transmitted.value / incident.value))
    }
}

extension Refraction.Interface {
    @inlinable
    public func reflectance(cosine: Scalar) -> Scalar {
        let incident = incident.value
        let transmitted = transmitted.value
        guard incident != transmitted else { return 0 }
        let c = Swift.min(Swift.max(cosine, 0), 1)
        let within = (1 - (1 - c * c) * (incident * incident) / (transmitted * transmitted)).squareRoot()
        let across = (incident * c - transmitted * within) / (incident * c + transmitted * within)
        let along = (transmitted * c - incident * within) / (transmitted * c + incident * within)
        guard across.isFinite, along.isFinite else { return 1 }
        return (across * across + along * along) / 2
    }

    @inlinable
    public func transmittance(cosine: Scalar) -> Scalar {
        let incident = incident.value
        let transmitted = transmitted.value
        guard incident != transmitted else { return 1 }
        let c = Swift.min(Swift.max(cosine, 0), 1)
        let square = 1 - (1 - c * c) * (incident * incident) / (transmitted * transmitted)
        guard c > 0, square >= 0 else { return 0 }
        let within = square.squareRoot()
        let across = 2 * incident * c / (incident * c + transmitted * within)
        let along = 2 * incident * c / (transmitted * c + incident * within)
        let flow = (transmitted * within) / (incident * c)
        return flow * (across * across + along * along) / 2
    }
}

extension Refraction.Interface: Sendable where Scalar: Sendable {}

extension Refraction.Interface: Equatable {}

extension Refraction.Interface: Hashable {}
