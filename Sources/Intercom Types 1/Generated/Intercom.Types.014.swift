public import Coder
public import IETF_RFC_3986
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinAgentAttachment: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.FinAgentAttachment.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: String?
        public var contentType: String?
        public var data: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            type: Intercom.FinAgentAttachment.TypeValue,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: String? = nil,
            contentType: String? = nil,
            data: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.type = type
            self.url = url
            self.name = name
            self.contentType = contentType
            self.data = data
        }
    }
}

extension Intercom.FinAgentAttachment.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "url": .url
            case "file": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "url"
        case .file: "file"
        case .other(let value): value
        }
    }
}

extension Intercom.FinAgentAttachment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case file
        case other(String)
    }
}
