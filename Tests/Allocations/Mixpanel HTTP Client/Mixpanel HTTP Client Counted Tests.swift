#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Mixpanel_Access
    import Mixpanel_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origins`() {
            Self.record("Mixpanel.origin(of:)", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Mixpanel.origin(of: .application(.us)))
                } catch {}
            }
        }

        @Test
        func `Clients with credentials`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://mixpanel.com")
            let account = Mixpanel.Account(user: "user", secret: "secret")
            let secret: Mixpanel.Secret = "secret"
            let token: Mixpanel.OAuth.Token = "token"
            Self.record("Mixpanel.client(at:account:over:)", expected: 13) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Mixpanel.client(at: origin, account: account, over: network))
                } catch {}
            }
            Self.record("Mixpanel.client(at:secret:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Mixpanel.client(at: origin, secret: secret, over: network))
                } catch {}
            }
            Self.record("Mixpanel.client(at:token:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Mixpanel.client(at: origin, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
