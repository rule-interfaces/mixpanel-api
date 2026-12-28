#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Mixpanel_Ingestion_Types
    import Testing

    extension Allocations {
        private static func parsed(by coder: Mixpanel.Ingestion.Alternatives<String>, _ text: borrowing [Byte]) -> String? {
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
        func `A choice of Mixpanel.Ingestion is read from text`() {
            let coder = Mixpanel.Ingestion.Alternatives<String>(
                read: { _ throws(JSON.Error) in "read" },
                write: { _ throws(JSON.Error) in JSON.null }
            )
            let text = "null".utf8.map(Byte.init(bitPattern:))
            Self.record("Mixpanel.Ingestion.Alternatives.parse(_:)", expected: 0) {
                Benchmark.consume(Self.parsed(by: coder, text))
            }
        }
    }
#endif
