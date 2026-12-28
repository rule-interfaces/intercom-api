public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Ecommerce {
    public struct ImportSource: Sendable {
        package let contract: IntercomContracts.API
        package let importSourceId: String
    }
}

extension Intercom.Path.Ecommerce {
    public func importSource(_ importSourceId: String) -> Intercom.Path.Ecommerce.ImportSource { .init(contract: contract, importSourceId: importSourceId) }
}

extension Intercom.Path.Ecommerce.ImportSource {
    public func catalog(
        catalog: HTTP.Body.Multipart.File? = nil,
        finalize: IntercomContracts2.Ecommerce.Connectors.Request.Catalog.Values.Finalize? = nil,
        importJobId: Int64? = nil,
        partNumber: Int64? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts2.Ecommerce.Connectors.Reply.CatalogReply {
        try await self.contract.ecommerce.connectors.catalog(
            importSourceId: self.importSourceId,
            IntercomContracts2.Ecommerce.Connectors.Request.Catalog(catalog: catalog, finalize: finalize, importJobId: importJobId, partNumber: partNumber)
        ).body
    }

    public func events(
        type: IntercomContracts2.Ecommerce.Connectors.Request.Events.TypeValue,
        occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        data: IntercomContracts2.Ecommerce.Connectors.Request.Events.Data
    ) async throws(Intercom.Failure) -> Intercom.EcommerceProductEventResponse {
        try await self.contract.ecommerce.connectors.events(importSourceId: self.importSourceId, IntercomContracts2.Ecommerce.Connectors.Request.Events(type: type, occurredAt: occurredAt, data: data))
    }

    public func catalogReply(
        catalog: HTTP.Body.Multipart.File? = nil,
        finalize: IntercomContracts2.Ecommerce.Connectors.Request.Catalog.Values.Finalize? = nil,
        importJobId: Int64? = nil,
        partNumber: Int64? = nil
    ) async throws(Intercom.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, IntercomContracts2.Ecommerce.Connectors.Reply.CatalogReply> {
        try await self.contract.ecommerce.connectors.catalog(
            importSourceId: self.importSourceId,
            IntercomContracts2.Ecommerce.Connectors.Request.Catalog(catalog: catalog, finalize: finalize, importJobId: importJobId, partNumber: partNumber)
        )
    }
}
