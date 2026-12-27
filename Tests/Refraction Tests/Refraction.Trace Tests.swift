import Refraction
import Testing

extension `Refraction Tests` {
    @Suite
    struct `A traced ray` {
        typealias Trace = Refraction.Trace<Double>

        static func exits(_ trace: Trace, _ ray: Trace.Ray, next: (Trace.Ray) -> Trace.Surface?) -> [Trace.Ray] {
            var exits: [Trace.Ray] = []
            trace.run(entering: ray, normal: up, index: 1.5, next: next) { exits.append($0) }
            return exits
        }

        @Test
        func `A plate splits a head-on ray into both reflections and what passes, which keep its whole weight`() {
            let ray = Trace.Ray(origin: .zero, direction: Vector([0, 0, -1]))
            let exits = Self.exits(Trace(), ray) { ray in
                ray.inside ? Trace.Surface(distance: 2, normal: Vector([0, 0, -1]), number: 1) : nil
            }
            #expect(exits.count == 3)
            guard exits.count == 3 else { return }
            for (exit, weight) in zip(exits, [0.04, 0.96 * 0.04, 0.96 * 0.96]) {
                #expect(`Refraction Tests`.close(exit.weight, weight))
            }
            #expect(`Refraction Tests`.close(exits[2].direction, ray.direction))
            #expect(`Refraction Tests`.close(exits[2].origin, Vector([0, 0, -2])))
            #expect(exits[2].length == 2)
            #expect(!exits[2].inside)
        }

        @Test
        func `A totally reflected ray stays inside with its whole weight until the interfaces run out`() {
            let ray = Trace.Ray(origin: .zero, direction: incoming(Double.pi / 3), inside: true)
            let exits = Self.exits(Trace(interfaces: 8, least: 0), ray) { _ in
                Trace.Surface(distance: 1, normal: up)
            }
            #expect(exits.count == 1)
            guard let exit = exits.first else { return }
            #expect(exit.weight == 1)
            #expect(exit.depth == 8)
            #expect(exit.length == 7)
            #expect(exit.inside)
        }

        @Test
        func `A ray that has met as many interfaces as can be counted leaves as it came`() {
            let ray = Trace.Ray(origin: .zero, direction: Vector([0, 0, -1]), depth: .max)
            #expect(Self.exits(Trace(interfaces: .max), ray) { _ in nil } == [ray])
            let last = Trace.Ray(origin: .zero, direction: Vector([0, 0, -1]), depth: .max - 1)
            let exits = Self.exits(Trace(interfaces: .max), last) { _ in Trace.Surface(distance: 1, normal: up) }
            #expect(!exits.isEmpty && exits.allSatisfy { $0.depth == .max })
        }

        @Test(arguments: [0, Double.pi * 0.48])
        func `When more than sixteen rays wait, the sixteen heaviest are kept`(angle: Double) {
            let share = Interface(from: .vacuum, into: 1.5).reflectance(cosine: Double.cos(angle))
            var met = 1
            let exits = Self.exits(Trace(interfaces: 99, least: 0, branch: 0), Trace.Ray(origin: .zero, direction: incoming(angle))) { _ in
                guard met < 16 else { return nil }
                met += 1
                return Trace.Surface(distance: 1, normal: up)
            }
            var weights: [Double] = []
            var left = 1.0
            for _ in 0..<16 {
                weights.append(left * (1 - share))
                left *= share
            }
            weights.append(left)
            #expect(exits.count == 16)
            for (kept, weight) in zip(exits.map(\.weight).sorted(by: >), weights.sorted(by: >)) {
                #expect(`Refraction Tests`.close(kept / weight, 1, within: 1e-9))
            }
        }
    }
}
