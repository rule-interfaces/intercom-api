# intercom-api

An unofficial interface for the Intercom API. Not affiliated with or endorsed by Intercom.

The whole Intercom REST API as a Swift client, generated from Intercom's own OpenAPI description

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/intercom-api", branch: "main")`
- `.product(name: "Intercom", package: "intercom-api")`
- `.product(name: "Intercom HTTP Client", package: "intercom-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Intercom Test Support", package: "intercom-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Intercom` (library)
- `Intercom HTTP Client` (library)
- `Intercom Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `IntercomContracts1.Admins`

- `get(_:)`: `GET /admins`
- `get(adminId:)`: `GET /admins/{adminId}`

### `IntercomContracts1.Admins.ActivityLogEventTypes`

- `get()`: `GET /admins/activity_log_event_types`

### `IntercomContracts1.Admins.ActivityLogs`

- `get(_:)`: `GET /admins/activity_logs`

### `IntercomContracts1.Admins.ActivityLogs.Search`

- `create(_:)`: `POST /admins/activity_logs/search`

### `IntercomContracts1.Admins.Away`

- `update(adminId:_:)`: `PUT /admins/{adminId}/away`

### `IntercomContracts1.Admins.FindByEmail`

- `get(_:)`: `GET /admins/find_by_email`

### `IntercomContracts1.Admins.Remove`

- `delete(_:)`: `DELETE /admins/remove`

### `IntercomContracts1.Ai.ApiTemplateSources`

- `create(_:)`: `POST /ai/api_template_sources`
- `get(id:)`: `GET /ai/api_template_sources/{id}`
- `update(id:_:)`: `PUT /ai/api_template_sources/{id}`
- `sync(id:)`: `POST /ai/api_template_sources/{id}/sync`

### `IntercomContracts1.Ai.ContentImportSources`

- `list(_:)`: `GET /ai/content_import_sources`
- `create(_:)`: `POST /ai/content_import_sources`
- `get(sourceId:)`: `GET /ai/content_import_sources/{sourceId}`
- `update(sourceId:_:)`: `PUT /ai/content_import_sources/{sourceId}`
- `delete(sourceId:)`: `DELETE /ai/content_import_sources/{sourceId}`

### `IntercomContracts1.Ai.ExternalPages`

- `list(_:)`: `GET /ai/external_pages`
- `create(_:)`: `POST /ai/external_pages`
- `get(externalPageId:)`: `GET /ai/external_pages/{externalPageId}`
- `update(externalPageId:_:)`: `PUT /ai/external_pages/{externalPageId}`
- `delete(externalPageId:)`: `DELETE /ai/external_pages/{externalPageId}`

### `IntercomContracts1.Ai.ExternalPages.Tags`

- `create(externalPageId:_:)`: `POST /ai/external_pages/{externalPageId}/tags`
- `delete(externalPageId:id:)`: `DELETE /ai/external_pages/{externalPageId}/tags/{id}`

### `IntercomContracts1.Articles`

- `list(_:)`: `GET /articles`
- `create(_:)`: `POST /articles`
- `get(articleId:)`: `GET /articles/{articleId}`
- `update(articleId:_:)`: `PUT /articles/{articleId}`
- `delete(articleId:)`: `DELETE /articles/{articleId}`

### `IntercomContracts1.Articles.Draft`

- `get(articleId:)`: `GET /articles/{articleId}/draft`
- `replace(articleId:_:)`: `PUT /articles/{articleId}/draft`

### `IntercomContracts1.Articles.Draft.Publish`

- `create(articleId:_:)`: `POST /articles/{articleId}/draft/publish`

### `IntercomContracts1.Articles.Search`

- `get(_:)`: `GET /articles/search`

### `IntercomContracts1.Articles.Tags`

- `create(articleId:_:)`: `POST /articles/{articleId}/tags`
- `delete(articleId:id:)`: `DELETE /articles/{articleId}/tags/{id}`

### `IntercomContracts1.Articles.Versions`

- `list(articleId:_:)`: `GET /articles/{articleId}/versions`
- `get(articleId:id:_:)`: `GET /articles/{articleId}/versions/{id}`

### `IntercomContracts1.Audiences`

- `list(_:)`: `GET /audiences`
- `create(_:)`: `POST /audiences`
- `get(id:)`: `GET /audiences/{id}`
- `update(id:_:)`: `PUT /audiences/{id}`
- `delete(id:)`: `DELETE /audiences/{id}`

### `IntercomContracts1.AwayStatusReasons`

- `get()`: `GET /away_status_reasons`

### `IntercomContracts1.Companies`

- `get(_:)`: `GET /companies`
- `create(_:)`: `POST /companies`
- `get(companyId:_:)`: `GET /companies/{companyId}`
- `update(companyId:_:)`: `PUT /companies/{companyId}`
- `delete(companyId:)`: `DELETE /companies/{companyId}`

### `IntercomContracts1.Companies.Bulk`

- `create(_:)`: `POST /companies/bulk`
- `update(_:)`: `PUT /companies/bulk`
- `get(id:)`: `GET /companies/bulk/{id}`

### `IntercomContracts1.Companies.Bulk.Delete`

- `create(_:)`: `POST /companies/bulk/delete`

### `IntercomContracts1.Companies.Contacts`

- `list(companyId:_:)`: `GET /companies/{companyId}/contacts`

### `IntercomContracts1.Companies.List`

- `create(_:)`: `POST /companies/list`

### `IntercomContracts1.Companies.Notes`

- `list(companyId:_:)`: `GET /companies/{companyId}/notes`
- `create(companyId:_:)`: `POST /companies/{companyId}/notes`

### `IntercomContracts1.Companies.Scroll`

- `list(_:)`: `GET /companies/scroll`

### `IntercomContracts1.Companies.Search`

- `create(_:)`: `POST /companies/search`

### `IntercomContracts1.Companies.Segments`

- `get(companyId:)`: `GET /companies/{companyId}/segments`

### `IntercomContracts1.Contacts`

- `get(contactId:_:)`: `GET /contacts/{contactId}`
- `update(contactId:_:_:)`: `PUT /contacts/{contactId}`
- `delete(contactId:)`: `DELETE /contacts/{contactId}`
- `list(_:)`: `GET /contacts`
- `create(_:)`: `POST /contacts`
- `archive(contactId:)`: `POST /contacts/{contactId}/archive`
- `unarchive(contactId:)`: `POST /contacts/{contactId}/unarchive`
- `block(contactId:)`: `POST /contacts/{contactId}/block`

### `IntercomContracts1.Contacts.Activities`

- `get(_:)`: `GET /contacts/activities`

### `IntercomContracts1.Contacts.Banners`

- `get(contactId:)`: `GET /contacts/{contactId}/banners`
- `dismiss(contactId:viewId:)`: `POST /contacts/{contactId}/banners/{viewId}/dismiss`

### `IntercomContracts1.Contacts.Bulk`

- `create(_:)`: `POST /contacts/bulk`
- `update(_:)`: `PUT /contacts/bulk`
- `get(id:)`: `GET /contacts/bulk/{id}`

### `IntercomContracts1.Contacts.Bulk.Delete`

- `create(_:)`: `POST /contacts/bulk/delete`

### `IntercomContracts1.Contacts.Companies`

- `list(contactId:_:)`: `GET /contacts/{contactId}/companies`
- `create(contactId:_:)`: `POST /contacts/{contactId}/companies`
- `delete(contactId:companyId:)`: `DELETE /contacts/{contactId}/companies/{companyId}`

### `IntercomContracts1.Contacts.Deleted`

- `list(_:)`: `GET /contacts/deleted`

### `IntercomContracts1.Contacts.FindByExternalId`

- `get(externalId:_:)`: `GET /contacts/find_by_external_id/{externalId}`

### `IntercomContracts1.Contacts.GrantedCompanies`

- `list(contactId:_:)`: `GET /contacts/{contactId}/granted_companies`
- `replace(contactId:_:)`: `PUT /contacts/{contactId}/granted_companies`
- `delete(contactId:companyId:)`: `DELETE /contacts/{contactId}/granted_companies/{companyId}`

### `IntercomContracts1.Contacts.Merge`

- `create(_:_:)`: `POST /contacts/merge`

### `IntercomContracts1.Contacts.Merge.Preview`

- `create(_:)`: `POST /contacts/merge/preview`

### `IntercomContracts1.Contacts.MergeHistories`

- `list(contactId:_:)`: `GET /contacts/{contactId}/merge_histories`

### `IntercomContracts1.Contacts.Notes`

- `list(contactId:_:)`: `GET /contacts/{contactId}/notes`
- `create(contactId:_:)`: `POST /contacts/{contactId}/notes`

### `IntercomContracts1.Contacts.Search`

- `create(_:_:)`: `POST /contacts/search`

### `IntercomContracts1.Contacts.Segments`

- `get(contactId:)`: `GET /contacts/{contactId}/segments`

### `IntercomContracts1.Contacts.Subscriptions`

- `get(contactId:)`: `GET /contacts/{contactId}/subscriptions`
- `create(contactId:_:)`: `POST /contacts/{contactId}/subscriptions`
- `delete(contactId:subscriptionId:)`: `DELETE /contacts/{contactId}/subscriptions/{subscriptionId}`

### `IntercomContracts1.Contacts.Tags`

- `get(contactId:)`: `GET /contacts/{contactId}/tags`
- `create(contactId:_:)`: `POST /contacts/{contactId}/tags`
- `delete(contactId:tagId:)`: `DELETE /contacts/{contactId}/tags/{tagId}`

### `IntercomContracts1.Download.Content.Data`

- `get(jobIdentifier:)`: `GET /download/content/data/{jobIdentifier}`

### `IntercomContracts1.Download.ReportingData`

- `get(jobIdentifier:)`: `GET /download/reporting_data/{jobIdentifier}`

### `IntercomContracts1.Export.Cancel`

- `create(jobIdentifier:)`: `POST /export/cancel/{jobIdentifier}`

### `IntercomContracts1.Export.Content.Data`

- `create(_:)`: `POST /export/content/data`
- `get(jobIdentifier:)`: `GET /export/content/data/{jobIdentifier}`

### `IntercomContracts1.Export.ReportingData`

- `get(jobIdentifier:)`: `GET /export/reporting_data/{jobIdentifier}`

### `IntercomContracts1.Export.ReportingData.Enqueue`

- `create(_:)`: `POST /export/reporting_data/enqueue`

### `IntercomContracts1.Export.ReportingData.GetDatasets`

- `get()`: `GET /export/reporting_data/get_datasets`

### `IntercomContracts1.Export.Workflows`

- `get(id:)`: `GET /export/workflows/{id}`

### `IntercomContracts1.Fin.Ask`

- `create(_:)`: `POST /fin/ask`

### `IntercomContracts1.Fin.Capabilities`

- `create(_:)`: `POST /fin/capabilities`

### `IntercomContracts1.Fin.Csat`

- `create(_:)`: `POST /fin/csat`

### `IntercomContracts1.Fin.Escalate`

- `create(_:)`: `POST /fin/escalate`

### `IntercomContracts1.Fin.Procedures`

- `run(procedureId:_:)`: `POST /fin/procedures/{procedureId}/run`

### `IntercomContracts1.Fin.Reply`

- `create(_:)`: `POST /fin/reply`

### `IntercomContracts1.Fin.Start`

- `create(_:)`: `POST /fin/start`

### `IntercomContracts1.Folders`

- `list(_:)`: `GET /folders`
- `create(_:)`: `POST /folders`
- `get(id:)`: `GET /folders/{id}`
- `update(id:_:)`: `PUT /folders/{id}`
- `delete(id:)`: `DELETE /folders/{id}`

### `IntercomContracts1.HelpCenter.Collections`

- `list(_:)`: `GET /help_center/collections`
- `create(_:)`: `POST /help_center/collections`
- `get(collectionId:)`: `GET /help_center/collections/{collectionId}`
- `update(collectionId:_:)`: `PUT /help_center/collections/{collectionId}`
- `delete(collectionId:)`: `DELETE /help_center/collections/{collectionId}`

### `IntercomContracts1.HelpCenter.HelpCenters`

- `get(helpCenterId:)`: `GET /help_center/help_centers/{helpCenterId}`
- `get()`: `GET /help_center/help_centers`

### `IntercomContracts1.HelpCenter.HelpCenters.Redirects`

- `list(helpCenterId:_:)`: `GET /help_center/help_centers/{helpCenterId}/redirects`
- `create(helpCenterId:_:)`: `POST /help_center/help_centers/{helpCenterId}/redirects`
- `get(helpCenterId:id:)`: `GET /help_center/help_centers/{helpCenterId}/redirects/{id}`
- `delete(helpCenterId:id:)`: `DELETE /help_center/help_centers/{helpCenterId}/redirects/{id}`

### `IntercomContracts1.InternalArticles`

- `list(_:)`: `GET /internal_articles`
- `create(_:)`: `POST /internal_articles`
- `get(internalArticleId:)`: `GET /internal_articles/{internalArticleId}`
- `update(internalArticleId:_:)`: `PUT /internal_articles/{internalArticleId}`
- `delete(internalArticleId:)`: `DELETE /internal_articles/{internalArticleId}`

### `IntercomContracts1.InternalArticles.Search`

- `list(_:)`: `GET /internal_articles/search`

### `IntercomContracts1.InternalArticles.Tags`

- `create(internalArticleId:_:)`: `POST /internal_articles/{internalArticleId}/tags`
- `delete(internalArticleId:id:_:)`: `DELETE /internal_articles/{internalArticleId}/tags/{id}`

### `IntercomContracts1.IpAllowlist`

- `get()`: `GET /ip_allowlist`
- `update(_:)`: `PUT /ip_allowlist`

### `IntercomContracts1.Macros`

- `get(id:)`: `GET /macros/{id}`
- `get(_:)`: `GET /macros`

### `IntercomContracts1.Me`

- `get()`: `GET /me`

### `IntercomContracts1.OfficeHoursSchedules`

- `get()`: `GET /office_hours_schedules`
- `create(_:)`: `POST /office_hours_schedules`
- `get(officeHoursScheduleId:)`: `GET /office_hours_schedules/{officeHoursScheduleId}`
- `update(officeHoursScheduleId:_:)`: `PUT /office_hours_schedules/{officeHoursScheduleId}`
- `delete(officeHoursScheduleId:)`: `DELETE /office_hours_schedules/{officeHoursScheduleId}`

### `IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions`

- `get(officeHoursScheduleId:id:)`: `GET /office_hours_schedules/{officeHoursScheduleId}/office_hours_exceptions/{id}`
- `update(officeHoursScheduleId:id:_:)`: `PUT /office_hours_schedules/{officeHoursScheduleId}/office_hours_exceptions/{id}`
- `delete(officeHoursScheduleId:id:)`: `DELETE /office_hours_schedules/{officeHoursScheduleId}/office_hours_exceptions/{id}`
- `get(officeHoursScheduleId:)`: `GET /office_hours_schedules/{officeHoursScheduleId}/office_hours_exceptions`
- `create(officeHoursScheduleId:_:)`: `POST /office_hours_schedules/{officeHoursScheduleId}/office_hours_exceptions`

### `IntercomContracts1.Procedures`

- `proactiveTrigger(procedureId:_:)`: `POST /procedures/{procedureId}/proactive_trigger`

### `IntercomContracts2.AuthTokens`

- `get(_:)`: `GET /auth_tokens`
- `create(_:)`: `POST /auth_tokens`
- `get(id:)`: `GET /auth_tokens/{id}`
- `update(id:_:)`: `PATCH /auth_tokens/{id}`

### `IntercomContracts2.Brands`

- `get()`: `GET /brands`
- `get(id:)`: `GET /brands/{id}`

### `IntercomContracts2.Calls`

- `list(_:)`: `GET /calls`
- `get(callId:)`: `GET /calls/{callId}`

### `IntercomContracts2.Calls.Recording`

- `get(callId:)`: `GET /calls/{callId}/recording`
- `delete(callId:_:)`: `DELETE /calls/{callId}/recording`

### `IntercomContracts2.Calls.Search`

- `create(_:)`: `POST /calls/search`

### `IntercomContracts2.Calls.Transcript`

- `list(callId:)`: `GET /calls/{callId}/transcript`

### `IntercomContracts2.Content.BulkActions`

- `create(_:)`: `POST /content/bulk_actions`

### `IntercomContracts2.Content.Search`

- `list(_:)`: `GET /content/search`

### `IntercomContracts2.ContentSnippets`

- `list(_:)`: `GET /content_snippets`
- `create(_:)`: `POST /content_snippets`
- `get(contentSnippetId:)`: `GET /content_snippets/{contentSnippetId}`
- `update(contentSnippetId:_:)`: `PUT /content_snippets/{contentSnippetId}`
- `delete(contentSnippetId:)`: `DELETE /content_snippets/{contentSnippetId}`

### `IntercomContracts2.ContentSnippets.Tags`

- `create(contentSnippetId:_:)`: `POST /content_snippets/{contentSnippetId}/tags`
- `delete(contentSnippetId:id:_:)`: `DELETE /content_snippets/{contentSnippetId}/tags/{id}`

### `IntercomContracts2.Conversations`

- `list(_:)`: `GET /conversations`
- `create(_:)`: `POST /conversations`
- `get(conversationId:_:)`: `GET /conversations/{conversationId}`
- `update(conversationId:_:_:)`: `PUT /conversations/{conversationId}`
- `delete(conversationId:_:)`: `DELETE /conversations/{conversationId}`
- `reply(conversationId:_:)`: `POST /conversations/{conversationId}/reply`
- `manage(conversationId:_:)`: `POST /conversations/{conversationId}/parts`
- `rating(conversationId:_:)`: `POST /conversations/{conversationId}/rating`
- `convert(conversationId:_:)`: `POST /conversations/{conversationId}/convert`
- `merge(conversationId:_:)`: `POST /conversations/{conversationId}/merge`

### `IntercomContracts2.Conversations.Attributes`

- `get(_:)`: `GET /conversations/attributes`
- `create(_:)`: `POST /conversations/attributes`
- `get(id:)`: `GET /conversations/attributes/{id}`
- `update(id:_:)`: `PUT /conversations/attributes/{id}`
- `delete(id:)`: `DELETE /conversations/attributes/{id}`

### `IntercomContracts2.Conversations.Attributes.Options`

- `create(id:_:)`: `POST /conversations/attributes/{id}/options`
- `update(id:optionId:_:)`: `PUT /conversations/attributes/{id}/options/{optionId}`
- `delete(id:optionId:)`: `DELETE /conversations/attributes/{id}/options/{optionId}`

### `IntercomContracts2.Conversations.Customers`

- `create(conversationId:_:)`: `POST /conversations/{conversationId}/customers`
- `delete(conversationId:contactId:_:)`: `DELETE /conversations/{conversationId}/customers/{contactId}`

### `IntercomContracts2.Conversations.Deleted`

- `list(_:)`: `GET /conversations/deleted`

### `IntercomContracts2.Conversations.HandlingEvents`

- `get(conversationId:)`: `GET /conversations/{conversationId}/handling_events`

### `IntercomContracts2.Conversations.HitlEvents`

- `get(conversationId:)`: `GET /conversations/{conversationId}/hitl_events`

### `IntercomContracts2.Conversations.Redact`

- `create(_:)`: `POST /conversations/redact`

### `IntercomContracts2.Conversations.Search`

- `create(_:_:)`: `POST /conversations/search`

### `IntercomContracts2.Conversations.SideConversations`

- `list(conversationId:_:)`: `GET /conversations/{conversationId}/side_conversations`

### `IntercomContracts2.Conversations.Stream.Token`

- `create(_:)`: `POST /conversations/stream/token`
- `delete(_:)`: `DELETE /conversations/stream/token`

### `IntercomContracts2.Conversations.Tags`

- `create(conversationId:_:)`: `POST /conversations/{conversationId}/tags`
- `delete(conversationId:tagId:_:)`: `DELETE /conversations/{conversationId}/tags/{tagId}`

### `IntercomContracts2.Conversations.TeamHandlingSegments`

- `get(conversationId:)`: `GET /conversations/{conversationId}/team_handling_segments`

### `IntercomContracts2.CustomObjectInstances`

- `get(customObjectTypeIdentifier:_:)`: `GET /custom_object_instances/{customObjectTypeIdentifier}`
- `create(customObjectTypeIdentifier:_:)`: `POST /custom_object_instances/{customObjectTypeIdentifier}`
- `delete(customObjectTypeIdentifier:_:)`: `DELETE /custom_object_instances/{customObjectTypeIdentifier}`
- `get(customObjectTypeIdentifier:customObjectInstanceId:)`: `GET /custom_object_instances/{customObjectTypeIdentifier}/{customObjectInstanceId}`
- `delete(customObjectTypeIdentifier:customObjectInstanceId:)`: `DELETE /custom_object_instances/{customObjectTypeIdentifier}/{customObjectInstanceId}`

### `IntercomContracts2.DataAttributes`

- `get(_:)`: `GET /data_attributes`
- `create(_:)`: `POST /data_attributes`
- `update(dataAttributeId:_:)`: `PUT /data_attributes/{dataAttributeId}`

### `IntercomContracts2.DataConnectors`

- `get(_:)`: `GET /data_connectors`
- `create(_:)`: `POST /data_connectors`
- `get(dataConnectorId:_:)`: `GET /data_connectors/{dataConnectorId}`
- `update(dataConnectorId:_:)`: `PATCH /data_connectors/{dataConnectorId}`
- `delete(dataConnectorId:)`: `DELETE /data_connectors/{dataConnectorId}`

### `IntercomContracts2.DataConnectors.ExecutionResults`

- `get(dataConnectorId:_:)`: `GET /data_connectors/{dataConnectorId}/execution_results`
- `get(dataConnectorId:id:)`: `GET /data_connectors/{dataConnectorId}/execution_results/{id}`

### `IntercomContracts2.DataConnectors.Versions`

- `get(dataConnectorId:_:)`: `GET /data_connectors/{dataConnectorId}/versions`
- `get(dataConnectorId:versionId:)`: `GET /data_connectors/{dataConnectorId}/versions/{versionId}`
- `update(dataConnectorId:versionId:_:)`: `PATCH /data_connectors/{dataConnectorId}/versions/{versionId}`

### `IntercomContracts2.DynamicContents`

- `list(_:)`: `GET /dynamic_contents`
- `create(_:)`: `POST /dynamic_contents`
- `get(id:)`: `GET /dynamic_contents/{id}`
- `update(id:_:)`: `PUT /dynamic_contents/{id}`
- `delete(id:)`: `DELETE /dynamic_contents/{id}`

### `IntercomContracts2.Ecommerce.Connectors`

- `catalog(importSourceId:_:)`: `POST /ecommerce/connectors/{importSourceId}/catalog`
- `events(importSourceId:_:)`: `POST /ecommerce/connectors/{importSourceId}/events`

### `IntercomContracts2.Emails`

- `get()`: `GET /emails`
- `get(id:)`: `GET /emails/{id}`

### `IntercomContracts2.Events`

- `get(_:)`: `GET /events`
- `create(_:)`: `POST /events`

### `IntercomContracts2.Events.Summaries`

- `create(_:)`: `POST /events/summaries`

### `IntercomContracts2.FinVoice.Collect`

- `get(id:)`: `GET /fin_voice/collect/{id}`

### `IntercomContracts2.FinVoice.Conversation`

- `list(conversationId:)`: `GET /fin_voice/conversation/{conversationId}`

### `IntercomContracts2.FinVoice.ExternalId`

- `get(externalId:)`: `GET /fin_voice/external_id/{externalId}`

### `IntercomContracts2.FinVoice.PhoneNumber`

- `get(phoneNumber:)`: `GET /fin_voice/phone_number/{phoneNumber}`

### `IntercomContracts2.FinVoice.Register`

- `create(_:)`: `POST /fin_voice/register`

### `IntercomContracts2.Jobs.Status`

- `get(jobId:)`: `GET /jobs/status/{jobId}`

### `IntercomContracts2.Messages`

- `create(_:)`: `POST /messages`

### `IntercomContracts2.Messages.Status`

- `list(_:)`: `GET /messages/status`

### `IntercomContracts2.Messages.Whatsapp.Status`

- `get(_:)`: `GET /messages/whatsapp/status`

### `IntercomContracts2.News.NewsItems`

- `list(_:)`: `GET /news/news_items`
- `create(_:)`: `POST /news/news_items`
- `get(newsItemId:)`: `GET /news/news_items/{newsItemId}`
- `update(newsItemId:_:)`: `PUT /news/news_items/{newsItemId}`
- `delete(newsItemId:)`: `DELETE /news/news_items/{newsItemId}`

### `IntercomContracts2.News.Newsfeeds`

- `list(_:)`: `GET /news/newsfeeds`
- `get(newsfeedId:)`: `GET /news/newsfeeds/{newsfeedId}`

### `IntercomContracts2.News.Newsfeeds.Items`

- `list(newsfeedId:_:)`: `GET /news/newsfeeds/{newsfeedId}/items`

### `IntercomContracts2.Notes`

- `get(noteId:)`: `GET /notes/{noteId}`
- `delete(noteId:)`: `DELETE /notes/{noteId}`

### `IntercomContracts2.PhoneCallRedirects`

- `create(_:)`: `POST /phone_call_redirects`

### `IntercomContracts2.Roles`

- `get()`: `GET /roles`
- `get(id:)`: `GET /roles/{id}`

### `IntercomContracts2.Segments`

- `get(_:)`: `GET /segments`
- `get(segmentId:_:)`: `GET /segments/{segmentId}`

### `IntercomContracts2.SlaRules`

- `get()`: `GET /sla_rules`
- `get(id:)`: `GET /sla_rules/{id}`

### `IntercomContracts2.SubscriptionTypes`

- `get()`: `GET /subscription_types`
- `get(id:)`: `GET /subscription_types/{id}`

### `IntercomContracts2.Tags`

- `get(_:)`: `GET /tags`
- `create(_:)`: `POST /tags`
- `get(tagId:)`: `GET /tags/{tagId}`
- `update(tagId:_:)`: `PUT /tags/{tagId}`
- `delete(tagId:)`: `DELETE /tags/{tagId}`

### `IntercomContracts2.Teams`

- `get()`: `GET /teams`
- `get(teamId:)`: `GET /teams/{teamId}`

### `IntercomContracts2.Teams.Metrics`

- `get(teamId:_:)`: `GET /teams/{teamId}/metrics`

### `IntercomContracts2.TicketStates`

- `get()`: `GET /ticket_states`

### `IntercomContracts2.TicketTypes`

- `get()`: `GET /ticket_types`
- `create(_:)`: `POST /ticket_types`
- `get(ticketTypeId:)`: `GET /ticket_types/{ticketTypeId}`
- `update(ticketTypeId:_:)`: `PUT /ticket_types/{ticketTypeId}`

### `IntercomContracts2.TicketTypes.Attributes`

- `create(ticketTypeId:_:)`: `POST /ticket_types/{ticketTypeId}/attributes`
- `update(ticketTypeId:attributeId:_:)`: `PUT /ticket_types/{ticketTypeId}/attributes/{attributeId}`

### `IntercomContracts2.Tickets`

- `reply(ticketId:_:)`: `POST /tickets/{ticketId}/reply`
- `create(_:)`: `POST /tickets`
- `get(ticketId:)`: `GET /tickets/{ticketId}`
- `update(ticketId:_:)`: `PUT /tickets/{ticketId}`
- `delete(ticketId:)`: `DELETE /tickets/{ticketId}`
- `changeType(ticketId:_:)`: `POST /tickets/{ticketId}/change_type`

### `IntercomContracts2.Tickets.Enqueue`

- `create(_:)`: `POST /tickets/enqueue`

### `IntercomContracts2.Tickets.LinkedConversations`

- `create(ticketId:_:)`: `POST /tickets/{ticketId}/linked_conversations`
- `delete(ticketId:id:)`: `DELETE /tickets/{ticketId}/linked_conversations/{id}`

### `IntercomContracts2.Tickets.Search`

- `create(_:)`: `POST /tickets/search`

### `IntercomContracts2.Tickets.Tags`

- `create(ticketId:_:)`: `POST /tickets/{ticketId}/tags`
- `delete(ticketId:tagId:_:)`: `DELETE /tickets/{ticketId}/tags/{tagId}`

### `IntercomContracts2.Visitors`

- `get(_:)`: `GET /visitors`
- `update(_:)`: `PUT /visitors`

### `IntercomContracts2.Visitors.Convert`

- `create(_:)`: `POST /visitors/convert`

## Laws

- `Intercom.API.Laws.reads(_:)`

## Left out

- What Intercom's description does not state, among them webhook notifications and the OAuth flow that gives an access token.
- Another version of the API: the client sends `Intercom-Version: 2.19`, unless the client it is given already sends that header.
- Following pages: a list gives one page, with the cursor or the number of the next.
- Telling apart event details that look alike: an attribute changed by an admin from one changed by a user, and a custom action that started from one that finished. Each is read as the first of the two.

## Notice

`Tests/Fixtures/openapi.yaml` is Intercom's own description, 291 operations, copied unchanged from [intercom/Intercom-OpenAPI](https://github.com/intercom/Intercom-OpenAPI/blob/5b910908fe227659f32c6c986b3944c04043e3a8/descriptions/2.19/api.intercom.io.yaml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Intercom, which neither makes nor endorses it.

The generated code differs from the description where `Tests/Fixtures/NOTICE.md` says. `swift run --traits Generator "Intercom Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
