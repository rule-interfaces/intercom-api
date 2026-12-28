#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Testing

    import Intercom_Types_1

    extension Allocations {
        @Test
        func `A choice read from its bytes`() {
            let coder = Intercom.Alternatives<Bool>(
                read: { _ throws(JSON.Error) in true },
                write: { _ throws(JSON.Error) in JSON.null }
            )
            let bytes = "true".utf8.map(Byte.init(bitPattern:))
            // The stream is read into a JSON value before the choice is made.
            Self.record("Intercom.Alternatives.parse(_:)", expected: 1) {
                do throws(JSON.Error) {
                    Benchmark.consume(try coder.parse(bytes.span))
                } catch {}
            }
        }
    }
#endif
