public import Tagged

extension Angle.Radian {

    public typealias Value<Scalar> = Tagged::Tagged<Angle.Radian, Scalar>
}

extension Angle.Degree {

    public typealias Value<Scalar> = Tagged::Tagged<Angle.Degree, Scalar>
}

@available(*, deprecated, renamed: "Angle.Radian.Value")
public typealias Radian<Scalar> = Angle.Radian.Value<Scalar>

@available(*, deprecated, renamed: "Angle.Degree.Value")
public typealias Degree<Scalar> = Angle.Degree.Value<Scalar>
