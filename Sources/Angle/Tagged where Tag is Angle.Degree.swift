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
