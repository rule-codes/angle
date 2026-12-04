public import Rational
public import Tagged

extension Tagged::Tagged where Tag == Angle.Radian, Underlying: BinaryFloatingPoint {

    @inlinable
    public static var pi: Angle.Radian.Pi<Underlying> { .init() }
}

extension Angle.Radian {

    public struct Pi<Scalar: BinaryFloatingPoint>: Sendable {
        @usableFromInline
        internal init() {}

        @inlinable
        public var full: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi) }

        @inlinable
        public var half: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi / 2) }

        @inlinable
        public var quarter: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi / 4) }

        @inlinable
        public var two: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi * 2) }

        @inlinable
        public var third: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi / 3) }

        @inlinable
        public var sixth: Angle.Radian.Value<Scalar> { Angle.Radian.Value(_unchecked: .pi / 6) }

        public func fraction(_ coefficient: Rational) -> Angle.Radian.Value<Scalar> {
            let value = coefficient.scaledApproximation(as: Scalar.self)
            return Angle.Radian.Value(
                _unchecked: Scalar(
                    sign: .plus,
                    exponent: Scalar.Exponent(clamping: value.exponent),
                    significand: .pi * value.significand
                )
            )
        }
    }
}

extension Tagged::Tagged where Tag == Angle.Radian, Underlying: BinaryFloatingPoint {

    @inlinable
    public var degrees: Angle.Degree.Value<Underlying> {
        Angle.Degree.Value(_unchecked: underlying * 180 / .pi)
    }
}
