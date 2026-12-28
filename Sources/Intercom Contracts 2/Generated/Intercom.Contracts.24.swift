public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts2.DataConnectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExecutionResults: ExecutionResults.Interface, Sendable {
        public protocol Interface {
            func get(
                dataConnectorId: String,
                _ query: IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery
            ) async throws(Intercom.Failure) -> Intercom.DataConnectorExecutionResultList
            func get(dataConnectorId: String, id: String) async throws(Intercom.Failure) -> Intercom.DataConnectorExecutionResult
        }
    }
}

extension IntercomContracts2.DataConnectors.ExecutionResults: HTTP.Interface {}

extension IntercomContracts2.DataConnectors.ExecutionResults.GetDataConnectorIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "data_connectors"
        \.dataConnectorId
        "execution_results"
        HTTP.Query.form(IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.self)
    }
}

extension IntercomContracts2.DataConnectors.ExecutionResults.GetDataConnectorIdId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "data_connectors"
        \.dataConnectorId
        "execution_results"
        \.id
    }
}

extension IntercomContracts2.DataConnectors.ExecutionResults {
    public enum Request {}
}

extension IntercomContracts2.DataConnectors.ExecutionResults.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDataConnectorIdQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var startingAfter: String?
        public var success: IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.Success?
        public var errorType: IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.ErrorType?
        public var startTs: Int64?
        public var endTs: Int64?
        public var includeBodies: IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.IncludeBodies?

        public init(
            perPage: Int64? = nil,
            startingAfter: String? = nil,
            success: IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.Success? = nil,
            errorType: IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.ErrorType? = nil,
            startTs: Int64? = nil,
            endTs: Int64? = nil,
            includeBodies: IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.IncludeBodies? = nil
        ) {
            self.perPage = perPage
            self.startingAfter = startingAfter
            self.success = success
            self.errorType = errorType
            self.startTs = startTs
            self.endTs = endTs
            self.includeBodies = includeBodies
        }
    }
}

extension IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.Success {
    public var description: String { rawValue }
}

extension IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.ErrorType {
    public var description: String { rawValue }
}

extension IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.IncludeBodies {
    public var description: String { rawValue }
}

extension IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery {
    public enum Success: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery {
    public enum ErrorType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case requestConfigurationError = "request_configuration_error"
        case faradayError = "faraday_error"
        case _3RdPartyError = "3rd_party_error"
        case responseMappingError = "response_mapping_error"
        case tokenRefreshError = "token_refresh_error"
        case finActionResponseFormattingError = "fin_action_response_formatting_error"
        case finActionIdentityVerificationError = "fin_action_identity_verification_error"
        case emailVerificationError = "email_verification_error"
        case nonFinStandaloneActionIdentityVerificationError = "non_fin_standalone_action_identity_verification_error"
        case requestValidationError = "request_validation_error"
        case clientSideActionError = "client_side_action_error"
        case codeBlockTransformationError = "code_block_transformation_error"
        case otpPreviewNotSupportedError = "otp_preview_not_supported_error"
    }
}

extension IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery {
    public enum IncludeBodies: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}
