import Tagged
import Testing

@testable import Angle

enum `Angle Arithmetic Tests` {}

extension `Angle Arithmetic Tests` {
    @Suite
    struct `Tagged angles preserve their units through arithmetic` {

        @Test
        func `Adding radians sums their measures`() {
            let r1 = Angle.Radian.Value<Double>.pi.full
            let r2 = Angle.Radian.Value<Double>.pi.half
            let result = r1 + r2
            let test = result == Angle.Radian.Value<Double>.pi.full * 1.5
            #expect(test == true)
        }

        @Test
        func `Subtracting radians computes the difference between their measures`() {
            let r1 = Angle.Radian.Value<Double>.pi.full
            let r2 = Angle.Radian.Value<Double>.pi.half
            let result = r1 - r2
            let expected = Angle.Radian.Value<Double>.pi.half
            #expect(result == expected)
        }

        @Test
        func `Scaling radians multiplies their measure`() {
            let r = Angle.Radian.Value<Double>.pi.full
            let result1 = r * 2.0
            let result2 = 2.0 * r
            #expect(result1 == Angle.Radian.Value<Double>.pi.two)
            #expect(result2 == Angle.Radian.Value<Double>.pi.two)
        }

        @Test
        func `Dividing radians scales their measure`() {
            let r = Angle.Radian.Value<Double>.pi.full
            let result = r / 2.0
            #expect(result == Angle.Radian.Value<Double>.pi.half)
        }

        @Test
        func `Adding degrees sums their measures`() {
            let d1: Angle.Degree.Value<Double> = 90.0
            let d2: Angle.Degree.Value<Double> = 45.0
            let result = d1 + d2
            #expect(result == 135.0)
        }

        @Test
        func `Subtracting degrees computes the difference between their measures`() {
            let d1: Angle.Degree.Value<Double> = 90.0
            let d2: Angle.Degree.Value<Double> = 45.0
            let result = d1 - d2
            #expect(result == 45.0)
        }
    }
}

extension `Angle Arithmetic Tests` {
    @Suite
    struct `Tagged radians have an additive zero` {

        @Test
        func `Zero radians have a zero measure`() {
            let zero: Angle.Radian.Value<Double> = .zero
            #expect(zero == 0.0)
        }
    }
}
