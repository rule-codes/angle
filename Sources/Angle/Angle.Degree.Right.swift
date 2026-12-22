public import Rational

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

extension Angle.Degree.Right: Swift.Equatable where Scalar: Swift.Equatable {}
extension Angle.Degree.Right: Swift.Hashable where Scalar: Swift.Hashable {}
