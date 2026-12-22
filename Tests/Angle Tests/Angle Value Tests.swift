import Angle
import Testing

@Suite
struct `Angle Value Tests` {

    private typealias Degrees = Angle.Degree.Value<Double>
    private typealias Radians = Angle.Radian.Value<Double>

    private func near(_ value: Double, _ expected: Double) -> Bool {
        abs(value - expected) < 1e-12
    }

    @Test
    func `Each degree factory names its parts of the turn`() {
        let full = Degrees.full
        let straight = Degrees.straight
        let right = Degrees.right
        let turn: [Degrees] = [full.full, full.half, full.third, full.quarter, full.sixth]
        let half: [Degrees] = [straight.full, straight.half, straight.third, straight.quarter]
        let quarter: [Degrees] = [right.full, right.half, right.third, right.quarter]
        let ofTurn: [Double] = [360, 180, 120, 90, 60]
        let ofHalf: [Double] = [180, 90, 60, 45]
        let ofQuarter: [Double] = [90, 45, 30, 22.5]

        #expect(turn.map(\.underlying) == ofTurn)
        #expect(half.map(\.underlying) == ofHalf)
        #expect(quarter.map(\.underlying) == ofQuarter)
        #expect(Degrees.zero.underlying == 0)
    }

    @Test
    func `The radian factory names its parts of pi`() {
        let pi = Radians.pi

        #expect(pi.quarter.underlying == Double.pi / 4)
        #expect(pi.third.underlying == Double.pi / 3)
        #expect(pi.sixth.underlying == Double.pi / 6)
        #expect(Radians.pi(over: 2).underlying == .pi / 2)
        #expect(Radians.pi(times: 3).underlying == .pi * 3)
    }

    @Test
    func `Radians are dimensionless`() {
        #expect(Angle.Radian.dimension == .one)
    }

    @Test
    func `A scale multiplies and divides a radian measure from either side`() {
        let angle = Radians(_unchecked: 3)
        let two = Scale<1, Double>(2)

        #expect((angle * two).underlying == 6)
        #expect((two * angle).underlying == 6)
        #expect((angle / two).underlying == 1.5)
    }

    @Test
    func `A scale or a number multiplies and divides a degree measure`() {
        let angle = Degrees(_unchecked: 30)
        let two = Scale<1, Double>(2)
        let number = 2.0

        #expect((angle * two).underlying == 60)
        #expect((two * angle).underlying == 60)
        #expect((angle * number).underlying == 60)
        #expect((number * angle).underlying == 60)
        #expect((angle / number).underlying == 15)
        #expect((-angle).underlying == -30)
    }

    @Test
    func `The circular functions of a degree measure are those of its radians`() {
        let angle = Degrees(_unchecked: 30)

        #expect(near(angle.sin.value, 0.5))
        #expect(near(angle.cos.value, 3.0.squareRoot() / 2))
        #expect(near(angle.tan.value, 1 / 3.0.squareRoot()))
    }

    @Test
    func `The inverse circular functions give back the angle`() {
        let angle = Radians(_unchecked: 0.5)

        #expect(near(angle.sin.value * angle.sin.value + angle.cos.value * angle.cos.value, 1))
        #expect(near(Radians.asin(angle.sin).underlying, 0.5))
        #expect(near(Radians.acos(angle.cos).underlying, 0.5))
        #expect(near(Radians.atan(angle.tan).underlying, 0.5))
    }
}
