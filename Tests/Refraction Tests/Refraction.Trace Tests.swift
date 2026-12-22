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
    }
}
