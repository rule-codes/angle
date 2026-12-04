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
        rawValue * 90
    }

    @inlinable
    public init?<Degrees: BinaryInteger>(degrees: Degrees) {
        let remainder = Int(exactly: degrees).map { $0 % 360 } ?? Int(degrees % 360)
        let normalized = (remainder + 360) % 360
        guard normalized % 90 == 0 else { return nil }
        self.init(rawValue: normalized / 90)
    }
}

#if !hasFeature(Embedded)
    extension Angle.Phase: Swift::Codable {}
#endif
