#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Mixpanel_Types
    import Testing

    extension Allocations {
        private static func parsed(by coder: Mixpanel.Alternatives<String>, _ text: borrowing [Byte]) -> String? {
            let bytes = text.span
            var input = JSON.Span.Stream(bytes)
            do throws(JSON.Error) {
                return try coder.parse(&input)
            } catch {
                return nil
            }
        }
    }

    extension Allocations {
        @Test
        func `A choice of Mixpanel is read from text`() {
            let coder = Mixpanel.Alternatives<String>(
                read: { _ throws(JSON.Error) in "read" },
                write: { _ throws(JSON.Error) in JSON.null }
            )
            let text = "null".utf8.map(Byte.init(bitPattern:))
            Self.record("Mixpanel.Alternatives.parse(_:)", expected: 0) {
                Benchmark.consume(Self.parsed(by: coder, text))
            }
        }
    }
#endif
