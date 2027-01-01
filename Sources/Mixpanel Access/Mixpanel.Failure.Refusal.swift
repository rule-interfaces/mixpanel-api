import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Mixpanel.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Mixpanel.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Mixpanel.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Mixpanel.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Mixpanel.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Mixpanel.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, reason: explanation?.error)
    }

    public func serialize(_ output: Mixpanel.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard reason != nil else {
            buffer.content = nil
            return
        }
        let text: [Byte]
        do throws(JSON.Error) {
            text = try Mixpanel.Failure.Explanation.coder.serialize(Mixpanel.Failure.Explanation(error: reason))
        } catch {
            throw .unprintable
        }
        buffer.content = text
    }
}

extension Mixpanel.Failure.Refusal: Swift.Equatable {}
extension Mixpanel.Failure.Refusal: Swift.Hashable {}
