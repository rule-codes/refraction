import Refraction_Test_Support
import Testing

@testable import Refraction

@Suite
struct `Refraction.Laws Tests` {

    @Test
    func `The tracer's own store keeps sixteen waiting rays apart`() {
        #expect(Refraction.Laws.keeps(Refraction.Trace<Float>.Rays.self))
        #expect(Refraction.Laws.keeps(Refraction.Trace<Double>.Rays.self))
    }

    @Test
    func `A store that keeps only the last ray breaks the law`() {
        struct Single: Refraction.Waiting {
            var ray = Refraction.Trace<Double>.Ray(origin: .zero, direction: .zero)
            subscript(_: Int32) -> Refraction.Trace<Double>.Ray {
                get { ray }
                set { ray = newValue }
            }
        }
        #expect(!Refraction.Laws.keeps(Single.self))
    }
}
