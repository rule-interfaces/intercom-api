public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuickReplyOption: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(text: String, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.text = text
            self.uuid = uuid
        }
    }
}
