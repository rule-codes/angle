public import Quantity

extension Angle.Radian: Quantity.Kind {
    public static var dimension: Quantity.Dimension { .one }
}
