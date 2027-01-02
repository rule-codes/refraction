public import Refraction
public import Vector

extension Refraction {
    public enum Laws {}
}

extension Refraction.Laws {
    @inlinable
    public static func keeps<Kept: Refraction.Waiting>(_: Kept.Type) -> Bool {
        func ray(_ weight: Int32) -> Refraction.Trace<Kept.Scalar>.Ray {
            .init(origin: .zero, direction: .zero, weight: Kept.Scalar(weight))
        }
        var kept = Kept()
        for place in Int32(0)..<16 { kept[place] = ray(place) }
        guard (Int32(0)..<16).allSatisfy({ kept[$0] == ray($0) }) else { return false }
        for place in Int32(0)..<16 {
            kept[place] = ray(place + 16)
            let replaced = (Int32(0)..<16).allSatisfy { kept[$0] == ray($0 <= place ? $0 + 16 : $0) }
            guard replaced else { return false }
        }
        return true
    }
}
