public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationPartMetadata: Hashable, Sendable, JSON.Coded {
        public var quickReplyOptions: [Intercom.ConversationPartMetadata.QuickReplyOptions]?
        public var quickReplyOptionUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(quickReplyOptions: [Intercom.ConversationPartMetadata.QuickReplyOptions]? = nil, quickReplyOptionUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.quickReplyOptions = quickReplyOptions
            self.quickReplyOptionUuid = quickReplyOptionUuid
        }
    }
}

extension Intercom.ConversationPartMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuickReplyOptions: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var translations: JSON?

        public init(text: String, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, translations: JSON? = nil) {
            self.text = text
            self.uuid = uuid
            self.translations = translations
        }
    }
}
