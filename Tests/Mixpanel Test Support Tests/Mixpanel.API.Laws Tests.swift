import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Mixpanel
import Mixpanel_Export
import Mixpanel_Ingestion
import Mixpanel_Query
import Mixpanel_Test_Support
import Testing

@Suite struct `Mixpanel.API.Laws Tests` {}

extension `Mixpanel.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Mixpanel.API.Call = .projects(.annotations(.tags(.list(.init(projectId: 7)))))
        let api = Mixpanel.API(sending: { request in
            guard request.target.reference == "/api/app/projects/7/annotations/tags" else {
                return HTTP.Router.Response(status: .notFound)
            }
            return HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: "[]"))
        })

        #expect(try Mixpanel.API.router.request(for: call).target.reference == "/api/app/projects/7/annotations/tags")
        #expect(try Mixpanel.API.Laws.reads(call))
        #expect(try await Mixpanel.Path(api).project(7).annotations.tags.list().isEmpty)
    }

    @Test
    func `the call of an export reads back through the router`() async throws {
        let export = Mixpanel.Export.Path(
            Mixpanel.Export.API(sending: { request in
                #expect(throws: Never.self) {
                    let read = try Mixpanel.Export.API.Laws.reads(Mixpanel.Export.API.router.call(for: request))
                    #expect(read)
                }
                return HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: ""))
            })
        )

        for try await _ in try await export.export.get(fromDate: "2016-01-01", toDate: "2016-01-07") {}
    }

    @Test
    func `the call of an ingestion reads back through the router`() async throws {
        let ingestion = Mixpanel.Ingestion.Path(
            Mixpanel.Ingestion.API(sending: { request in
                #expect(throws: Never.self) {
                    let read = try Mixpanel.Ingestion.API.Laws.reads(Mixpanel.Ingestion.API.router.call(for: request))
                    #expect(read)
                }
                return HTTP.Router.Response(
                    status: .ok,
                    headers: [],
                    content: [Byte](utf8: #"{"code":200,"num_records_imported":1,"status":"OK"}"#)
                )
            })
        )

        let reply = try await ingestion.import.merge(
            .init(strict: ._1),
            [.init(event: "$merge", properties: .init(distinctIds: ["a", "b"], token: "token"))]
        )

        #expect(reply.numRecordsImported == 1)
    }

    @Test
    func `the call of a query reads back through the router`() async throws {
        let query = Mixpanel.Query.Path(
            Mixpanel.Query.API(sending: { request in
                #expect(throws: Never.self) {
                    let read = try Mixpanel.Query.API.Laws.reads(Mixpanel.Query.API.router.call(for: request))
                    #expect(read)
                }
                return HTTP.Router.Response(
                    status: .ok,
                    headers: [],
                    content: [Byte](utf8: #"{"events":[],"type":"unique"}"#)
                )
            })
        )

        let reply = try await query.events.top.get(projectId: 1, type: .unique)

        #expect(reply.type == "unique")
    }
}
