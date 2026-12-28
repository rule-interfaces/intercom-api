import Coder_Macros
public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var type: Swift.String?
        public var requestId: Swift.String?
        public var errors: [Intercom.Failure.Explanation.Detail]?

        public init(type: Swift.String? = nil, requestId: Swift.String? = nil, errors: [Intercom.Failure.Explanation.Detail]? = nil) {
            self.type = type
            self.requestId = requestId
            self.errors = errors
        }
    }
}
