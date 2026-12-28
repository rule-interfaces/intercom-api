public import Intercom_Types_1

extension Intercom {
    @frozen public enum Region: Hashable, Sendable, CaseIterable {
        case unitedStates
        case europe
        case australia
    }
}
