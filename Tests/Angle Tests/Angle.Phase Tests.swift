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

        @Test func `Each degree of two turns either way gives the phase of its place in the turn`() {
            for degrees in -720...720 {
                let place = (degrees % 360 + 360) % 360
                let phase = place % 90 == 0 ? Angle.Phase(rawValue: place / 90) : nil
                #expect(Angle.Phase(degrees: degrees) == phase)
                #expect(Angle.Phase(degrees: Int128(Int.max) * 360 + Int128(degrees)) == phase)
                #expect(Angle.Phase(degrees: Int128(Int.min) * 360 + Int128(degrees)) == phase)
            }
        }

        @Test func `The phases are quarter turns apart`() {
            #expect(Angle.Phase.allCases.map(\.degrees) == [0, 90, 180, 270])
        }

        @Test func `Every phase round trips through degrees`() {
            for phase in Angle.Phase.allCases {
                #expect(Angle.Phase(degrees: phase.degrees) == phase)
            }
        }
    }
}
