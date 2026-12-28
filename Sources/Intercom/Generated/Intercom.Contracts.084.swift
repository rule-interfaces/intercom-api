public import Form
public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Content {
    public struct Search: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Content {
    public var search: Intercom.Path.Content.Search { .init(contract: contract) }
}

extension Intercom.Path.Content.Search {
    public func list(
        query: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        states: Intercom.Joined<IntercomContracts2.Content.Search.Request.ListQuery.States>? = nil,
        locales: Intercom.Joined<String>? = nil,
        tagIds: Intercom.Joined<Int64>? = nil,
        tagOperator: IntercomContracts2.Content.Search.Request.ListQuery.TagOperator? = nil,
        anyTagIds: Intercom.Joined<Int64>? = nil,
        folderIds: Intercom.Joined<Int64>? = nil,
        folderEntityType: String? = nil,
        contentTypes: Intercom.Joined<IntercomContracts2.Content.Search.Request.ListQuery.ContentTypes>? = nil,
        copilotState: IntercomContracts2.Content.Search.Request.ListQuery.CopilotState? = nil,
        finServiceState: IntercomContracts2.Content.Search.Request.ListQuery.FinServiceState? = nil,
        finSalesState: IntercomContracts2.Content.Search.Request.ListQuery.FinSalesState? = nil,
        createdByIds: Intercom.Joined<Int64>? = nil,
        lastUpdatedByIds: Intercom.Joined<Int64>? = nil,
        createdAtAfter: Int64? = nil,
        createdAtBefore: Int64? = nil,
        updatedAtAfter: Int64? = nil,
        updatedAtBefore: Int64? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContentSearchResponse {
        try await self.contract.content.search.list(
            IntercomContracts2.Content.Search.Request.ListQuery(
                query: query,
                page: page,
                perPage: perPage,
                states: states,
                locales: locales,
                tagIds: tagIds,
                tagOperator: tagOperator,
                anyTagIds: anyTagIds,
                folderIds: folderIds,
                folderEntityType: folderEntityType,
                contentTypes: contentTypes,
                copilotState: copilotState,
                finServiceState: finServiceState,
                finSalesState: finSalesState,
                createdByIds: createdByIds,
                lastUpdatedByIds: lastUpdatedByIds,
                createdAtAfter: createdAtAfter,
                createdAtBefore: createdAtBefore,
                updatedAtAfter: updatedAtAfter,
                updatedAtBefore: updatedAtBefore
            )
        )
    }
}
