#if (os(macOS) || os(Linux)) && !DEBUG
    import Angle
    import Benchmark
    import Rational
    import Scale
    import Tagged
    import Testing

    extension Allocations {
        static let radians: Angle.Radian.Value<Double> = 1.25
        static let degrees: Angle.Degree.Value<Double> = 72.0
        static let ratio = Scale<1, Double>(0.5)
        static let sweep: Angle.Sweep<Double> = {
            do throws(Angle.Sweep<Double>.Error) {
                return try Angle.Sweep<Double>(start: Self.radians, amount: Self.radians)
            } catch {
                preconditionFailure("A finite sweep is valid: \(error)")
            }
        }()
        static let quarter: Rational = 0.25

        @Test
        func `Angle multiply by hand`() {
            Self.record("*(_:_:)", expected: 0) {
                Benchmark.consume(Self.radians * Self.ratio)
                Benchmark.consume(Self.ratio * Self.radians)
                Benchmark.consume(Self.degrees * Self.ratio)
                Benchmark.consume(Self.ratio * Self.degrees)
            }
        }

        @Test
        func `Angle divide by hand`() {
            Self.record("/(_:_:)", expected: 0) {
                Benchmark.consume(Self.radians / Self.ratio)
                Benchmark.consume(Self.degrees / Self.ratio)
            }
        }

        @Test
        func `Angle add by hand`() {
            Self.record("+(_:_:)", expected: 0) {
                Benchmark.consume(Self.degrees + Self.degrees)
            }
        }

        @Test
        func `Angle subtract by hand`() {
            Self.record("-(_:_:)", expected: 0) {
                Benchmark.consume(Self.degrees - Self.degrees)
            }
        }

        @Test
        func `Tagged add by hand`() {
            Self.record("Tagged::Tagged.+(_:_:)", expected: 0) {
                Benchmark.consume(Self.degrees + Self.degrees)
                Benchmark.consume(Self.radians + Self.radians)
            }
        }

        @Test
        func `Tagged subtract by hand`() {
            Self.record("Tagged::Tagged.-(_:_:)", expected: 0) {
                Benchmark.consume(Self.degrees - Self.degrees)
                Benchmark.consume(Self.radians - Self.radians)
            }
        }

        @Test
        func `Tagged negation by hand`() {
            Self.record("Tagged::Tagged.prefix -(_:)", expected: 0) {
                Benchmark.consume(-Self.degrees)
            }
        }

        @Test
        func `Angle Sweep init by hand`() {
            Self.record("Angle.Sweep.init(start:amount:)", expected: 0) {
                do throws(Angle.Sweep<Double>.Error) { Benchmark.consume(try Angle.Sweep<Double>(start: Self.radians, amount: Self.radians)) } catch {}
            }
        }

        @Test
        func `Angle Sweep end by hand`() {
            Self.record("Angle.Sweep.end", expected: 0) {
                Benchmark.consume(Self.sweep.end)
            }
        }

        @Test
        func `Angle Sweep reversed by hand`() {
            Self.record("Angle.Sweep.reversed()", expected: 0) {
                do throws(Angle.Sweep<Double>.Error) { Benchmark.consume(try Self.sweep.reversed()) } catch {}
            }
        }

        @Test
        func `Angle Degree Full fraction by hand`() {
            Self.record("Angle.Degree.Full.fraction(_:)", expected: 14) {
                Benchmark.consume(Angle.Degree.Value<Double>.full.fraction(Self.quarter))
            }
        }

        @Test
        func `Angle Degree Right fraction by hand`() {
            Self.record("Angle.Degree.Right.fraction(_:)", expected: 18) {
                Benchmark.consume(Angle.Degree.Value<Double>.right.fraction(Self.quarter))
            }
        }

        @Test
        func `Angle Degree Straight fraction by hand`() {
            Self.record("Angle.Degree.Straight.fraction(_:)", expected: 14) {
                Benchmark.consume(Angle.Degree.Value<Double>.straight.fraction(Self.quarter))
            }
        }

        @Test
        func `Angle Radian Pi fraction by hand`() {
            Self.record("Angle.Radian.Pi.fraction(_:)", expected: 0) {
                let pi: Angle.Radian.Pi<Double> = Angle.Radian.Value<Double>.pi
                Benchmark.consume(pi.fraction(Self.quarter))
            }
        }

        @Test
        func `Angle Degree Full parts by hand`() {
            let full = Angle.Degree.Value<Double>.full
            Self.record("Angle.Degree.Full.full", expected: 0) { Benchmark.consume(full.full) }
            Self.record("Angle.Degree.Full.half", expected: 0) { Benchmark.consume(full.half) }
            Self.record("Angle.Degree.Full.third", expected: 0) { Benchmark.consume(full.third) }
            Self.record("Angle.Degree.Full.quarter", expected: 0) { Benchmark.consume(full.quarter) }
            Self.record("Angle.Degree.Full.sixth", expected: 0) { Benchmark.consume(full.sixth) }
        }

        @Test
        func `Angle Degree Right parts by hand`() {
            let right = Angle.Degree.Value<Double>.right
            Self.record("Angle.Degree.Right.full", expected: 0) { Benchmark.consume(right.full) }
            Self.record("Angle.Degree.Right.half", expected: 0) { Benchmark.consume(right.half) }
            Self.record("Angle.Degree.Right.third", expected: 0) { Benchmark.consume(right.third) }
            Self.record("Angle.Degree.Right.quarter", expected: 0) { Benchmark.consume(right.quarter) }
        }

        @Test
        func `Angle Degree Straight parts by hand`() {
            let straight = Angle.Degree.Value<Double>.straight
            Self.record("Angle.Degree.Straight.full", expected: 0) { Benchmark.consume(straight.full) }
            Self.record("Angle.Degree.Straight.half", expected: 0) { Benchmark.consume(straight.half) }
            Self.record("Angle.Degree.Straight.third", expected: 0) { Benchmark.consume(straight.third) }
            Self.record("Angle.Degree.Straight.quarter", expected: 0) {
                Benchmark.consume(straight.quarter)
            }
        }

        @Test
        func `Angle Radian Pi parts by hand`() {
            let pi: Angle.Radian.Pi<Double> = Angle.Radian.Value<Double>.pi
            Self.record("Angle.Radian.Pi.full", expected: 0) { Benchmark.consume(pi.full) }
            Self.record("Angle.Radian.Pi.half", expected: 0) { Benchmark.consume(pi.half) }
            Self.record("Angle.Radian.Pi.quarter", expected: 0) { Benchmark.consume(pi.quarter) }
            Self.record("Angle.Radian.Pi.third", expected: 0) { Benchmark.consume(pi.third) }
            Self.record("Angle.Radian.Pi.sixth", expected: 0) { Benchmark.consume(pi.sixth) }
            Self.record("Angle.Radian.Pi.two", expected: 0) { Benchmark.consume(pi.two) }
        }

        @Test
        func `Tagged degree constants by hand`() {
            typealias Degrees = Angle.Degree.Value<Double>
            Self.record("Tagged::Tagged.zero", expected: 0) { Benchmark.consume(Degrees.zero) }
            Self.record("Tagged::Tagged.right", expected: 0) { Benchmark.consume(Degrees.right) }
            Self.record("Tagged::Tagged.straight", expected: 0) { Benchmark.consume(Degrees.straight) }
            Self.record("Tagged::Tagged.full", expected: 0) { Benchmark.consume(Degrees.full) }
            Self.record("Tagged::Tagged.sixty", expected: 0) { Benchmark.consume(Degrees.sixty) }
            Self.record("Tagged::Tagged.thirty", expected: 0) { Benchmark.consume(Degrees.thirty) }
            Self.record("Tagged::Tagged.pi", expected: 0) {
                Benchmark.consume(Angle.Radian.Value<Double>.pi as Angle.Radian.Pi<Double>)
            }
        }

        @Test
        func `Tagged conversions by hand`() {
            Self.record("Tagged::Tagged.radians", expected: 0) { Benchmark.consume(Self.degrees.radians) }
            Self.record("Tagged::Tagged.degrees", expected: 0) { Benchmark.consume(Self.radians.degrees) }
            Self.record("Tagged::Tagged.normalized", expected: 0) {
                Benchmark.consume(Self.radians.normalized)
            }
            Self.record("Tagged::Tagged.normalized(_:)", expected: 0) {
                Benchmark.consume(Angle.Radian.Value<Double>.normalized(Self.radians))
            }
            Self.record("Tagged::Tagged.pi(over:)", expected: 0) {
                Benchmark.consume(Angle.Radian.Value<Double>.pi(over: 3))
            }
            Self.record("Tagged::Tagged.pi(times:)", expected: 0) {
                Benchmark.consume(Angle.Radian.Value<Double>.pi(times: 3))
            }
        }

        @Test
        func `Tagged trigonometry by hand`() {
            Self.record("Tagged::Tagged.sin", expected: 0) {
                Benchmark.consume(Self.radians.sin)
                Benchmark.consume(Self.degrees.sin)
            }
            Self.record("Tagged::Tagged.cos", expected: 0) {
                Benchmark.consume(Self.radians.cos)
                Benchmark.consume(Self.degrees.cos)
            }
            Self.record("Tagged::Tagged.tan", expected: 0) {
                Benchmark.consume(Self.radians.tan)
                Benchmark.consume(Self.degrees.tan)
            }
            Self.record("Tagged::Tagged.sin(of:)", expected: 0) {
                Benchmark.consume(Angle.Radian.Value<Double>.sin(of: Self.radians))
            }
            Self.record("Tagged::Tagged.cos(of:)", expected: 0) {
                Benchmark.consume(Angle.Radian.Value<Double>.cos(of: Self.radians))
            }
            Self.record("Tagged::Tagged.tan(of:)", expected: 0) {
                Benchmark.consume(Angle.Radian.Value<Double>.tan(of: Self.radians))
            }
            Self.record("Tagged::Tagged.asin(_:)", expected: 0) {
                Benchmark.consume(Angle.Radian.Value<Double>.asin(Self.ratio))
            }
            Self.record("Tagged::Tagged.acos(_:)", expected: 0) {
                Benchmark.consume(Angle.Radian.Value<Double>.acos(Self.ratio))
            }
            Self.record("Tagged::Tagged.atan(_:)", expected: 0) {
                Benchmark.consume(Angle.Radian.Value<Double>.atan(Self.ratio))
            }
        }

        @Test
        func `Angle Phase init by hand`() {
            Self.record("Angle.Phase.init(degrees:)", expected: 0) {
                Benchmark.consume(Angle.Phase(degrees: 270))
            }
        }
    }
#endif
