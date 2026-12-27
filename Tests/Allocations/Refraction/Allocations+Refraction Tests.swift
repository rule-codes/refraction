#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Refraction
    import Testing

    extension Allocations {
        typealias Trace = Refraction.Trace<Double>

        struct Kept: Refraction.Waiting {
            var rays = InlineArray<16, Trace.Ray>(repeating: Trace.Ray(origin: .zero, direction: .zero))

            subscript(index: Int32) -> Trace.Ray {
                get { rays[Int(index)] }
                set { rays[Int(index)] = newValue }
            }
        }

        static let glass = Refraction.Interface<Double>(from: .vacuum, into: Refraction.Index(1.5))
        static let down = Vector<3, Double>([0.6, -0.8, 0])
        static let up = Vector<3, Double>([0, 1, 0])
        static var trace: Trace { Trace() }
        static var ray: Trace.Ray { Trace.Ray(origin: Vector([0, 1, 0]), direction: Vector([0.6, -0.8, 0])) }

        @Test
        func `Refraction.reflected(_:at:)`() {
            Self.record("Refraction.reflected(_:at:)", expected: 0) { Benchmark.consume(Refraction.reflected(Self.down, at: Self.up)) }
        }

        @Test
        func `Refraction.Interface.refracted(_:at:)`() {
            Self.record("Refraction.Interface.refracted(_:at:)", expected: 0) {
                Benchmark.consume(Self.glass.refracted(Self.down, at: Self.up))
            }
        }

        @Test
        func `Refraction.Interface.refracted(incidence:)`() {
            Self.record("Refraction.Interface.refracted(incidence:)", expected: 0) {
                Benchmark.consume(Self.glass.refracted(incidence: Angle.Radian.Value<Double>(_unchecked: 0.5)))
            }
        }

        @Test
        func `Refraction.Interface.critical`() {
            Self.record("Refraction.Interface.critical", expected: 0) { Benchmark.consume(Self.glass.reversed.critical) }
        }

        @Test
        func `Refraction.Index.init(floatLiteral:)`() {
            Self.record("Refraction.Index.init(floatLiteral:)", expected: 0) {
                Benchmark.consume(Refraction.Index<Double>(floatLiteral: 1.5))
            }
        }

        @Test
        func `Refraction.Index.init(integerLiteral:)`() {
            Self.record("Refraction.Index.init(integerLiteral:)", expected: 0) {
                Benchmark.consume(Refraction.Index<Double>(integerLiteral: 2))
            }
        }

        @Test
        func `Refraction.Trace.Ray.init(origin:direction:weight:length:depth:from:inside:)`() {
            Self.record("Refraction.Trace.Ray.init(origin:direction:weight:length:depth:from:inside:)", expected: 0) {
                Benchmark.consume(
                    Trace.Ray(origin: Vector([0, 1, 0]), direction: Vector([0.6, -0.8, 0]), weight: 1, length: 0, depth: 0, from: -1, inside: false)
                )
            }
        }

        @Test
        func `Refraction.Trace.Surface.init(distance:normal:number:)`() {
            Self.record("Refraction.Trace.Surface.init(distance:normal:number:)", expected: 0) {
                Benchmark.consume(Trace.Surface(distance: 1, normal: Vector([0, 1, 0]), number: 0))
            }
        }

        @Test
        func `Refraction.Trace.run(entering:normal:index:next:leaving:)`() {
            Self.record("Refraction.Trace.run(entering:normal:index:next:leaving:)", expected: 0) {
                var total = 0.0
                Self.trace.run(
                    entering: Self.ray,
                    normal: Self.up,
                    index: Refraction.Index(1.5),
                    next: { ray in ray.inside ? Trace.Surface(distance: 1, normal: Vector([0, -1, 0]), number: 1) : nil },
                    leaving: { ray in total += ray.weight }
                )
                Benchmark.consume(total)
            }
        }

        @Test
        func `Refraction.Trace.run(entering:normal:index:keeping:next:leaving:)`() {
            Self.record("Refraction.Trace.run(entering:normal:index:keeping:next:leaving:)", expected: 0) {
                var total = 0.0
                Self.trace.run(
                    entering: Self.ray,
                    normal: Self.up,
                    index: Refraction.Index(1.5),
                    keeping: Kept.self,
                    next: { ray in ray.inside ? Trace.Surface(distance: 1, normal: Vector([0, -1, 0]), number: 1) : nil },
                    leaving: { ray in total += ray.weight }
                )
                Benchmark.consume(total)
            }
        }
    }
#endif
