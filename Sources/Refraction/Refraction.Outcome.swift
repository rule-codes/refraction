extension Refraction {
    public enum Outcome<Value> {
        case transmitted(Value)

        case totalInternalReflection(Value)
    }
}

extension Refraction.Outcome {
    @inlinable
    public var transmission: Value? {
        guard case .transmitted(let value) = self else { return nil }
        return value
    }

    @inlinable
    public var value: Value {
        switch self {
        case .transmitted(let value), .totalInternalReflection(let value): value
        }
    }
}

extension Refraction.Outcome: Sendable where Value: Sendable {}

extension Refraction.Outcome: Equatable where Value: Equatable {}

extension Refraction.Outcome: Hashable where Value: Hashable {}
