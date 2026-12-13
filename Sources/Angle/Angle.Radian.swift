public import Tagged

extension Angle {

    public enum Radian {}
}

extension Angle.Radian {

    public typealias Value<Scalar> = Tagged::Tagged<Angle.Radian, Scalar>
}
