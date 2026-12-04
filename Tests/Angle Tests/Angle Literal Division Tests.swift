import Testing

@testable import Angle

enum `Angle Literal Division Tests` {}

extension `Angle Literal Division Tests` {
    @Suite
    struct `A literal divided by a scalar stays a scalar` {

        static func weight<Scalar: BinaryFloatingPoint>(_ x: Scalar, _ d: Scalar) -> Scalar {
            let w = 2 / ((1 - x * x) * d * d)
            return w
        }

        @Test
        func `Generic code divides a literal by a plain scalar`() {
            #expect(Self.weight(0.0, 1.0) == 2.0)
        }

        @Test
        func `Dividing a degree value by a scalar still scales its measure`() {
            let d = Angle.Degree.Value<Double>(_unchecked: 90)
            #expect((d / 2).underlying == 45)
        }
    }
}
