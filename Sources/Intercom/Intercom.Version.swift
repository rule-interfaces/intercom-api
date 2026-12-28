public import IETF_RFC_9110
public import Intercom_Types_1

extension Intercom {
    @frozen public struct Version: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Intercom.Version {
    public static var described: Self { .init(rawValue: "2.19") }

    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Intercom-Version") }
}
