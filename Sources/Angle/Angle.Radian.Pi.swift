public import Rational

extension Angle.Radian {

    public struct Pi<Scalar: BinaryFloatingPoint>: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension Angle.Radian.Pi {
    @inlinable
    public var full: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi) }

    @inlinable
    public var half: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi / 2) }

    @inlinable
    public var quarter: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi / 4) }

    @inlinable
    public var two: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi + .pi) }

    @inlinable
    public var third: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi / 3) }

    @inlinable
    public var sixth: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi / 6) }

    public func fraction(_ coefficient: Rational) -> Angle.Radian.Value<Scalar> {
        let value = coefficient.approximation(scaled: Scalar.self)
        return Angle.Radian.Value(
            _unchecked: Scalar(
                sign: .plus,
                exponent: Scalar.Exponent(clamping: value.exponent),
                significand: .pi * value.significand
            )
        )
    }
}

extension Angle.Radian.Pi: Swift.Equatable where Scalar: Swift.Equatable {}
extension Angle.Radian.Pi: Swift.Hashable where Scalar: Swift.Hashable {}
