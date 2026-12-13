#if (os(macOS) || os(Linux)) && !DEBUG
    import Angle
    import Benchmark
    import Foundation
    import Testing

    extension Allocations {
        static let encodedSweep = Data(#"{"start":1.25,"amount":0.5}"#.utf8)

        @Test
        func `Angle Sweep encode by hand`() {
            let encoder = JSONEncoder()
            Self.record("Angle.Sweep.encode(to:)", expected: 11) {
                do { Benchmark.consume(try encoder.encode(Self.sweep)) } catch {}
            }
        }

        @Test
        func `Angle Sweep decode by hand`() {
            let decoder = JSONDecoder()
            Self.record("Angle.Sweep.init(from:)", expected: 14) {
                do { Benchmark.consume(try decoder.decode(Angle.Sweep<Double>.self, from: Self.encodedSweep)) } catch {}
            }
        }
    }
#endif
