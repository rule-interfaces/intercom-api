public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataConnectorExecutionResult: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var dataConnectorId: String?
        public var success: Bool?
        public var httpStatus: Int64?
        public var httpMethod: Intercom.DataConnectorExecutionResult.HttpMethod?
        public var errorType: Intercom.DataConnectorExecutionResult.ErrorType?
        public var errorMessage: String?
        public var executionTimeMs: Int64?
        public var sourceType: Intercom.DataConnectorExecutionResult.SourceType?
        public var sourceId: String?
        public var conversationId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var requestUrl: String?
        public var requestBody: String?
        public var responseBody: String?
        public var rawResponseBody: String?

        public init(
            type: String? = nil,
            id: String? = nil,
            dataConnectorId: String? = nil,
            success: Bool? = nil,
            httpStatus: Int64? = nil,
            httpMethod: Intercom.DataConnectorExecutionResult.HttpMethod? = nil,
            errorType: Intercom.DataConnectorExecutionResult.ErrorType? = nil,
            errorMessage: String? = nil,
            executionTimeMs: Int64? = nil,
            sourceType: Intercom.DataConnectorExecutionResult.SourceType? = nil,
            sourceId: String? = nil,
            conversationId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestUrl: String? = nil,
            requestBody: String? = nil,
            responseBody: String? = nil,
            rawResponseBody: String? = nil
        ) {
            self.type = type
            self.id = id
            self.dataConnectorId = dataConnectorId
            self.success = success
            self.httpStatus = httpStatus
            self.httpMethod = httpMethod
            self.errorType = errorType
            self.errorMessage = errorMessage
            self.executionTimeMs = executionTimeMs
            self.sourceType = sourceType
            self.sourceId = sourceId
            self.conversationId = conversationId
            self.createdAt = createdAt
            self.requestUrl = requestUrl
            self.requestBody = requestBody
            self.responseBody = responseBody
            self.rawResponseBody = rawResponseBody
        }
    }
}

extension Intercom.DataConnectorExecutionResult.HttpMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "get": .get
            case "post": .post
            case "put": .put
            case "delete": .delete
            case "patch": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "get"
        case .post: "post"
        case .put: "put"
        case .delete: "delete"
        case .patch: "patch"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorExecutionResult.ErrorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request_configuration_error": .requestConfigurationError
            case "faraday_error": .faradayError
            case "3rd_party_error": ._3RdPartyError
            case "response_mapping_error": .responseMappingError
            case "token_refresh_error": .tokenRefreshError
            case "fin_action_response_formatting_error": .finActionResponseFormattingError
            case "fin_action_identity_verification_error": .finActionIdentityVerificationError
            case "email_verification_error": .emailVerificationError
            case "non_fin_standalone_action_identity_verification_error": .nonFinStandaloneActionIdentityVerificationError
            case "request_validation_error": .requestValidationError
            case "client_side_action_error": .clientSideActionError
            case "code_block_transformation_error": .codeBlockTransformationError
            case "otp_preview_not_supported_error": .otpPreviewNotSupportedError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestConfigurationError: "request_configuration_error"
        case .faradayError: "faraday_error"
        case ._3RdPartyError: "3rd_party_error"
        case .responseMappingError: "response_mapping_error"
        case .tokenRefreshError: "token_refresh_error"
        case .finActionResponseFormattingError: "fin_action_response_formatting_error"
        case .finActionIdentityVerificationError: "fin_action_identity_verification_error"
        case .emailVerificationError: "email_verification_error"
        case .nonFinStandaloneActionIdentityVerificationError: "non_fin_standalone_action_identity_verification_error"
        case .requestValidationError: "request_validation_error"
        case .clientSideActionError: "client_side_action_error"
        case .codeBlockTransformationError: "code_block_transformation_error"
        case .otpPreviewNotSupportedError: "otp_preview_not_supported_error"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorExecutionResult.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_bot": .customBot
            case "inbound_custom_bot": .inboundCustomBot
            case "button_custom_bot": .buttonCustomBot
            case "answer": .answer
            case "workflow": .workflow
            case "saved_reply": .savedReply
            case "triggerable_custom_bot": .triggerableCustomBot
            case "inbox": .inbox
            case "fin": .fin
            case "synthetic_test": .syntheticTest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customBot: "custom_bot"
        case .inboundCustomBot: "inbound_custom_bot"
        case .buttonCustomBot: "button_custom_bot"
        case .answer: "answer"
        case .workflow: "workflow"
        case .savedReply: "saved_reply"
        case .triggerableCustomBot: "triggerable_custom_bot"
        case .inbox: "inbox"
        case .fin: "fin"
        case .syntheticTest: "synthetic_test"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorExecutionResult {
    public enum HttpMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension Intercom.DataConnectorExecutionResult {
    public enum ErrorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestConfigurationError
        case faradayError
        case _3RdPartyError
        case responseMappingError
        case tokenRefreshError
        case finActionResponseFormattingError
        case finActionIdentityVerificationError
        case emailVerificationError
        case nonFinStandaloneActionIdentityVerificationError
        case requestValidationError
        case clientSideActionError
        case codeBlockTransformationError
        case otpPreviewNotSupportedError
        case other(String)
    }
}

extension Intercom.DataConnectorExecutionResult {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customBot
        case inboundCustomBot
        case buttonCustomBot
        case answer
        case workflow
        case savedReply
        case triggerableCustomBot
        case inbox
        case fin
        case syntheticTest
        case other(String)
    }
}
