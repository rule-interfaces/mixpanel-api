import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Mixpanel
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
            return HTTP.Router.Response(status: .ok, headers: [], content: "[]".utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Mixpanel.API.router.request(for: call).target.reference == "/api/app/projects/7/annotations/tags")
        #expect(try Mixpanel.API.Laws.reads(call))
        #expect(try await Mixpanel.Path(api).project(7).annotations.tags.list().isEmpty)
    }
}
