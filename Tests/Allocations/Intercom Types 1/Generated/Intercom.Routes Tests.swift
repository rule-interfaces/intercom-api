#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import Intercom_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Intercom.Indirect.init(_:)", expected: 1) { Benchmark.consume(Intercom.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Intercom.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Intercom.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            Self.record("Intercom.Joined.Fields.shape", expected: 2) { Benchmark.consume(Intercom.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Intercom.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Intercom.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Intercom.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Intercom.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Intercom.Joined<Swift.Int64> = [1, 2]
                Self.record("Intercom.Joined.Fields.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try Intercom.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {} }
            }
        }
    }
#endif
