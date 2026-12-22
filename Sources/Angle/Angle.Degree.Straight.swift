public import Rational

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

extension Angle.Degree.Straight: Swift.Equatable where Scalar: Swift.Equatable {}
extension Angle.Degree.Straight: Swift.Hashable where Scalar: Swift.Hashable {}
