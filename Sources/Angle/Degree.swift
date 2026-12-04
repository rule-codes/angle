public import Rational
public import Scale
public import Tagged
public import Trigonometry

extension Tagged::Tagged where Tag == Angle.Degree, Underlying: BinaryFloatingPoint {

    @inlinable
    public static var zero: Self { Self(_unchecked: 0) }

    @inlinable
    public static var right: Angle.Degree.Right<Underlying> { .init() }

    @inlinable
    public static var straight: Angle.Degree.Straight<Underlying> { .init() }

    @inlinable
    public static var full: Angle.Degree.Full<Underlying> { .init() }
}

extension Tagged::Tagged where Tag == Angle.Degree, Underlying: BinaryFloatingPoint {

    @inlinable
    public static var sixty: Self { Self(_unchecked: 60) }

    @inlinable
    public static var thirty: Self { Self(_unchecked: 30) }
}

extension Angle.Degree {

    public struct Right<Scalar: BinaryFloatingPoint>: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension Angle.Degree.Right {
    @inlinable
    public var full: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 90) }

    @inlinable
    public var half: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 45) }

    @inlinable
    public var third: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 30) }

    @inlinable
    public var quarter: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 22.5) }

    public func fraction(_ coefficient: Rational) -> Angle.Degree.Value<Scalar> {
        Angle.Degree.Value(_unchecked: (Rational(90) * coefficient).approximation(as: Scalar.self))
    }
}

extension Angle.Degree {

    public struct Straight<Scalar: BinaryFloatingPoint>: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension Angle.Degree.Straight {
    @inlinable
    public var full: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 180) }

    @inlinable
    public var half: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 90) }

    @inlinable
    public var third: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 60) }

    @inlinable
    public var quarter: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 45) }

    public func fraction(_ coefficient: Rational) -> Angle.Degree.Value<Scalar> {
        Angle.Degree.Value(_unchecked: (Rational(180) * coefficient).approximation(as: Scalar.self))
    }
}

extension Angle.Degree {

    public struct Full<Scalar: BinaryFloatingPoint>: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension Angle.Degree.Full {
    @inlinable
    public var full: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 360) }

    @inlinable
    public var half: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 180) }

    @inlinable
    public var third: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 120) }

    @inlinable
    public var quarter: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 90) }

    @inlinable
    public var sixth: Angle.Degree.Value<Scalar> { Angle.Degree.Value(_unchecked: 60) }

    public func fraction(_ coefficient: Rational) -> Angle.Degree.Value<Scalar> {
        Angle.Degree.Value(_unchecked: (Rational(360) * coefficient).approximation(as: Scalar.self))
    }
}

extension Tagged::Tagged where Tag == Angle.Degree, Underlying: AdditiveArithmetic {

    @inlinable
    public static func + (lhs: Self, rhs: Self) -> Self {
        Self(_unchecked: lhs.underlying + rhs.underlying)
    }

    @inlinable
    public static func - (lhs: Self, rhs: Self) -> Self {
        Self(_unchecked: lhs.underlying - rhs.underlying)
    }
}

extension Tagged::Tagged where Tag == Angle.Degree, Underlying: Swift::Numeric {

    @_disfavoredOverload
    @inlinable
    public static func * (lhs: Self, rhs: Underlying) -> Self {
        Self(_unchecked: lhs.underlying * rhs)
    }

    @_disfavoredOverload
    @inlinable
    public static func * (lhs: Underlying, rhs: Self) -> Self {
        Self(_unchecked: lhs * rhs.underlying)
    }
}

extension Tagged::Tagged where Tag == Angle.Degree, Underlying: FloatingPoint {

    @_disfavoredOverload
    @inlinable
    public static func / (lhs: Self, rhs: Underlying) -> Self {
        Self(_unchecked: lhs.underlying / rhs)
    }
}

extension Tagged::Tagged where Tag == Angle.Degree, Underlying: SignedNumeric {

    @inlinable
    public static prefix func - (value: Self) -> Self {
        value.map { -$0 }
    }
}

extension Tagged::Tagged where Tag == Angle.Degree, Underlying: BinaryFloatingPoint {

    @inlinable
    public var radians: Angle.Radian.Value<Underlying> {
        Angle.Radian.Value(_unchecked: underlying * .pi / 180)
    }
}

extension Tagged::Tagged
where Tag == Angle.Degree, Underlying: BinaryFloatingPoint & Trigonometry.Circular {
    @inlinable public var sin: Scale<1, Underlying> { radians.sin }
    @inlinable public var cos: Scale<1, Underlying> { radians.cos }
    @inlinable public var tan: Scale<1, Underlying> { radians.tan }
}
