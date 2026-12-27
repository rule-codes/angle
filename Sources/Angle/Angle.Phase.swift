extension Angle {
    public enum Phase: Int, Sendable, Hashable, CaseIterable {

        case zero = 0

        case quarter = 1

        case half = 2

        case threeQuarter = 3
    }
}

extension Angle.Phase {

    @inlinable
    public var degrees: Int {
        switch self {
        case .zero: 0
        case .quarter: 90
        case .half: 180
        case .threeQuarter: 270
        }
    }

    @inlinable
    public init?<Degrees: BinaryInteger>(degrees: Degrees) {
        let remainder = (Int(exactly: degrees) ?? Int(truncatingIfNeeded: degrees % 360)) % 360
        switch remainder {
        case 0: self = .zero
        case 90, -270: self = .quarter
        case 180, -180: self = .half
        case 270, -90: self = .threeQuarter
        default: return nil
        }
    }
}

#if !hasFeature(Embedded)
    extension Angle.Phase: Swift::Codable {}
#endif
