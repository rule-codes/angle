import Angle
import Testing

enum `Angle.Phase Tests` {}

extension `Angle.Phase Tests` {
    @Suite struct `Angles normalize equivalent turns to the same phase` {
        @Test func `Equivalent turns have the same phase`() {
            #expect(Angle.Phase(degrees: 450) == .quarter)
            #expect(Angle.Phase(degrees: -90) == .threeQuarter)
            #expect(Angle.Phase(degrees: -360) == .zero)
            #expect(Angle.Phase(degrees: 45) == nil)
        }

        @Test func `Any integer type gives the same phase`() {
            #expect(Angle.Phase(degrees: Int8(-90)) == .threeQuarter)
            #expect(Angle.Phase(degrees: UInt8(180)) == .half)
            #expect(Angle.Phase(degrees: UInt16(450)) == .quarter)
            #expect(Angle.Phase(degrees: UInt64.max) == nil)
            #expect(Angle.Phase(degrees: Int128(360) * Int128(Int64.max)) == .zero)
        }

        @Test func `Every phase round trips through degrees`() {
            for phase in Angle.Phase.allCases {
                #expect(Angle.Phase(degrees: phase.degrees) == phase)
            }
        }
    }
}
