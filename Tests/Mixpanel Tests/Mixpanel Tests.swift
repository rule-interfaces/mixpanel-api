#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Mixpanel
    import Mixpanel_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Mixpanel Tests` {}

    extension `Mixpanel Tests` {
        @Test
        func `the client sends a whole request to the region's host, with a service account as Basic credentials`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .forbidden)
            }
            let client = try Mixpanel.client(
                at: Mixpanel.origin(of: .application(.europe)),
                account: .init(user: "user", secret: "secret"),
                over: network
            )
            let mixpanel = Mixpanel.Path(Mixpanel.API(over: client))
            await #expect(throws: Mixpanel.Failure.self) {
                _ = try await mixpanel.project(7).annotations.create(date: "2022-02-15 12:00:00", description: "launch")
            }

            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://eu.mixpanel.com/api/app/projects/7/annotations")
            #expect(request.headers[.authorization].map(\.text) == ["Basic dXNlcjpzZWNyZXQ="])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"date":"2022-02-15 12:00:00","description":"launch"}"#
            )
        }

        @Test
        func `a project secret is the user of Basic credentials without a password, and a token is a bearer`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .forbidden)
            }
            let origin = try Mixpanel.origin(of: .application(.us))
            let secret = try Mixpanel.client(at: origin, secret: "secret", over: network)
            let token = try Mixpanel.client(at: origin, token: "token", over: network)
            await #expect(throws: Mixpanel.Failure.self) {
                _ = try await Mixpanel.Path(Mixpanel.API(over: secret)).project(7).annotations.tags.list()
            }
            await #expect(throws: Mixpanel.Failure.self) {
                _ = try await Mixpanel.Path(Mixpanel.API(over: token)).project(7).annotations.tags.list()
            }

            let requests = asked.withLock { $0 }
            #expect(requests.map { $0.headers[.authorization].map(\.text) } == [["Basic c2VjcmV0Og=="], ["Bearer token"]])
        }

        @Test(
            arguments: [
                (.ingestion(.india), "https://api-in.mixpanel.com"),
                (.export(.us), "https://data.mixpanel.com"),
                (.application(.india), "https://in.mixpanel.com"),
            ] as [(Mixpanel.Service, Swift::String)]
        )
        func `each service has the address of its region`(service: Mixpanel.Service, address: Swift::String) throws {
            #expect(try Mixpanel.origin(of: service) == IETF.RFC.`3986`.URI(address))
        }
    }
#endif
