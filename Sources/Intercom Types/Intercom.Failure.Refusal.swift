import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
public import Intercom_Types_1
import JSON

extension Intercom.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Intercom.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Intercom.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Intercom.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Intercom.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Intercom.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        let first = explanation?.errors?.first
        return .refused(input.status, code: first?.code, reason: first?.message, request: explanation?.requestId)
    }

    public func serialize(_ output: Intercom.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason, let request) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil || request != nil else {
            buffer.content = nil
            return
        }
        let detail = code != nil || reason != nil ? [Intercom.Failure.Explanation.Detail(code: code, message: reason)] : nil
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Intercom.Failure.Explanation.coder.serialize(Intercom.Failure.Explanation(type: "error.list", requestId: request, errors: detail), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Intercom.Failure.Refusal: Swift.Equatable {}
extension Intercom.Failure.Refusal: Swift.Hashable {}
