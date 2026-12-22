public import Rational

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

extension Angle.Degree.Full: Swift.Equatable where Scalar: Swift.Equatable {}
extension Angle.Degree.Full: Swift.Hashable where Scalar: Swift.Hashable {}
