import Byte
public import Coder
public import Deepgram_Types
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Deepgram.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Deepgram.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Deepgram.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Deepgram.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var code: String?
        var reason: String?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                let explanation = try Deepgram.Failure.Explanation.coder.parse(content.span)
                code = explanation.code
                reason = explanation.reason
            } catch {
                reason = String(validating: content.map(\.bitPattern), as: UTF8.self)
            }
        }
        input.content = nil
        return .refused(input.status, code: code, reason: reason)
    }

    public func serialize(_ output: Deepgram.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        let text: [Byte]
        do throws(JSON.Error) {
            text = try Deepgram.Failure.Explanation.coder.serialize(Deepgram.Failure.Explanation(name: code, msg: reason))
        } catch {
            throw .unprintable
        }
        buffer.content = text
    }
}

extension Deepgram.Failure.Refusal: Swift.Equatable {}
extension Deepgram.Failure.Refusal: Swift.Hashable {}
