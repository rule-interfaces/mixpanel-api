import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Mixpanel
import Mixpanel_Export
import Mixpanel_Ingestion
import Mixpanel_Query
import Testing

@Suite struct `Mixpanel.API Tests` {}

extension `Mixpanel.API Tests` {
    static func bytes(_ text: Swift::String) -> [Byte] {
        text.utf8.map(Byte.init(bitPattern:))
    }

    static func answer(_ status: IETF.RFC.`9110`.Status, _ body: Swift::String) -> HTTP.Router.Response {
        HTTP.Router.Response(status: status, headers: [], content: bytes(body))
    }

    @Test
    func `the example of the top events of today is read through a call`() async throws {
        let body = #"{"events":[{"amount":2,"event":"funnel","percent_change":-0.35635745999582824}],"type":"unique"}"#
        let query = Mixpanel.Query.Path(Mixpanel.Query.API(sending: { _ in Self.answer(.ok, body) }))

        let reply = try await query.events.top.get(projectId: 1, type: .unique)

        #expect(reply.type == "unique")
        #expect(reply.events?.map(\.event) == ["funnel"])
        #expect(reply.events?.map(\.amount) == [2])
    }

    @Test
    func `the example of a page of profiles is read through a call`() async throws {
        let body = #"{"page":0,"page_size":1000,"results":[{"$distinct_id":4,"$properties":{"$email":"example@mixpanel.com"}}],"session_id":"1234567890-EXAMPL","status":"ok","total":1}"#
        let query = Mixpanel.Query.Path(Mixpanel.Query.API(sending: { _ in Self.answer(.ok, body) }))

        let reply = try await query.engage.query(.init(projectId: 1), .init())

        #expect(reply.pageSize == 1000)
        #expect(reply.sessionId == "1234567890-EXAMPL")
        #expect(reply.total == 1)
    }

    @Test
    func `the exported events are read a line at a time`() async throws {
        let lines = """
            {"event":"Signed up","properties":{"time":1602611311}}
            {"event":"Signed up","properties":{"time":1602787121}}

            """
        let export = Mixpanel.Export.Path(Mixpanel.Export.API(sending: { _ in Self.answer(.ok, lines) }))

        var events: [Swift::String] = []
        for try await line in try await export.export.get(fromDate: "2016-01-01", toDate: "2016-01-07") {
            events.append(line.event)
        }

        #expect(events == ["Signed up", "Signed up"])
    }

    @Test
    func `the merge of two ids is sent to the address of an import`() async throws {
        let ingestion = Mixpanel.Ingestion.Path(
            Mixpanel.Ingestion.API(sending: { request in
                guard request.target.reference == "/import?strict=1" else { return Self.answer(.notFound, "{}") }
                return Self.answer(.ok, #"{"code":200,"num_records_imported":1,"status":"OK"}"#)
            })
        )

        let reply = try await ingestion.import.merge(
            .init(strict: ._1),
            [.init(event: "$merge", properties: .init(distinctIds: ["a", "b"], token: "token"))]
        )

        #expect(reply.numRecordsImported == 1)
    }

    @Test(
        arguments: [
            (#"{"status":"error","error":"Unauthorized"}"#, "Unauthorized"),
            (#"{"code":400,"error":"some data points failed","status":"Bad Request"}"#, "some data points failed"),
            ("Bad Gateway", nil),
        ] as [(Swift::String, Swift::String?)]
    )
    func `a refusal gives Mixpanel's words`(body: Swift::String, reason: Swift::String?) async {
        let mixpanel = Mixpanel.Path(Mixpanel.API(sending: { _ in Self.answer(.badRequest, body) }))

        await #expect(throws: Mixpanel.Failure.refused(.badRequest, reason: reason)) {
            _ = try await mixpanel.project(1).annotations.tags.list()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Mixpanel.Failure.refused(.badRequest, reason: "no project")
        var response = HTTP.Router.Response(status: .ok)
        try Mixpanel.Failure.refusal.serialize(failure, into: &response)

        #expect(try Mixpanel.Failure.refusal.parse(&response) == failure)
    }
}
