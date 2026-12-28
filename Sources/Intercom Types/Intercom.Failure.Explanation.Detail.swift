import Coder_Macros
public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom.Failure.Explanation {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Detail: JSON.Coded, Hashable, Sendable {
        public var code: Swift.String?
        public var message: Swift.String?

        public init(code: Swift.String? = nil, message: Swift.String? = nil) {
            self.code = code
            self.message = message
        }
    }
}
