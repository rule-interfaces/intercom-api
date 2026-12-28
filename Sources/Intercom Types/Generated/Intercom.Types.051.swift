public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactSocialProfiles: Hashable, Sendable, JSON.Coded {
        public var data: [Intercom.SocialProfile]?

        public init(data: [Intercom.SocialProfile]? = nil) {
            self.data = data
        }
    }
}
