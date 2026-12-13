public import Tagged

extension Angle {

    public enum Degree {}
}

extension Angle.Degree {

    public typealias Value<Scalar> = Tagged::Tagged<Angle.Degree, Scalar>
}
