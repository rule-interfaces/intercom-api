public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ai: Ai.Interface, Sendable {
        public protocol Interface {
            var apiTemplateSources: IntercomContracts1.Ai.ApiTemplateSources { get }
            var contentImportSources: IntercomContracts1.Ai.ContentImportSources { get }
            var externalPages: IntercomContracts1.Ai.ExternalPages { get }
        }
    }
}

extension IntercomContracts1.Ai: HTTP.Interface {}
