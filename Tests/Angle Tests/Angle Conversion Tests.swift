import Angle
import Testing

enum `Angle Conversion Tests` {}

extension `Angle Conversion Tests` {
    @Suite struct `Degrees and radians convert into each other` {
        @Test func `A straight angle is pi radians`() {
            #expect(Angle.Degree.Value<Double>(_unchecked: 180).radians.underlying == .pi)
            #expect(Angle.Radian.Value<Double>.pi.full.degrees.underlying == 180)
        }

        @Test func `A right angle round trips`() {
            let right: Angle.Degree.Value<Double> = .right.full
            #expect(abs(right.radians.degrees.underlying - 90) < 1e-12)
        }
    }
}
