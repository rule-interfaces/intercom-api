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

## Start

`swift run --traits Generator "Intercom Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.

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

## Interface

### Intercom

- `Intercom.API` (typealias)
- `Intercom.Path` (struct)
- `Intercom.Path.Admin` (struct)
- `Intercom.Path.Admin.Away` (struct)
- `Intercom.Path.Admins` (struct)
- `Intercom.Path.Admins.ActivityLogEventTypes` (struct)
- `Intercom.Path.Admins.ActivityLogs` (struct)
- `Intercom.Path.Admins.ActivityLogs.Search` (struct)
- `Intercom.Path.Admins.FindByEmail` (struct)
- `Intercom.Path.Admins.Remove` (struct)
- `Intercom.Path.Ai` (struct)
- `Intercom.Path.Ai.ApiTemplateSource` (struct)
- `Intercom.Path.Ai.ApiTemplateSources` (struct)
- `Intercom.Path.Ai.ContentImportSource` (struct)
- `Intercom.Path.Ai.ContentImportSources` (struct)
- `Intercom.Path.Ai.ExternalPage` (struct)
- `Intercom.Path.Ai.ExternalPage.Tag` (struct)
- `Intercom.Path.Ai.ExternalPage.Tags` (struct)
- `Intercom.Path.Ai.ExternalPages` (struct)
- `Intercom.Path.Article` (struct)
- `Intercom.Path.Article.Draft` (struct)
- `Intercom.Path.Article.Draft.Publish` (struct)
- `Intercom.Path.Article.Tag` (struct)
- `Intercom.Path.Article.Tags` (struct)
- `Intercom.Path.Article.Version` (struct)
- `Intercom.Path.Article.Versions` (struct)
- `Intercom.Path.Articles` (struct)
- `Intercom.Path.Articles.Search` (struct)
- `Intercom.Path.Audience` (struct)
- `Intercom.Path.Audiences` (struct)
- `Intercom.Path.AuthToken` (struct)
- `Intercom.Path.AuthTokens` (struct)
- `Intercom.Path.AwayStatusReasons` (struct)
- `Intercom.Path.Brand` (struct)
- `Intercom.Path.Brands` (struct)
- `Intercom.Path.Call` (struct)
- `Intercom.Path.Call.Recording` (struct)
- `Intercom.Path.Call.Transcript` (struct)
- `Intercom.Path.Calls` (struct)
- `Intercom.Path.Calls.Search` (struct)
- `Intercom.Path.Companies` (struct)
- `Intercom.Path.Companies.Bulk` (struct)
- `Intercom.Path.Companies.Bulk.Delete` (struct)
- `Intercom.Path.Companies.BulkStep` (struct)
- `Intercom.Path.Companies.List` (struct)
- `Intercom.Path.Companies.Scroll` (struct)
- `Intercom.Path.Companies.Search` (struct)
- `Intercom.Path.Company` (struct)
- `Intercom.Path.Company.Contacts` (struct)
- `Intercom.Path.Company.Notes` (struct)
- `Intercom.Path.Company.Segments` (struct)
- `Intercom.Path.Contact` (struct)
- `Intercom.Path.Contact.Banner` (struct)
- `Intercom.Path.Contact.Banners` (struct)
- `Intercom.Path.Contact.Companies` (struct)
- `Intercom.Path.Contact.Companies.Item` (struct)
- `Intercom.Path.Contact.GrantedCompanies` (struct)
- `Intercom.Path.Contact.GrantedCompanies.Item` (struct)
- `Intercom.Path.Contact.MergeHistories` (struct)
- `Intercom.Path.Contact.Notes` (struct)
- `Intercom.Path.Contact.Segments` (struct)
- `Intercom.Path.Contact.Subscription` (struct)
- `Intercom.Path.Contact.Subscriptions` (struct)
- `Intercom.Path.Contact.Tag` (struct)
- `Intercom.Path.Contact.Tags` (struct)
- `Intercom.Path.Contacts` (struct)
- `Intercom.Path.Contacts.Activities` (struct)
- `Intercom.Path.Contacts.Bulk` (struct)
- `Intercom.Path.Contacts.Bulk.Delete` (struct)
- `Intercom.Path.Contacts.BulkStep` (struct)
- `Intercom.Path.Contacts.Deleted` (struct)
- `Intercom.Path.Contacts.External` (struct)
- `Intercom.Path.Contacts.FindByExternalId` (struct)
- `Intercom.Path.Contacts.Merge` (struct)
- `Intercom.Path.Contacts.Merge.Preview` (struct)
- `Intercom.Path.Contacts.Search` (struct)
- `Intercom.Path.Content` (struct)
- `Intercom.Path.Content.BulkActions` (struct)
- `Intercom.Path.Content.Search` (struct)
- `Intercom.Path.ContentSnippet` (struct)
- `Intercom.Path.ContentSnippet.Tag` (struct)
- `Intercom.Path.ContentSnippet.Tags` (struct)
- `Intercom.Path.ContentSnippets` (struct)
- `Intercom.Path.Conversation` (struct)
- `Intercom.Path.Conversation.Contact` (struct)
- `Intercom.Path.Conversation.Customers` (struct)
- `Intercom.Path.Conversation.HandlingEvents` (struct)
- `Intercom.Path.Conversation.HitlEvents` (struct)
- `Intercom.Path.Conversation.SideConversations` (struct)
- `Intercom.Path.Conversation.Tag` (struct)
- `Intercom.Path.Conversation.Tags` (struct)
- `Intercom.Path.Conversation.TeamHandlingSegments` (struct)
- `Intercom.Path.Conversations` (struct)
- `Intercom.Path.Conversations.Attribute` (struct)
- `Intercom.Path.Conversations.Attribute.Option` (struct)
- `Intercom.Path.Conversations.Attribute.Options` (struct)
- `Intercom.Path.Conversations.Attributes` (struct)
- `Intercom.Path.Conversations.Deleted` (struct)
- `Intercom.Path.Conversations.Redact` (struct)
- `Intercom.Path.Conversations.Search` (struct)
- `Intercom.Path.Conversations.Stream` (struct)
- `Intercom.Path.Conversations.Stream.Token` (struct)
- `Intercom.Path.CustomObjectInstance` (struct)
- `Intercom.Path.CustomObjectInstances` (struct)
- `Intercom.Path.CustomObjects` (struct)
- `Intercom.Path.DataAttribute` (struct)
- `Intercom.Path.DataAttributes` (struct)
- `Intercom.Path.DataConnector` (struct)
- `Intercom.Path.DataConnector.ExecutionResult` (struct)
- `Intercom.Path.DataConnector.ExecutionResults` (struct)
- `Intercom.Path.DataConnector.Version` (struct)
- `Intercom.Path.DataConnector.Versions` (struct)
- `Intercom.Path.DataConnectors` (struct)
- `Intercom.Path.Download` (struct)
- `Intercom.Path.Download.Content` (struct)
- `Intercom.Path.Download.Content.Data` (struct)
- `Intercom.Path.Download.Content.DataStep` (struct)
- `Intercom.Path.Download.ReportingData` (struct)
- `Intercom.Path.Download.ReportingDataStep` (struct)
- `Intercom.Path.DynamicContent` (struct)
- `Intercom.Path.DynamicContents` (struct)
- `Intercom.Path.Ecommerce` (struct)
- `Intercom.Path.Ecommerce.Connectors` (struct)
- `Intercom.Path.Ecommerce.ImportSource` (struct)
- `Intercom.Path.Email` (struct)
- `Intercom.Path.Emails` (struct)
- `Intercom.Path.Events` (struct)
- `Intercom.Path.Events.Summaries` (struct)
- `Intercom.Path.Export` (struct)
- `Intercom.Path.Export.Cancel` (struct)
- `Intercom.Path.Export.Cancel.Item` (struct)
- `Intercom.Path.Export.Content` (struct)
- `Intercom.Path.Export.Content.Data` (struct)
- `Intercom.Path.Export.Content.DataStep` (struct)
- `Intercom.Path.Export.ReportingData` (struct)
- `Intercom.Path.Export.ReportingData.Enqueue` (struct)
- `Intercom.Path.Export.ReportingData.GetDatasets` (struct)
- `Intercom.Path.Export.ReportingData.Item` (struct)
- `Intercom.Path.Export.Workflow` (struct)
- `Intercom.Path.Export.Workflows` (struct)
- `Intercom.Path.Fin` (struct)
- `Intercom.Path.Fin.Ask` (struct)
- `Intercom.Path.Fin.Capabilities` (struct)
- `Intercom.Path.Fin.Csat` (struct)
- `Intercom.Path.Fin.Escalate` (struct)
- `Intercom.Path.Fin.Procedure` (struct)
- `Intercom.Path.Fin.Procedures` (struct)
- `Intercom.Path.Fin.Reply` (struct)
- `Intercom.Path.Fin.Start` (struct)
- `Intercom.Path.FinVoice` (struct)
- `Intercom.Path.FinVoice.Collect` (struct)
- `Intercom.Path.FinVoice.Collect.Item` (struct)
- `Intercom.Path.FinVoice.Conversation` (struct)
- `Intercom.Path.FinVoice.ConversationStep` (struct)
- `Intercom.Path.FinVoice.External` (struct)
- `Intercom.Path.FinVoice.ExternalId` (struct)
- `Intercom.Path.FinVoice.Phone` (struct)
- `Intercom.Path.FinVoice.PhoneNumber` (struct)
- `Intercom.Path.FinVoice.Register` (struct)
- `Intercom.Path.Folder` (struct)
- `Intercom.Path.Folders` (struct)
- `Intercom.Path.HelpCenter` (struct)
- `Intercom.Path.HelpCenter.Collection` (struct)
- `Intercom.Path.HelpCenter.Collections` (struct)
- `Intercom.Path.HelpCenter.HelpCenter` (struct)
- `Intercom.Path.HelpCenter.HelpCenter.Redirect` (struct)
- `Intercom.Path.HelpCenter.HelpCenter.Redirects` (struct)
- `Intercom.Path.HelpCenter.HelpCenters` (struct)
- `Intercom.Path.InternalArticle` (struct)
- `Intercom.Path.InternalArticle.Tag` (struct)
- `Intercom.Path.InternalArticle.Tags` (struct)
- `Intercom.Path.InternalArticles` (struct)
- `Intercom.Path.InternalArticles.Search` (struct)
- `Intercom.Path.IpAllowlist` (struct)
- `Intercom.Path.Jobs` (struct)
- `Intercom.Path.Jobs.Job` (struct)
- `Intercom.Path.Jobs.Status` (struct)
- `Intercom.Path.Macro` (struct)
- `Intercom.Path.Macros` (struct)
- `Intercom.Path.Me` (struct)
- `Intercom.Path.Messages` (struct)
- `Intercom.Path.Messages.Status` (struct)
- `Intercom.Path.Messages.Whatsapp` (struct)
- `Intercom.Path.Messages.Whatsapp.Status` (struct)
- `Intercom.Path.News` (struct)
- `Intercom.Path.News.NewsItem` (struct)
- `Intercom.Path.News.NewsItems` (struct)
- `Intercom.Path.News.Newsfeed` (struct)
- `Intercom.Path.News.Newsfeed.Items` (struct)
- `Intercom.Path.News.Newsfeeds` (struct)
- `Intercom.Path.Note` (struct)
- `Intercom.Path.Notes` (struct)
- `Intercom.Path.OfficeHoursSchedule` (struct)
- `Intercom.Path.OfficeHoursSchedule.OfficeHoursException` (struct)
- `Intercom.Path.OfficeHoursSchedule.OfficeHoursExceptions` (struct)
- `Intercom.Path.OfficeHoursSchedules` (struct)
- `Intercom.Path.PhoneCallRedirects` (struct)
- `Intercom.Path.Procedure` (struct)
- `Intercom.Path.Procedures` (struct)
- `Intercom.Path.Role` (struct)
- `Intercom.Path.Roles` (struct)
- `Intercom.Path.Segment` (struct)
- `Intercom.Path.Segments` (struct)
- `Intercom.Path.SlaRule` (struct)
- `Intercom.Path.SlaRules` (struct)
- `Intercom.Path.SubscriptionType` (struct)
- `Intercom.Path.SubscriptionTypes` (struct)
- `Intercom.Path.Tag` (struct)
- `Intercom.Path.Tags` (struct)
- `Intercom.Path.Team` (struct)
- `Intercom.Path.Team.Metrics` (struct)
- `Intercom.Path.Teams` (struct)
- `Intercom.Path.Ticket` (struct)
- `Intercom.Path.Ticket.LinkedConversation` (struct)
- `Intercom.Path.Ticket.LinkedConversations` (struct)
- `Intercom.Path.Ticket.Tag` (struct)
- `Intercom.Path.Ticket.Tags` (struct)
- `Intercom.Path.TicketStates` (struct)
- `Intercom.Path.TicketType` (struct)
- `Intercom.Path.TicketType.Attribute` (struct)
- `Intercom.Path.TicketType.Attributes` (struct)
- `Intercom.Path.TicketTypes` (struct)
- `Intercom.Path.Tickets` (struct)
- `Intercom.Path.Tickets.Enqueue` (struct)
- `Intercom.Path.Tickets.Search` (struct)
- `Intercom.Path.Visitors` (struct)
- `Intercom.Path.Visitors.Convert` (struct)
- `Intercom.Region` (enum)
- `Intercom.Token` (struct)
- `Intercom.Version` (struct)
- `IntercomContracts` (enum)
- `IntercomContracts.API` (struct)
- `IntercomContracts.API.Admins` (typealias)
- `IntercomContracts.API.Ai` (typealias)
- `IntercomContracts.API.Articles` (typealias)
- `IntercomContracts.API.Audiences` (typealias)
- `IntercomContracts.API.AuthTokens` (typealias)
- `IntercomContracts.API.AwayStatusReasons` (typealias)
- `IntercomContracts.API.Brands` (typealias)
- `IntercomContracts.API.Calls` (typealias)
- `IntercomContracts.API.Companies` (typealias)
- `IntercomContracts.API.Contacts` (typealias)
- `IntercomContracts.API.Content` (typealias)
- `IntercomContracts.API.ContentSnippets` (typealias)
- `IntercomContracts.API.Conversations` (typealias)
- `IntercomContracts.API.CustomObjectInstances` (typealias)
- `IntercomContracts.API.DataAttributes` (typealias)
- `IntercomContracts.API.DataConnectors` (typealias)
- `IntercomContracts.API.Download` (typealias)
- `IntercomContracts.API.DynamicContents` (typealias)
- `IntercomContracts.API.Ecommerce` (typealias)
- `IntercomContracts.API.Emails` (typealias)
- `IntercomContracts.API.Events` (typealias)
- `IntercomContracts.API.Export` (typealias)
- `IntercomContracts.API.Fin` (typealias)
- `IntercomContracts.API.FinVoice` (typealias)
- `IntercomContracts.API.Folders` (typealias)
- `IntercomContracts.API.HelpCenter` (typealias)
- `IntercomContracts.API.Interface` (protocol)
- `IntercomContracts.API.InternalArticles` (typealias)
- `IntercomContracts.API.IpAllowlist` (typealias)
- `IntercomContracts.API.Jobs` (typealias)
- `IntercomContracts.API.Macros` (typealias)
- `IntercomContracts.API.Me` (typealias)
- `IntercomContracts.API.Messages` (typealias)
- `IntercomContracts.API.News` (typealias)
- `IntercomContracts.API.Notes` (typealias)
- `IntercomContracts.API.OfficeHoursSchedules` (typealias)
- `IntercomContracts.API.PhoneCallRedirects` (typealias)
- `IntercomContracts.API.Procedures` (typealias)
- `IntercomContracts.API.Roles` (typealias)
- `IntercomContracts.API.Segments` (typealias)
- `IntercomContracts.API.SlaRules` (typealias)
- `IntercomContracts.API.SubscriptionTypes` (typealias)
- `IntercomContracts.API.Tags` (typealias)
- `IntercomContracts.API.Teams` (typealias)
- `IntercomContracts.API.TicketStates` (typealias)
- `IntercomContracts.API.TicketTypes` (typealias)
- `IntercomContracts.API.Tickets` (typealias)
- `IntercomContracts.API.Visitors` (typealias)

### Intercom_Contracts_1

- `IntercomContracts1` (enum)
- `IntercomContracts1.Admins` (struct)
- `IntercomContracts1.Admins.ActivityLogEventTypes` (struct)
- `IntercomContracts1.Admins.ActivityLogEventTypes.Interface` (protocol)
- `IntercomContracts1.Admins.ActivityLogs` (struct)
- `IntercomContracts1.Admins.ActivityLogs.Interface` (protocol)
- `IntercomContracts1.Admins.ActivityLogs.Request` (enum)
- `IntercomContracts1.Admins.ActivityLogs.Request.GetQuery` (struct)
- `IntercomContracts1.Admins.ActivityLogs.Search` (struct)
- `IntercomContracts1.Admins.ActivityLogs.Search.Interface` (protocol)
- `IntercomContracts1.Admins.ActivityLogs.Search.Request` (enum)
- `IntercomContracts1.Admins.ActivityLogs.Search.Request.Create` (struct)
- `IntercomContracts1.Admins.Away` (struct)
- `IntercomContracts1.Admins.Away.Interface` (protocol)
- `IntercomContracts1.Admins.Away.Request` (enum)
- `IntercomContracts1.Admins.Away.Request.Update` (struct)
- `IntercomContracts1.Admins.FindByEmail` (struct)
- `IntercomContracts1.Admins.FindByEmail.Interface` (protocol)
- `IntercomContracts1.Admins.FindByEmail.Request` (enum)
- `IntercomContracts1.Admins.FindByEmail.Request.GetQuery` (struct)
- `IntercomContracts1.Admins.Interface` (protocol)
- `IntercomContracts1.Admins.Remove` (struct)
- `IntercomContracts1.Admins.Remove.Interface` (protocol)
- `IntercomContracts1.Admins.Remove.Reply` (enum)
- `IntercomContracts1.Admins.Remove.Reply.Delete` (struct)
- `IntercomContracts1.Admins.Remove.Request` (enum)
- `IntercomContracts1.Admins.Remove.Request.DeleteQuery` (struct)
- `IntercomContracts1.Admins.Remove.Request.DeleteQuery.ReassignRepliesTeams` (struct)
- `IntercomContracts1.Admins.Request` (enum)
- `IntercomContracts1.Admins.Request.GetQuery` (struct)
- `IntercomContracts1.Ai` (struct)
- `IntercomContracts1.Ai.ApiTemplateSources` (struct)
- `IntercomContracts1.Ai.ApiTemplateSources.Interface` (protocol)
- `IntercomContracts1.Ai.ApiTemplateSources.Request` (enum)
- `IntercomContracts1.Ai.ApiTemplateSources.Request.Create` (struct)
- `IntercomContracts1.Ai.ApiTemplateSources.Request.Update` (struct)
- `IntercomContracts1.Ai.ContentImportSources` (struct)
- `IntercomContracts1.Ai.ContentImportSources.Interface` (protocol)
- `IntercomContracts1.Ai.ContentImportSources.Request` (enum)
- `IntercomContracts1.Ai.ContentImportSources.Request.Create` (struct)
- `IntercomContracts1.Ai.ContentImportSources.Request.Create.AudienceIds` (enum)
- `IntercomContracts1.Ai.ContentImportSources.Request.Create.Status` (enum)
- `IntercomContracts1.Ai.ContentImportSources.Request.Create.SyncBehavior` (enum)
- `IntercomContracts1.Ai.ContentImportSources.Request.ListQuery` (struct)
- `IntercomContracts1.Ai.ContentImportSources.Request.Update` (struct)
- `IntercomContracts1.Ai.ContentImportSources.Request.Update.AudienceIds` (enum)
- `IntercomContracts1.Ai.ContentImportSources.Request.Update.Status` (enum)
- `IntercomContracts1.Ai.ContentImportSources.Request.Update.SyncBehavior` (enum)
- `IntercomContracts1.Ai.ExternalPages` (struct)
- `IntercomContracts1.Ai.ExternalPages.Interface` (protocol)
- `IntercomContracts1.Ai.ExternalPages.Request` (enum)
- `IntercomContracts1.Ai.ExternalPages.Request.Create` (struct)
- `IntercomContracts1.Ai.ExternalPages.Request.ListQuery` (struct)
- `IntercomContracts1.Ai.ExternalPages.Request.Update` (struct)
- `IntercomContracts1.Ai.ExternalPages.Tags` (struct)
- `IntercomContracts1.Ai.ExternalPages.Tags.Interface` (protocol)
- `IntercomContracts1.Ai.ExternalPages.Tags.Request` (enum)
- `IntercomContracts1.Ai.ExternalPages.Tags.Request.Create` (struct)
- `IntercomContracts1.Ai.Interface` (protocol)
- `IntercomContracts1.Articles` (struct)
- `IntercomContracts1.Articles.Draft` (struct)
- `IntercomContracts1.Articles.Draft.Interface` (protocol)
- `IntercomContracts1.Articles.Draft.Publish` (struct)
- `IntercomContracts1.Articles.Draft.Publish.Interface` (protocol)
- `IntercomContracts1.Articles.Draft.Publish.Request` (enum)
- `IntercomContracts1.Articles.Draft.Publish.Request.Create` (struct)
- `IntercomContracts1.Articles.Draft.Request` (enum)
- `IntercomContracts1.Articles.Draft.Request.Replace` (struct)
- `IntercomContracts1.Articles.Draft.Request.Replace.State` (enum)
- `IntercomContracts1.Articles.Interface` (protocol)
- `IntercomContracts1.Articles.Request` (enum)
- `IntercomContracts1.Articles.Request.Create` (struct)
- `IntercomContracts1.Articles.Request.Create.State` (enum)
- `IntercomContracts1.Articles.Request.ListQuery` (struct)
- `IntercomContracts1.Articles.Request.Update` (struct)
- `IntercomContracts1.Articles.Request.Update.State` (enum)
- `IntercomContracts1.Articles.Search` (struct)
- `IntercomContracts1.Articles.Search.Interface` (protocol)
- `IntercomContracts1.Articles.Search.Request` (enum)
- `IntercomContracts1.Articles.Search.Request.GetQuery` (struct)
- `IntercomContracts1.Articles.Search.Request.GetQuery.State` (enum)
- `IntercomContracts1.Articles.Tags` (struct)
- `IntercomContracts1.Articles.Tags.Interface` (protocol)
- `IntercomContracts1.Articles.Tags.Request` (enum)
- `IntercomContracts1.Articles.Tags.Request.Create` (struct)
- `IntercomContracts1.Articles.Versions` (struct)
- `IntercomContracts1.Articles.Versions.Interface` (protocol)
- `IntercomContracts1.Articles.Versions.Request` (enum)
- `IntercomContracts1.Articles.Versions.Request.GetQuery` (struct)
- `IntercomContracts1.Articles.Versions.Request.ListQuery` (struct)
- `IntercomContracts1.Audiences` (struct)
- `IntercomContracts1.Audiences.Interface` (protocol)
- `IntercomContracts1.Audiences.Request` (enum)
- `IntercomContracts1.Audiences.Request.Create` (struct)
- `IntercomContracts1.Audiences.Request.ListQuery` (struct)
- `IntercomContracts1.Audiences.Request.Update` (struct)
- `IntercomContracts1.AwayStatusReasons` (struct)
- `IntercomContracts1.AwayStatusReasons.Interface` (protocol)
- `IntercomContracts1.Companies` (struct)
- `IntercomContracts1.Companies.Bulk` (struct)
- `IntercomContracts1.Companies.Bulk.Delete` (struct)
- `IntercomContracts1.Companies.Bulk.Delete.Interface` (protocol)
- `IntercomContracts1.Companies.Bulk.Delete.Request` (enum)
- `IntercomContracts1.Companies.Bulk.Delete.Request.Create` (struct)
- `IntercomContracts1.Companies.Bulk.Delete.Request.Create.Companies` (struct)
- `IntercomContracts1.Companies.Bulk.Delete.Request.Create.Job` (struct)
- `IntercomContracts1.Companies.Bulk.Interface` (protocol)
- `IntercomContracts1.Companies.Bulk.Request` (enum)
- `IntercomContracts1.Companies.Bulk.Request.Create` (struct)
- `IntercomContracts1.Companies.Bulk.Request.Create.Companies` (struct)
- `IntercomContracts1.Companies.Bulk.Request.Create.Job` (struct)
- `IntercomContracts1.Companies.Bulk.Request.Update` (struct)
- `IntercomContracts1.Companies.Bulk.Request.Update.Companies` (struct)
- `IntercomContracts1.Companies.Bulk.Request.Update.Job` (struct)
- `IntercomContracts1.Companies.Contacts` (struct)
- `IntercomContracts1.Companies.Contacts.Interface` (protocol)
- `IntercomContracts1.Companies.Contacts.Request` (enum)
- `IntercomContracts1.Companies.Contacts.Request.ListQuery` (struct)
- `IntercomContracts1.Companies.Interface` (protocol)
- `IntercomContracts1.Companies.List` (struct)
- `IntercomContracts1.Companies.List.Interface` (protocol)
- `IntercomContracts1.Companies.List.Request` (enum)
- `IntercomContracts1.Companies.List.Request.CreateQuery` (struct)
- `IntercomContracts1.Companies.List.Request.CreateQuery.Order` (enum)
- `IntercomContracts1.Companies.Notes` (struct)
- `IntercomContracts1.Companies.Notes.Interface` (protocol)
- `IntercomContracts1.Companies.Notes.Request` (enum)
- `IntercomContracts1.Companies.Notes.Request.Create` (struct)
- `IntercomContracts1.Companies.Notes.Request.ListQuery` (struct)
- `IntercomContracts1.Companies.Notes.Request.ListQuery.Order` (enum)
- `IntercomContracts1.Companies.Reply` (enum)
- `IntercomContracts1.Companies.Reply.GetCompanyId` (enum)
- `IntercomContracts1.Companies.Reply.GetQuery` (enum)
- `IntercomContracts1.Companies.Request` (enum)
- `IntercomContracts1.Companies.Request.Create` (struct)
- `IntercomContracts1.Companies.Request.Create.CustomAttributes` (enum)
- `IntercomContracts1.Companies.Request.GetCompanyIdQuery` (struct)
- `IntercomContracts1.Companies.Request.GetCompanyIdQuery.TypeValue` (enum)
- `IntercomContracts1.Companies.Request.GetQuery` (struct)
- `IntercomContracts1.Companies.Request.GetQuery.TypeValue` (enum)
- `IntercomContracts1.Companies.Request.Update` (struct)
- `IntercomContracts1.Companies.Request.Update.CustomAttributes` (enum)
- `IntercomContracts1.Companies.Scroll` (struct)
- `IntercomContracts1.Companies.Scroll.Interface` (protocol)
- `IntercomContracts1.Companies.Scroll.Request` (enum)
- `IntercomContracts1.Companies.Scroll.Request.ListQuery` (struct)
- `IntercomContracts1.Companies.Search` (struct)
- `IntercomContracts1.Companies.Search.Interface` (protocol)
- `IntercomContracts1.Companies.Search.Request` (enum)
- `IntercomContracts1.Companies.Search.Request.Create` (struct)
- `IntercomContracts1.Companies.Search.Request.Create.Query` (enum)
- `IntercomContracts1.Companies.Search.Request.Create.Sort` (struct)
- `IntercomContracts1.Companies.Search.Request.Create.Sort.Order` (enum)
- `IntercomContracts1.Companies.Segments` (struct)
- `IntercomContracts1.Companies.Segments.Interface` (protocol)
- `IntercomContracts1.Contacts` (struct)
- `IntercomContracts1.Contacts.Activities` (struct)
- `IntercomContracts1.Contacts.Activities.Interface` (protocol)
- `IntercomContracts1.Contacts.Activities.Request` (enum)
- `IntercomContracts1.Contacts.Activities.Request.GetQuery` (struct)
- `IntercomContracts1.Contacts.Banners` (struct)
- `IntercomContracts1.Contacts.Banners.Interface` (protocol)
- `IntercomContracts1.Contacts.Bulk` (struct)
- `IntercomContracts1.Contacts.Bulk.Delete` (struct)
- `IntercomContracts1.Contacts.Bulk.Delete.Interface` (protocol)
- `IntercomContracts1.Contacts.Bulk.Delete.Request` (enum)
- `IntercomContracts1.Contacts.Bulk.Delete.Request.Create` (struct)
- `IntercomContracts1.Contacts.Bulk.Delete.Request.Create.Contacts` (struct)
- `IntercomContracts1.Contacts.Bulk.Delete.Request.Create.Job` (struct)
- `IntercomContracts1.Contacts.Bulk.Interface` (protocol)
- `IntercomContracts1.Contacts.Bulk.Request` (enum)
- `IntercomContracts1.Contacts.Bulk.Request.Create` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Create.Contacts` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Create.Contacts.Companies` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Create.Contacts.Tags` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Create.Contacts.Tags.Add` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Create.Job` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Update` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Update.Contacts` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Companies` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags.Add` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags.Remove` (struct)
- `IntercomContracts1.Contacts.Bulk.Request.Update.Job` (struct)
- `IntercomContracts1.Contacts.Companies` (struct)
- `IntercomContracts1.Contacts.Companies.Interface` (protocol)
- `IntercomContracts1.Contacts.Companies.Request` (enum)
- `IntercomContracts1.Contacts.Companies.Request.Create` (struct)
- `IntercomContracts1.Contacts.Companies.Request.ListQuery` (struct)
- `IntercomContracts1.Contacts.Companies.Request.ListQuery.Order` (enum)
- `IntercomContracts1.Contacts.Deleted` (struct)
- `IntercomContracts1.Contacts.Deleted.Interface` (protocol)
- `IntercomContracts1.Contacts.Deleted.Request` (enum)
- `IntercomContracts1.Contacts.Deleted.Request.ListQuery` (struct)
- `IntercomContracts1.Contacts.FindByExternalId` (struct)
- `IntercomContracts1.Contacts.FindByExternalId.Interface` (protocol)
- `IntercomContracts1.Contacts.FindByExternalId.Reply` (enum)
- `IntercomContracts1.Contacts.FindByExternalId.Reply.Get` (struct)
- `IntercomContracts1.Contacts.FindByExternalId.Request` (enum)
- `IntercomContracts1.Contacts.FindByExternalId.Request.GetQuery` (struct)
- `IntercomContracts1.Contacts.GrantedCompanies` (struct)
- `IntercomContracts1.Contacts.GrantedCompanies.Interface` (protocol)
- `IntercomContracts1.Contacts.GrantedCompanies.Request` (enum)
- `IntercomContracts1.Contacts.GrantedCompanies.Request.ListQuery` (struct)
- `IntercomContracts1.Contacts.GrantedCompanies.Request.ListQuery.Order` (enum)
- `IntercomContracts1.Contacts.GrantedCompanies.Request.Replace` (struct)
- `IntercomContracts1.Contacts.Interface` (protocol)
- `IntercomContracts1.Contacts.Merge` (struct)
- `IntercomContracts1.Contacts.Merge.Interface` (protocol)
- `IntercomContracts1.Contacts.Merge.Preview` (struct)
- `IntercomContracts1.Contacts.Merge.Preview.Interface` (protocol)
- `IntercomContracts1.Contacts.Merge.Preview.Request` (enum)
- `IntercomContracts1.Contacts.Merge.Preview.Request.Create` (struct)
- `IntercomContracts1.Contacts.Merge.Reply` (enum)
- `IntercomContracts1.Contacts.Merge.Reply.Create` (struct)
- `IntercomContracts1.Contacts.Merge.Request` (enum)
- `IntercomContracts1.Contacts.Merge.Request.Create` (struct)
- `IntercomContracts1.Contacts.Merge.Request.CreateQuery` (struct)
- `IntercomContracts1.Contacts.MergeHistories` (struct)
- `IntercomContracts1.Contacts.MergeHistories.Interface` (protocol)
- `IntercomContracts1.Contacts.MergeHistories.Request` (enum)
- `IntercomContracts1.Contacts.MergeHistories.Request.ListQuery` (struct)
- `IntercomContracts1.Contacts.MergeHistories.Request.ListQuery.Order` (enum)
- `IntercomContracts1.Contacts.Notes` (struct)
- `IntercomContracts1.Contacts.Notes.Interface` (protocol)
- `IntercomContracts1.Contacts.Notes.Request` (enum)
- `IntercomContracts1.Contacts.Notes.Request.Create` (struct)
- `IntercomContracts1.Contacts.Notes.Request.ListQuery` (struct)
- `IntercomContracts1.Contacts.Notes.Request.ListQuery.Order` (enum)
- `IntercomContracts1.Contacts.Reply` (enum)
- `IntercomContracts1.Contacts.Reply.Create` (struct)
- `IntercomContracts1.Contacts.Reply.Get` (struct)
- `IntercomContracts1.Contacts.Reply.Update` (struct)
- `IntercomContracts1.Contacts.Request` (enum)
- `IntercomContracts1.Contacts.Request.Create` (struct)
- `IntercomContracts1.Contacts.Request.GetQuery` (struct)
- `IntercomContracts1.Contacts.Request.ListQuery` (struct)
- `IntercomContracts1.Contacts.Request.UpdateQuery` (struct)
- `IntercomContracts1.Contacts.Search` (struct)
- `IntercomContracts1.Contacts.Search.Interface` (protocol)
- `IntercomContracts1.Contacts.Search.Request` (enum)
- `IntercomContracts1.Contacts.Search.Request.Create` (struct)
- `IntercomContracts1.Contacts.Search.Request.Create.Query` (enum)
- `IntercomContracts1.Contacts.Search.Request.Create.Sort` (struct)
- `IntercomContracts1.Contacts.Search.Request.Create.Sort.Order` (enum)
- `IntercomContracts1.Contacts.Search.Request.CreateQuery` (struct)
- `IntercomContracts1.Contacts.Segments` (struct)
- `IntercomContracts1.Contacts.Segments.Interface` (protocol)
- `IntercomContracts1.Contacts.Subscriptions` (struct)
- `IntercomContracts1.Contacts.Subscriptions.Interface` (protocol)
- `IntercomContracts1.Contacts.Subscriptions.Request` (enum)
- `IntercomContracts1.Contacts.Subscriptions.Request.Create` (struct)
- `IntercomContracts1.Contacts.Tags` (struct)
- `IntercomContracts1.Contacts.Tags.Interface` (protocol)
- `IntercomContracts1.Contacts.Tags.Request` (enum)
- `IntercomContracts1.Contacts.Tags.Request.Create` (struct)
- `IntercomContracts1.Download` (struct)
- `IntercomContracts1.Download.Content` (struct)
- `IntercomContracts1.Download.Content.Data` (struct)
- `IntercomContracts1.Download.Content.Data.Interface` (protocol)
- `IntercomContracts1.Download.Content.Interface` (protocol)
- `IntercomContracts1.Download.Interface` (protocol)
- `IntercomContracts1.Download.ReportingData` (struct)
- `IntercomContracts1.Download.ReportingData.Interface` (protocol)
- `IntercomContracts1.Download.ReportingData.Reply` (enum)
- `IntercomContracts1.Download.ReportingData.Reply.GetHeaders` (struct)
- `IntercomContracts1.Download.ReportingData.Reply.GetHeaders.Values` (struct)
- `IntercomContracts1.Export` (struct)
- `IntercomContracts1.Export.Cancel` (struct)
- `IntercomContracts1.Export.Cancel.Interface` (protocol)
- `IntercomContracts1.Export.Content` (struct)
- `IntercomContracts1.Export.Content.Data` (struct)
- `IntercomContracts1.Export.Content.Data.Interface` (protocol)
- `IntercomContracts1.Export.Content.Data.Request` (enum)
- `IntercomContracts1.Export.Content.Data.Request.Create` (struct)
- `IntercomContracts1.Export.Content.Interface` (protocol)
- `IntercomContracts1.Export.Interface` (protocol)
- `IntercomContracts1.Export.ReportingData` (struct)
- `IntercomContracts1.Export.ReportingData.Enqueue` (struct)
- `IntercomContracts1.Export.ReportingData.Enqueue.Interface` (protocol)
- `IntercomContracts1.Export.ReportingData.Enqueue.Reply` (enum)
- `IntercomContracts1.Export.ReportingData.Enqueue.Reply.Create` (struct)
- `IntercomContracts1.Export.ReportingData.Enqueue.Request` (enum)
- `IntercomContracts1.Export.ReportingData.Enqueue.Request.Create` (struct)
- `IntercomContracts1.Export.ReportingData.GetDatasets` (struct)
- `IntercomContracts1.Export.ReportingData.GetDatasets.Interface` (protocol)
- `IntercomContracts1.Export.ReportingData.GetDatasets.Reply` (enum)
- `IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get` (struct)
- `IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get.Data` (struct)
- `IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get.Data.Attributes` (struct)
- `IntercomContracts1.Export.ReportingData.Interface` (protocol)
- `IntercomContracts1.Export.ReportingData.Reply` (enum)
- `IntercomContracts1.Export.ReportingData.Reply.Get` (struct)
- `IntercomContracts1.Export.ReportingData.Reply.Get.DownloadExpiresAt` (enum)
- `IntercomContracts1.Export.ReportingData.Reply.Get.Status` (enum)
- `IntercomContracts1.Export.Workflows` (struct)
- `IntercomContracts1.Export.Workflows.Interface` (protocol)
- `IntercomContracts1.Fin` (struct)
- `IntercomContracts1.Fin.Ask` (struct)
- `IntercomContracts1.Fin.Ask.Interface` (protocol)
- `IntercomContracts1.Fin.Ask.Reply` (enum)
- `IntercomContracts1.Fin.Ask.Reply.Create` (struct)
- `IntercomContracts1.Fin.Ask.Reply.Create.Status` (enum)
- `IntercomContracts1.Fin.Ask.Request` (enum)
- `IntercomContracts1.Fin.Ask.Request.Create` (struct)
- `IntercomContracts1.Fin.Ask.Request.Create.ResponseFormat` (enum)
- `IntercomContracts1.Fin.Capabilities` (struct)
- `IntercomContracts1.Fin.Capabilities.Interface` (protocol)
- `IntercomContracts1.Fin.Capabilities.Reply` (enum)
- `IntercomContracts1.Fin.Capabilities.Reply.Create` (struct)
- `IntercomContracts1.Fin.Capabilities.Reply.Create.Capabilities` (struct)
- `IntercomContracts1.Fin.Capabilities.Request` (enum)
- `IntercomContracts1.Fin.Capabilities.Request.Create` (struct)
- `IntercomContracts1.Fin.Csat` (struct)
- `IntercomContracts1.Fin.Csat.Interface` (protocol)
- `IntercomContracts1.Fin.Csat.Reply` (enum)
- `IntercomContracts1.Fin.Csat.Reply.Create` (struct)
- `IntercomContracts1.Fin.Csat.Reply.Create.Rating` (enum)
- `IntercomContracts1.Fin.Csat.Request` (enum)
- `IntercomContracts1.Fin.Csat.Request.Create` (struct)
- `IntercomContracts1.Fin.Csat.Request.Create.Rating` (enum)
- `IntercomContracts1.Fin.Escalate` (struct)
- `IntercomContracts1.Fin.Escalate.Interface` (protocol)
- `IntercomContracts1.Fin.Escalate.Reply` (enum)
- `IntercomContracts1.Fin.Escalate.Reply.Create` (struct)
- `IntercomContracts1.Fin.Escalate.Request` (enum)
- `IntercomContracts1.Fin.Escalate.Request.Create` (struct)
- `IntercomContracts1.Fin.Interface` (protocol)
- `IntercomContracts1.Fin.Procedures` (struct)
- `IntercomContracts1.Fin.Procedures.Interface` (protocol)
- `IntercomContracts1.Fin.Procedures.Reply` (enum)
- `IntercomContracts1.Fin.Procedures.Reply.Run` (struct)
- `IntercomContracts1.Fin.Procedures.Reply.Run.Status` (enum)
- `IntercomContracts1.Fin.Procedures.Request` (enum)
- `IntercomContracts1.Fin.Procedures.Request.Run` (struct)
- `IntercomContracts1.Fin.Procedures.Request.Run.ConversationMetadata` (struct)
- `IntercomContracts1.Fin.Procedures.Request.Run.Message` (struct)
- `IntercomContracts1.Fin.Procedures.Request.Run.Message.Author` (enum)
- `IntercomContracts1.Fin.Reply` (struct)
- `IntercomContracts1.Fin.Reply.Interface` (protocol)
- `IntercomContracts1.Fin.Reply.Reply` (enum)
- `IntercomContracts1.Fin.Reply.Reply.Create` (struct)
- `IntercomContracts1.Fin.Reply.Reply.Create.Status` (enum)
- `IntercomContracts1.Fin.Reply.Request` (enum)
- `IntercomContracts1.Fin.Reply.Request.Create` (struct)
- `IntercomContracts1.Fin.Reply.Request.Create.ResponseFormat` (enum)
- `IntercomContracts1.Fin.Start` (struct)
- `IntercomContracts1.Fin.Start.Interface` (protocol)
- `IntercomContracts1.Fin.Start.Reply` (enum)
- `IntercomContracts1.Fin.Start.Reply.Create` (struct)
- `IntercomContracts1.Fin.Start.Reply.Create.Status` (enum)
- `IntercomContracts1.Fin.Start.Request` (enum)
- `IntercomContracts1.Fin.Start.Request.Create` (struct)
- `IntercomContracts1.Fin.Start.Request.Create.ResponseFormat` (enum)
- `IntercomContracts1.Folders` (struct)
- `IntercomContracts1.Folders.Interface` (protocol)
- `IntercomContracts1.Folders.Reply` (enum)
- `IntercomContracts1.Folders.Reply.List` (struct)
- `IntercomContracts1.Folders.Request` (enum)
- `IntercomContracts1.Folders.Request.Create` (struct)
- `IntercomContracts1.Folders.Request.Create.Folder` (struct)
- `IntercomContracts1.Folders.Request.ListQuery` (struct)
- `IntercomContracts1.Folders.Request.Update` (struct)
- `IntercomContracts1.Folders.Request.Update.Folder` (struct)
- `IntercomContracts1.HelpCenter` (struct)
- `IntercomContracts1.HelpCenter.Collections` (struct)
- `IntercomContracts1.HelpCenter.Collections.Interface` (protocol)
- `IntercomContracts1.HelpCenter.Collections.Request` (enum)
- `IntercomContracts1.HelpCenter.Collections.Request.Create` (struct)
- `IntercomContracts1.HelpCenter.Collections.Request.ListQuery` (struct)
- `IntercomContracts1.HelpCenter.Collections.Request.Update` (struct)
- `IntercomContracts1.HelpCenter.HelpCenters` (struct)
- `IntercomContracts1.HelpCenter.HelpCenters.Interface` (protocol)
- `IntercomContracts1.HelpCenter.HelpCenters.Redirects` (struct)
- `IntercomContracts1.HelpCenter.HelpCenters.Redirects.Interface` (protocol)
- `IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request` (enum)
- `IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.Create` (struct)
- `IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.Create.TargetType` (enum)
- `IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.ListQuery` (struct)
- `IntercomContracts1.HelpCenter.Interface` (protocol)
- `IntercomContracts1.InternalArticles` (struct)
- `IntercomContracts1.InternalArticles.Interface` (protocol)
- `IntercomContracts1.InternalArticles.Request` (enum)
- `IntercomContracts1.InternalArticles.Request.Create` (struct)
- `IntercomContracts1.InternalArticles.Request.ListQuery` (struct)
- `IntercomContracts1.InternalArticles.Request.Update` (struct)
- `IntercomContracts1.InternalArticles.Search` (struct)
- `IntercomContracts1.InternalArticles.Search.Interface` (protocol)
- `IntercomContracts1.InternalArticles.Search.Request` (enum)
- `IntercomContracts1.InternalArticles.Search.Request.ListQuery` (struct)
- `IntercomContracts1.InternalArticles.Tags` (struct)
- `IntercomContracts1.InternalArticles.Tags.Interface` (protocol)
- `IntercomContracts1.InternalArticles.Tags.Request` (enum)
- `IntercomContracts1.InternalArticles.Tags.Request.Create` (struct)
- `IntercomContracts1.InternalArticles.Tags.Request.DeleteQuery` (struct)
- `IntercomContracts1.IpAllowlist` (struct)
- `IntercomContracts1.IpAllowlist.Interface` (protocol)
- `IntercomContracts1.IpAllowlist.Request` (enum)
- `IntercomContracts1.IpAllowlist.Request.Update` (struct)
- `IntercomContracts1.Macros` (struct)
- `IntercomContracts1.Macros.Interface` (protocol)
- `IntercomContracts1.Macros.Request` (enum)
- `IntercomContracts1.Macros.Request.GetQuery` (struct)
- `IntercomContracts1.Me` (struct)
- `IntercomContracts1.Me.Interface` (protocol)
- `IntercomContracts1.OfficeHoursSchedules` (struct)
- `IntercomContracts1.OfficeHoursSchedules.Interface` (protocol)
- `IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions` (struct)
- `IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Interface` (protocol)
- `IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Reply` (enum)
- `IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Reply.Delete` (struct)
- `IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request` (enum)
- `IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Create` (struct)
- `IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Create.ExceptionType` (enum)
- `IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Update` (struct)
- `IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Update.ExceptionType` (enum)
- `IntercomContracts1.OfficeHoursSchedules.Reply` (enum)
- `IntercomContracts1.OfficeHoursSchedules.Reply.Delete` (struct)
- `IntercomContracts1.OfficeHoursSchedules.Request` (enum)
- `IntercomContracts1.OfficeHoursSchedules.Request.Create` (struct)
- `IntercomContracts1.OfficeHoursSchedules.Request.Update` (struct)
- `IntercomContracts1.Procedures` (struct)
- `IntercomContracts1.Procedures.Interface` (protocol)
- `IntercomContracts1.Procedures.Request` (enum)
- `IntercomContracts1.Procedures.Request.ProactiveTrigger` (struct)
- `IntercomContracts1.Procedures.Request.ProactiveTrigger.User` (struct)

### Intercom_Contracts_2

- `IntercomContracts2` (enum)
- `IntercomContracts2.AuthTokens` (struct)
- `IntercomContracts2.AuthTokens.Interface` (protocol)
- `IntercomContracts2.AuthTokens.Request` (enum)
- `IntercomContracts2.AuthTokens.Request.Create` (struct)
- `IntercomContracts2.AuthTokens.Request.Create.TokenType` (enum)
- `IntercomContracts2.AuthTokens.Request.GetQuery` (struct)
- `IntercomContracts2.AuthTokens.Request.Update` (struct)
- `IntercomContracts2.Brands` (struct)
- `IntercomContracts2.Brands.Interface` (protocol)
- `IntercomContracts2.Calls` (struct)
- `IntercomContracts2.Calls.Interface` (protocol)
- `IntercomContracts2.Calls.Recording` (struct)
- `IntercomContracts2.Calls.Recording.Interface` (protocol)
- `IntercomContracts2.Calls.Recording.Reply` (enum)
- `IntercomContracts2.Calls.Recording.Reply.GetHeaders` (struct)
- `IntercomContracts2.Calls.Recording.Reply.GetHeaders.Values` (struct)
- `IntercomContracts2.Calls.Recording.Request` (enum)
- `IntercomContracts2.Calls.Recording.Request.DeleteQuery` (struct)
- `IntercomContracts2.Calls.Request` (enum)
- `IntercomContracts2.Calls.Request.ListQuery` (struct)
- `IntercomContracts2.Calls.Search` (struct)
- `IntercomContracts2.Calls.Search.Interface` (protocol)
- `IntercomContracts2.Calls.Search.Reply` (enum)
- `IntercomContracts2.Calls.Search.Reply.Create` (struct)
- `IntercomContracts2.Calls.Search.Reply.Create.Data` (struct)
- `IntercomContracts2.Calls.Search.Request` (enum)
- `IntercomContracts2.Calls.Search.Request.Create` (struct)
- `IntercomContracts2.Calls.Transcript` (struct)
- `IntercomContracts2.Calls.Transcript.Interface` (protocol)
- `IntercomContracts2.Content` (struct)
- `IntercomContracts2.Content.BulkActions` (struct)
- `IntercomContracts2.Content.BulkActions.Interface` (protocol)
- `IntercomContracts2.Content.BulkActions.Request` (enum)
- `IntercomContracts2.Content.BulkActions.Request.Create` (struct)
- `IntercomContracts2.Content.BulkActions.Request.Create.Action` (enum)
- `IntercomContracts2.Content.BulkActions.Request.Create.Audience` (struct)
- `IntercomContracts2.Content.BulkActions.Request.Create.Availability` (struct)
- `IntercomContracts2.Content.BulkActions.Request.Create.ContentIds` (struct)
- `IntercomContracts2.Content.BulkActions.Request.Create.ContentIds.TypeValue` (enum)
- `IntercomContracts2.Content.BulkActions.Request.Create.Tags` (struct)
- `IntercomContracts2.Content.Interface` (protocol)
- `IntercomContracts2.Content.Search` (struct)
- `IntercomContracts2.Content.Search.Interface` (protocol)
- `IntercomContracts2.Content.Search.Request` (enum)
- `IntercomContracts2.Content.Search.Request.ListQuery` (struct)
- `IntercomContracts2.Content.Search.Request.ListQuery.ContentTypes` (enum)
- `IntercomContracts2.Content.Search.Request.ListQuery.CopilotState` (enum)
- `IntercomContracts2.Content.Search.Request.ListQuery.FinSalesState` (enum)
- `IntercomContracts2.Content.Search.Request.ListQuery.FinServiceState` (enum)
- `IntercomContracts2.Content.Search.Request.ListQuery.States` (enum)
- `IntercomContracts2.Content.Search.Request.ListQuery.TagOperator` (enum)
- `IntercomContracts2.ContentSnippets` (struct)
- `IntercomContracts2.ContentSnippets.Interface` (protocol)
- `IntercomContracts2.ContentSnippets.Request` (enum)
- `IntercomContracts2.ContentSnippets.Request.Create` (struct)
- `IntercomContracts2.ContentSnippets.Request.ListQuery` (struct)
- `IntercomContracts2.ContentSnippets.Request.Update` (struct)
- `IntercomContracts2.ContentSnippets.Tags` (struct)
- `IntercomContracts2.ContentSnippets.Tags.Interface` (protocol)
- `IntercomContracts2.ContentSnippets.Tags.Request` (enum)
- `IntercomContracts2.ContentSnippets.Tags.Request.Create` (struct)
- `IntercomContracts2.ContentSnippets.Tags.Request.DeleteQuery` (struct)
- `IntercomContracts2.Conversations` (struct)
- `IntercomContracts2.Conversations.Attributes` (struct)
- `IntercomContracts2.Conversations.Attributes.Interface` (protocol)
- `IntercomContracts2.Conversations.Attributes.Options` (struct)
- `IntercomContracts2.Conversations.Attributes.Options.Interface` (protocol)
- `IntercomContracts2.Conversations.Attributes.Options.Request` (enum)
- `IntercomContracts2.Conversations.Attributes.Options.Request.Create` (struct)
- `IntercomContracts2.Conversations.Attributes.Options.Request.Update` (struct)
- `IntercomContracts2.Conversations.Attributes.Request` (enum)
- `IntercomContracts2.Conversations.Attributes.Request.GetQuery` (struct)
- `IntercomContracts2.Conversations.Attributes.Request.Update` (struct)
- `IntercomContracts2.Conversations.Attributes.Request.Update.Reference` (struct)
- `IntercomContracts2.Conversations.Attributes.Request.Update.Reference.TypeValue` (enum)
- `IntercomContracts2.Conversations.Customers` (struct)
- `IntercomContracts2.Conversations.Customers.Interface` (protocol)
- `IntercomContracts2.Conversations.Customers.Request` (enum)
- `IntercomContracts2.Conversations.Customers.Request.Create` (struct)
- `IntercomContracts2.Conversations.Customers.Request.Delete` (struct)
- `IntercomContracts2.Conversations.Deleted` (struct)
- `IntercomContracts2.Conversations.Deleted.Interface` (protocol)
- `IntercomContracts2.Conversations.Deleted.Request` (enum)
- `IntercomContracts2.Conversations.Deleted.Request.ListQuery` (struct)
- `IntercomContracts2.Conversations.HandlingEvents` (struct)
- `IntercomContracts2.Conversations.HandlingEvents.Interface` (protocol)
- `IntercomContracts2.Conversations.HitlEvents` (struct)
- `IntercomContracts2.Conversations.HitlEvents.Interface` (protocol)
- `IntercomContracts2.Conversations.Interface` (protocol)
- `IntercomContracts2.Conversations.Redact` (struct)
- `IntercomContracts2.Conversations.Redact.Interface` (protocol)
- `IntercomContracts2.Conversations.ReplyValues` (enum)
- `IntercomContracts2.Conversations.ReplyValues.Create` (struct)
- `IntercomContracts2.Conversations.ReplyValues.Create.MessageType` (enum)
- `IntercomContracts2.Conversations.Request` (enum)
- `IntercomContracts2.Conversations.Request.Convert` (struct)
- `IntercomContracts2.Conversations.Request.Convert.Attributes` (enum)
- `IntercomContracts2.Conversations.Request.Create` (struct)
- `IntercomContracts2.Conversations.Request.Create.From` (struct)
- `IntercomContracts2.Conversations.Request.Create.From.TypeValue` (enum)
- `IntercomContracts2.Conversations.Request.DeleteQuery` (struct)
- `IntercomContracts2.Conversations.Request.GetQuery` (struct)
- `IntercomContracts2.Conversations.Request.ListQuery` (struct)
- `IntercomContracts2.Conversations.Request.ManageBody` (enum)
- `IntercomContracts2.Conversations.Request.Merge` (struct)
- `IntercomContracts2.Conversations.Request.Rating` (struct)
- `IntercomContracts2.Conversations.Request.Update` (struct)
- `IntercomContracts2.Conversations.Request.Update.CustomAttributes` (enum)
- `IntercomContracts2.Conversations.Request.UpdateQuery` (struct)
- `IntercomContracts2.Conversations.Search` (struct)
- `IntercomContracts2.Conversations.Search.Interface` (protocol)
- `IntercomContracts2.Conversations.Search.Request` (enum)
- `IntercomContracts2.Conversations.Search.Request.Create` (struct)
- `IntercomContracts2.Conversations.Search.Request.Create.Query` (enum)
- `IntercomContracts2.Conversations.Search.Request.Create.Sort` (struct)
- `IntercomContracts2.Conversations.Search.Request.Create.Sort.Order` (enum)
- `IntercomContracts2.Conversations.Search.Request.CreateQuery` (struct)
- `IntercomContracts2.Conversations.SideConversations` (struct)
- `IntercomContracts2.Conversations.SideConversations.Interface` (protocol)
- `IntercomContracts2.Conversations.SideConversations.Request` (enum)
- `IntercomContracts2.Conversations.SideConversations.Request.ListQuery` (struct)
- `IntercomContracts2.Conversations.Stream` (struct)
- `IntercomContracts2.Conversations.Stream.Interface` (protocol)
- `IntercomContracts2.Conversations.Stream.Token` (struct)
- `IntercomContracts2.Conversations.Stream.Token.Interface` (protocol)
- `IntercomContracts2.Conversations.Stream.Token.Request` (enum)
- `IntercomContracts2.Conversations.Stream.Token.Request.Create` (struct)
- `IntercomContracts2.Conversations.Stream.Token.Request.DeleteQuery` (struct)
- `IntercomContracts2.Conversations.Tags` (struct)
- `IntercomContracts2.Conversations.Tags.Interface` (protocol)
- `IntercomContracts2.Conversations.Tags.Request` (enum)
- `IntercomContracts2.Conversations.Tags.Request.Create` (struct)
- `IntercomContracts2.Conversations.Tags.Request.Delete` (struct)
- `IntercomContracts2.Conversations.TeamHandlingSegments` (struct)
- `IntercomContracts2.Conversations.TeamHandlingSegments.Interface` (protocol)
- `IntercomContracts2.CustomObjectInstances` (struct)
- `IntercomContracts2.CustomObjectInstances.Interface` (protocol)
- `IntercomContracts2.CustomObjectInstances.Reply` (enum)
- `IntercomContracts2.CustomObjectInstances.Reply.GetCustomObjectTypeIdentifierCustomObjectInstanceId` (enum)
- `IntercomContracts2.CustomObjectInstances.Reply.GetCustomObjectTypeIdentifierQuery` (enum)
- `IntercomContracts2.CustomObjectInstances.Request` (enum)
- `IntercomContracts2.CustomObjectInstances.Request.Create` (struct)
- `IntercomContracts2.CustomObjectInstances.Request.Create.CustomAttributes` (enum)
- `IntercomContracts2.CustomObjectInstances.Request.DeleteCustomObjectTypeIdentifierQuery` (struct)
- `IntercomContracts2.CustomObjectInstances.Request.GetCustomObjectTypeIdentifierQuery` (struct)
- `IntercomContracts2.DataAttributes` (struct)
- `IntercomContracts2.DataAttributes.Interface` (protocol)
- `IntercomContracts2.DataAttributes.Request` (enum)
- `IntercomContracts2.DataAttributes.Request.Create` (struct)
- `IntercomContracts2.DataAttributes.Request.Create.DataType` (enum)
- `IntercomContracts2.DataAttributes.Request.Create.Model` (enum)
- `IntercomContracts2.DataAttributes.Request.Create.Options` (struct)
- `IntercomContracts2.DataAttributes.Request.GetQuery` (struct)
- `IntercomContracts2.DataAttributes.Request.GetQuery.Model` (enum)
- `IntercomContracts2.DataAttributes.Request.Update` (struct)
- `IntercomContracts2.DataAttributes.Request.Update.Options` (struct)
- `IntercomContracts2.DataConnectors` (struct)
- `IntercomContracts2.DataConnectors.ExecutionResults` (struct)
- `IntercomContracts2.DataConnectors.ExecutionResults.Interface` (protocol)
- `IntercomContracts2.DataConnectors.ExecutionResults.Request` (enum)
- `IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery` (struct)
- `IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.ErrorType` (enum)
- `IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.IncludeBodies` (enum)
- `IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.Success` (enum)
- `IntercomContracts2.DataConnectors.Interface` (protocol)
- `IntercomContracts2.DataConnectors.Request` (enum)
- `IntercomContracts2.DataConnectors.Request.Create` (struct)
- `IntercomContracts2.DataConnectors.Request.Create.Audiences` (enum)
- `IntercomContracts2.DataConnectors.Request.Create.DataInputs` (struct)
- `IntercomContracts2.DataConnectors.Request.Create.DataInputs.TypeValue` (enum)
- `IntercomContracts2.DataConnectors.Request.Create.Headers` (struct)
- `IntercomContracts2.DataConnectors.Request.Create.HttpMethod` (enum)
- `IntercomContracts2.DataConnectors.Request.GetDataConnectorIdQuery` (struct)
- `IntercomContracts2.DataConnectors.Request.GetDataConnectorIdQuery.StateVersion` (enum)
- `IntercomContracts2.DataConnectors.Request.GetQuery` (struct)
- `IntercomContracts2.DataConnectors.Request.Update` (struct)
- `IntercomContracts2.DataConnectors.Request.Update.Audiences` (enum)
- `IntercomContracts2.DataConnectors.Request.Update.DataInputs` (struct)
- `IntercomContracts2.DataConnectors.Request.Update.DataInputs.TypeValue` (enum)
- `IntercomContracts2.DataConnectors.Request.Update.Headers` (struct)
- `IntercomContracts2.DataConnectors.Request.Update.HttpMethod` (enum)
- `IntercomContracts2.DataConnectors.Request.Update.State` (enum)
- `IntercomContracts2.DataConnectors.Versions` (struct)
- `IntercomContracts2.DataConnectors.Versions.Interface` (protocol)
- `IntercomContracts2.DataConnectors.Versions.Request` (enum)
- `IntercomContracts2.DataConnectors.Versions.Request.GetDataConnectorIdQuery` (struct)
- `IntercomContracts2.DataConnectors.Versions.Request.Update` (struct)
- `IntercomContracts2.DynamicContents` (struct)
- `IntercomContracts2.DynamicContents.Interface` (protocol)
- `IntercomContracts2.DynamicContents.Request` (enum)
- `IntercomContracts2.DynamicContents.Request.Create` (struct)
- `IntercomContracts2.DynamicContents.Request.Create.ContentType` (enum)
- `IntercomContracts2.DynamicContents.Request.ListQuery` (struct)
- `IntercomContracts2.DynamicContents.Request.Update` (struct)
- `IntercomContracts2.Ecommerce` (struct)
- `IntercomContracts2.Ecommerce.Connectors` (struct)
- `IntercomContracts2.Ecommerce.Connectors.Interface` (protocol)
- `IntercomContracts2.Ecommerce.Connectors.Reply` (enum)
- `IntercomContracts2.Ecommerce.Connectors.Reply.CatalogReply` (enum)
- `IntercomContracts2.Ecommerce.Connectors.Request` (enum)
- `IntercomContracts2.Ecommerce.Connectors.Request.Catalog` (struct)
- `IntercomContracts2.Ecommerce.Connectors.Request.Catalog.Values` (struct)
- `IntercomContracts2.Ecommerce.Connectors.Request.Catalog.Values.Finalize` (enum)
- `IntercomContracts2.Ecommerce.Connectors.Request.Events` (struct)
- `IntercomContracts2.Ecommerce.Connectors.Request.Events.Data` (struct)
- `IntercomContracts2.Ecommerce.Connectors.Request.Events.TypeValue` (enum)
- `IntercomContracts2.Ecommerce.Interface` (protocol)
- `IntercomContracts2.Emails` (struct)
- `IntercomContracts2.Emails.Interface` (protocol)
- `IntercomContracts2.Events` (struct)
- `IntercomContracts2.Events.Interface` (protocol)
- `IntercomContracts2.Events.Reply` (enum)
- `IntercomContracts2.Events.Reply.Get` (enum)
- `IntercomContracts2.Events.Request` (enum)
- `IntercomContracts2.Events.Request.Create` (struct)
- `IntercomContracts2.Events.Request.Create.Metadata` (enum)
- `IntercomContracts2.Events.Request.GetQuery` (struct)
- `IntercomContracts2.Events.Request.GetQuery.Filter` (enum)
- `IntercomContracts2.Events.Request.GetQuery.Filter.AnonymousIdQueryParameter` (struct)
- `IntercomContracts2.Events.Request.GetQuery.Filter.EmailQueryParameter` (struct)
- `IntercomContracts2.Events.Request.GetQuery.Filter.IntercomUserIdQueryParameter` (struct)
- `IntercomContracts2.Events.Request.GetQuery.Filter.UserIdQueryParameter` (struct)
- `IntercomContracts2.Events.Request.GetQuery.TypeValue` (enum)
- `IntercomContracts2.Events.Summaries` (struct)
- `IntercomContracts2.Events.Summaries.Interface` (protocol)
- `IntercomContracts2.Events.Summaries.Request` (enum)
- `IntercomContracts2.Events.Summaries.Request.Create` (struct)
- `IntercomContracts2.Events.Summaries.Request.Create.EventSummaries` (struct)
- `IntercomContracts2.FinVoice` (struct)
- `IntercomContracts2.FinVoice.Collect` (struct)
- `IntercomContracts2.FinVoice.Collect.Interface` (protocol)
- `IntercomContracts2.FinVoice.Conversation` (struct)
- `IntercomContracts2.FinVoice.Conversation.Interface` (protocol)
- `IntercomContracts2.FinVoice.ExternalId` (struct)
- `IntercomContracts2.FinVoice.ExternalId.Interface` (protocol)
- `IntercomContracts2.FinVoice.Interface` (protocol)
- `IntercomContracts2.FinVoice.PhoneNumber` (struct)
- `IntercomContracts2.FinVoice.PhoneNumber.Interface` (protocol)
- `IntercomContracts2.FinVoice.Register` (struct)
- `IntercomContracts2.FinVoice.Register.Interface` (protocol)
- `IntercomContracts2.FinVoice.Register.Request` (enum)
- `IntercomContracts2.FinVoice.Register.Request.Create` (struct)
- `IntercomContracts2.FinVoice.Register.Request.Create.Data` (enum)
- `IntercomContracts2.FinVoice.Register.Request.Create.Source` (enum)
- `IntercomContracts2.Jobs` (struct)
- `IntercomContracts2.Jobs.Interface` (protocol)
- `IntercomContracts2.Jobs.Status` (struct)
- `IntercomContracts2.Jobs.Status.Interface` (protocol)
- `IntercomContracts2.Messages` (struct)
- `IntercomContracts2.Messages.Interface` (protocol)
- `IntercomContracts2.Messages.Request` (enum)
- `IntercomContracts2.Messages.Request.Create` (struct)
- `IntercomContracts2.Messages.Request.Create.Bcc` (enum)
- `IntercomContracts2.Messages.Request.Create.Cc` (enum)
- `IntercomContracts2.Messages.Request.Create.From` (struct)
- `IntercomContracts2.Messages.Request.Create.From.TypeValue` (enum)
- `IntercomContracts2.Messages.Request.Create.MessageType` (enum)
- `IntercomContracts2.Messages.Request.Create.To` (enum)
- `IntercomContracts2.Messages.Request.Create.To.WhatsAppRecipient` (struct)
- `IntercomContracts2.Messages.Status` (struct)
- `IntercomContracts2.Messages.Status.Interface` (protocol)
- `IntercomContracts2.Messages.Status.Request` (enum)
- `IntercomContracts2.Messages.Status.Request.ListQuery` (struct)
- `IntercomContracts2.Messages.Whatsapp` (struct)
- `IntercomContracts2.Messages.Whatsapp.Interface` (protocol)
- `IntercomContracts2.Messages.Whatsapp.Status` (struct)
- `IntercomContracts2.Messages.Whatsapp.Status.Interface` (protocol)
- `IntercomContracts2.Messages.Whatsapp.Status.Request` (enum)
- `IntercomContracts2.Messages.Whatsapp.Status.Request.GetQuery` (struct)
- `IntercomContracts2.News` (struct)
- `IntercomContracts2.News.Interface` (protocol)
- `IntercomContracts2.News.NewsItems` (struct)
- `IntercomContracts2.News.NewsItems.Interface` (protocol)
- `IntercomContracts2.News.NewsItems.Request` (enum)
- `IntercomContracts2.News.NewsItems.Request.Create` (struct)
- `IntercomContracts2.News.NewsItems.Request.Create.State` (enum)
- `IntercomContracts2.News.NewsItems.Request.ListQuery` (struct)
- `IntercomContracts2.News.NewsItems.Request.Update` (struct)
- `IntercomContracts2.News.NewsItems.Request.Update.State` (enum)
- `IntercomContracts2.News.Newsfeeds` (struct)
- `IntercomContracts2.News.Newsfeeds.Interface` (protocol)
- `IntercomContracts2.News.Newsfeeds.Items` (struct)
- `IntercomContracts2.News.Newsfeeds.Items.Interface` (protocol)
- `IntercomContracts2.News.Newsfeeds.Items.Request` (enum)
- `IntercomContracts2.News.Newsfeeds.Items.Request.ListQuery` (struct)
- `IntercomContracts2.News.Newsfeeds.Request` (enum)
- `IntercomContracts2.News.Newsfeeds.Request.ListQuery` (struct)
- `IntercomContracts2.Notes` (struct)
- `IntercomContracts2.Notes.Interface` (protocol)
- `IntercomContracts2.PhoneCallRedirects` (struct)
- `IntercomContracts2.PhoneCallRedirects.Interface` (protocol)
- `IntercomContracts2.PhoneCallRedirects.Request` (enum)
- `IntercomContracts2.PhoneCallRedirects.Request.Create` (struct)
- `IntercomContracts2.PhoneCallRedirects.Request.Create.CustomAttributes` (enum)
- `IntercomContracts2.Roles` (struct)
- `IntercomContracts2.Roles.Interface` (protocol)
- `IntercomContracts2.Segments` (struct)
- `IntercomContracts2.Segments.Interface` (protocol)
- `IntercomContracts2.Segments.Request` (enum)
- `IntercomContracts2.Segments.Request.GetQuery` (struct)
- `IntercomContracts2.Segments.Request.GetSegmentIdQuery` (struct)
- `IntercomContracts2.SlaRules` (struct)
- `IntercomContracts2.SlaRules.Interface` (protocol)
- `IntercomContracts2.SubscriptionTypes` (struct)
- `IntercomContracts2.SubscriptionTypes.Interface` (protocol)
- `IntercomContracts2.Tags` (struct)
- `IntercomContracts2.Tags.Interface` (protocol)
- `IntercomContracts2.Tags.Reply` (enum)
- `IntercomContracts2.Tags.Reply.GetQuery` (enum)
- `IntercomContracts2.Tags.Request` (enum)
- `IntercomContracts2.Tags.Request.CreateBody` (enum)
- `IntercomContracts2.Tags.Request.GetQuery` (struct)
- `IntercomContracts2.Tags.Request.GetQuery.TaggableType` (enum)
- `IntercomContracts2.Tags.Request.Update` (struct)
- `IntercomContracts2.Teams` (struct)
- `IntercomContracts2.Teams.Interface` (protocol)
- `IntercomContracts2.Teams.Metrics` (struct)
- `IntercomContracts2.Teams.Metrics.Interface` (protocol)
- `IntercomContracts2.Teams.Metrics.Request` (enum)
- `IntercomContracts2.Teams.Metrics.Request.GetQuery` (struct)
- `IntercomContracts2.TicketStates` (struct)
- `IntercomContracts2.TicketStates.Interface` (protocol)
- `IntercomContracts2.TicketTypes` (struct)
- `IntercomContracts2.TicketTypes.Attributes` (struct)
- `IntercomContracts2.TicketTypes.Attributes.Interface` (protocol)
- `IntercomContracts2.TicketTypes.Attributes.Request` (enum)
- `IntercomContracts2.TicketTypes.Attributes.Request.Create` (struct)
- `IntercomContracts2.TicketTypes.Attributes.Request.Create.DataType` (enum)
- `IntercomContracts2.TicketTypes.Attributes.Request.Update` (struct)
- `IntercomContracts2.TicketTypes.Interface` (protocol)
- `IntercomContracts2.TicketTypes.Request` (enum)
- `IntercomContracts2.TicketTypes.Request.Create` (struct)
- `IntercomContracts2.TicketTypes.Request.Create.Category` (enum)
- `IntercomContracts2.TicketTypes.Request.Update` (struct)
- `IntercomContracts2.TicketTypes.Request.Update.Category` (enum)
- `IntercomContracts2.Tickets` (struct)
- `IntercomContracts2.Tickets.Enqueue` (struct)
- `IntercomContracts2.Tickets.Enqueue.Interface` (protocol)
- `IntercomContracts2.Tickets.Enqueue.Request` (enum)
- `IntercomContracts2.Tickets.Enqueue.Request.Create` (struct)
- `IntercomContracts2.Tickets.Enqueue.Request.Create.Assignment` (struct)
- `IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts` (enum)
- `IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.Email` (struct)
- `IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.ExternalId` (struct)
- `IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.Id` (struct)
- `IntercomContracts2.Tickets.Enqueue.Request.Create.TicketAttributes` (enum)
- `IntercomContracts2.Tickets.Interface` (protocol)
- `IntercomContracts2.Tickets.LinkedConversations` (struct)
- `IntercomContracts2.Tickets.LinkedConversations.Interface` (protocol)
- `IntercomContracts2.Tickets.LinkedConversations.Request` (enum)
- `IntercomContracts2.Tickets.LinkedConversations.Request.Create` (struct)
- `IntercomContracts2.Tickets.Request` (enum)
- `IntercomContracts2.Tickets.Request.ChangeType` (struct)
- `IntercomContracts2.Tickets.Request.Create` (struct)
- `IntercomContracts2.Tickets.Request.Create.Assignment` (struct)
- `IntercomContracts2.Tickets.Request.Create.Contacts` (enum)
- `IntercomContracts2.Tickets.Request.Create.Contacts.Email` (struct)
- `IntercomContracts2.Tickets.Request.Create.Contacts.ExternalId` (struct)
- `IntercomContracts2.Tickets.Request.Create.Contacts.Id` (struct)
- `IntercomContracts2.Tickets.Request.Create.TicketAttributes` (enum)
- `IntercomContracts2.Tickets.Request.Reply` (struct)
- `IntercomContracts2.Tickets.Request.Reply.AttachmentUrls` (enum)
- `IntercomContracts2.Tickets.Request.Reply.MessageType` (enum)
- `IntercomContracts2.Tickets.Request.Reply.ReplyOptions` (enum)
- `IntercomContracts2.Tickets.Request.Reply.ReplyOptions.ContactQuickReply` (struct)
- `IntercomContracts2.Tickets.Request.Reply.ReplyOptions.QuickReplyOptions` (struct)
- `IntercomContracts2.Tickets.Request.Reply.TypeValue` (enum)
- `IntercomContracts2.Tickets.Request.Update` (struct)
- `IntercomContracts2.Tickets.Search` (struct)
- `IntercomContracts2.Tickets.Search.Interface` (protocol)
- `IntercomContracts2.Tickets.Search.Request` (enum)
- `IntercomContracts2.Tickets.Search.Request.Create` (struct)
- `IntercomContracts2.Tickets.Search.Request.Create.Query` (enum)
- `IntercomContracts2.Tickets.Search.Request.Create.Sort` (struct)
- `IntercomContracts2.Tickets.Search.Request.Create.Sort.Order` (enum)
- `IntercomContracts2.Tickets.Tags` (struct)
- `IntercomContracts2.Tickets.Tags.Interface` (protocol)
- `IntercomContracts2.Tickets.Tags.Request` (enum)
- `IntercomContracts2.Tickets.Tags.Request.Create` (struct)
- `IntercomContracts2.Tickets.Tags.Request.Delete` (struct)
- `IntercomContracts2.Visitors` (struct)
- `IntercomContracts2.Visitors.Convert` (struct)
- `IntercomContracts2.Visitors.Convert.Interface` (protocol)
- `IntercomContracts2.Visitors.Convert.Request` (enum)
- `IntercomContracts2.Visitors.Convert.Request.Create` (struct)
- `IntercomContracts2.Visitors.Convert.Request.Create.User` (struct)
- `IntercomContracts2.Visitors.Convert.Request.Create.Visitor` (struct)
- `IntercomContracts2.Visitors.Interface` (protocol)
- `IntercomContracts2.Visitors.Request` (enum)
- `IntercomContracts2.Visitors.Request.GetQuery` (struct)
- `IntercomContracts2.Visitors.Request.Update` (struct)
- `IntercomContracts2.Visitors.Request.Update.CustomAttributes` (enum)

### Intercom_Test_Support

- `IntercomContracts.API.Laws` (enum)

### Intercom_Types

- `Intercom.ActivityLog` (struct)
- `Intercom.ActivityLog.ActivityType` (enum)
- `Intercom.ActivityLog.PerformedBy` (struct)
- `Intercom.ActivityLogList` (struct)
- `Intercom.Admin` (struct)
- `Intercom.Admin.Avatar` (struct)
- `Intercom.Admin.Role` (struct)
- `Intercom.AdminList` (struct)
- `Intercom.AdminReplyConversationRequest` (struct)
- `Intercom.AdminReplyConversationRequest.MessageType` (enum)
- `Intercom.AdminReplyConversationRequest.TypeValue` (enum)
- `Intercom.AdminWithApp` (struct)
- `Intercom.AdminWithApp.Avatar` (struct)
- `Intercom.AdminWithApp.Role` (struct)
- `Intercom.AiAgent` (struct)
- `Intercom.AiAgent.LastAnswerType` (enum)
- `Intercom.AiAgent.ResolutionState` (enum)
- `Intercom.AiAgent.SourceType` (enum)
- `Intercom.Article` (struct)
- `Intercom.Article.HelpCenterAudience` (enum)
- `Intercom.Article.State` (enum)
- `Intercom.Article.TypeValue` (enum)
- `Intercom.ArticleList` (struct)
- `Intercom.ArticleListItem` (struct)
- `Intercom.ArticleListItem.HelpCenterAudience` (enum)
- `Intercom.ArticleListItem.State` (enum)
- `Intercom.ArticleListItem.TypeValue` (enum)
- `Intercom.ArticleSearchResponse` (struct)
- `Intercom.ArticleSearchResponse.Data` (struct)
- `Intercom.ArticleTranslatedContent` (struct)
- `Intercom.ArticleVersionList` (struct)
- `Intercom.Audience` (struct)
- `Intercom.AudienceList` (struct)
- `Intercom.AuthTokenList` (struct)
- `Intercom.AuthTokenList.Pages` (struct)
- `Intercom.AuthTokenList.Pages.Next` (struct)
- `Intercom.AwayStatusReasonList` (struct)
- `Intercom.BannerList` (struct)
- `Intercom.BotReplyConversationRequest` (struct)
- `Intercom.BotReplyConversationRequest.MessageType` (enum)
- `Intercom.BotReplyConversationRequest.TypeValue` (enum)
- `Intercom.BrandList` (struct)
- `Intercom.Call` (struct)
- `Intercom.CallList` (struct)
- `Intercom.Collection` (struct)
- `Intercom.CollectionList` (struct)
- `Intercom.Company` (struct)
- `Intercom.Company.CustomAttributes` (enum)
- `Intercom.Company.Notes` (struct)
- `Intercom.Company.Plan` (struct)
- `Intercom.Company.Segments` (struct)
- `Intercom.Company.Tags` (struct)
- `Intercom.CompanyAttachedContacts` (struct)
- `Intercom.CompanyAttachedSegments` (struct)
- `Intercom.CompanyList` (struct)
- `Intercom.CompanyScroll` (struct)
- `Intercom.CompanySearchResponse` (struct)
- `Intercom.CompanyUserList` (struct)
- `Intercom.Contact` (struct)
- `Intercom.ContactActivityList` (struct)
- `Intercom.ContactActivityList.Pages` (struct)
- `Intercom.ContactActivityList.Pages.Next` (struct)
- `Intercom.ContactAttachedCompanies` (struct)
- `Intercom.ContactCompanies` (struct)
- `Intercom.ContactList` (struct)
- `Intercom.ContactNotes` (struct)
- `Intercom.ContactReplyConversationRequest` (enum)
- `Intercom.ContactReplyEmailRequest` (struct)
- `Intercom.ContactReplyEmailRequest.MessageType` (enum)
- `Intercom.ContactReplyEmailRequest.ReplyOptions` (struct)
- `Intercom.ContactReplyEmailRequest.TypeValue` (enum)
- `Intercom.ContactReplyIntercomUserIdRequest` (struct)
- `Intercom.ContactReplyIntercomUserIdRequest.MessageType` (enum)
- `Intercom.ContactReplyIntercomUserIdRequest.ReplyOptions` (struct)
- `Intercom.ContactReplyIntercomUserIdRequest.TypeValue` (enum)
- `Intercom.ContactReplyUserIdRequest` (struct)
- `Intercom.ContactReplyUserIdRequest.MessageType` (enum)
- `Intercom.ContactReplyUserIdRequest.ReplyOptions` (struct)
- `Intercom.ContactReplyUserIdRequest.TypeValue` (enum)
- `Intercom.ContactSegments` (struct)
- `Intercom.ContactSocialProfiles` (struct)
- `Intercom.ContactSubscriptionTypes` (struct)
- `Intercom.ContactTags` (struct)
- `Intercom.ContentImportSourcesList` (struct)
- `Intercom.ContentSearchArticleItem` (struct)
- `Intercom.ContentSearchArticleItem.TypeValue` (enum)
- `Intercom.ContentSearchResponse` (struct)
- `Intercom.ContentSearchResponse.Pages` (struct)
- `Intercom.ContentSearchResult` (enum)
- `Intercom.ContentSnippetList` (struct)
- `Intercom.ContentSourcesList` (struct)
- `Intercom.Conversation` (struct)
- `Intercom.Conversation.Channel` (struct)
- `Intercom.Conversation.Priority` (enum)
- `Intercom.Conversation.State` (enum)
- `Intercom.ConversationAttribute` (enum)
- `Intercom.ConversationAttributeList` (struct)
- `Intercom.ConversationAttributeListType` (struct)
- `Intercom.ConversationContacts` (struct)
- `Intercom.ConversationList` (struct)
- `Intercom.ConversationListItem` (struct)
- `Intercom.ConversationListItem.Channel` (struct)
- `Intercom.ConversationListItem.Priority` (enum)
- `Intercom.ConversationListItem.State` (enum)
- `Intercom.ConversationListItem.Ticket` (struct)
- `Intercom.ConversationListItem.Ticket.CustomAttributes` (struct)
- `Intercom.ConversationListItem.Ticket.CustomAttributes.Value` (enum)
- `Intercom.ConversationListItem.Topics` (struct)
- `Intercom.ConversationListItem.Topics.TopicsValue` (struct)
- `Intercom.ConversationPart` (struct)
- `Intercom.ConversationPart.Receipts` (struct)
- `Intercom.ConversationPart.Receipts.OverallState` (enum)
- `Intercom.ConversationPart.Receipts.Recipients` (struct)
- `Intercom.ConversationPart.Receipts.Recipients.ErrorCode` (enum)
- `Intercom.ConversationPart.Receipts.Recipients.ParticipantType` (enum)
- `Intercom.ConversationPart.Receipts.Recipients.State` (enum)
- `Intercom.ConversationPart.State` (enum)
- `Intercom.ConversationPart.Translations` (struct)
- `Intercom.ConversationParts` (struct)
- `Intercom.ConversationParts.Pages` (struct)
- `Intercom.ConversationRating` (struct)
- `Intercom.ConversationRating.Teammate` (struct)
- `Intercom.ConversationRating.Teammate.TypeValue` (enum)
- `Intercom.ConversationScorecard` (struct)
- `Intercom.ConversationScorecard.ReviewStatus` (enum)
- `Intercom.ConversationScorecardEvaluator` (struct)
- `Intercom.ConversationScorecardEvaluator.Result` (struct)
- `Intercom.ConversationScorecardNote` (struct)
- `Intercom.ConversationSource` (struct)
- `Intercom.ConversationSource.Recipients` (struct)
- `Intercom.ConversationSource.ReplyTo` (struct)
- `Intercom.ConversationStatistics` (struct)
- `Intercom.ConversationTeammates` (struct)
- `Intercom.CreateConversationAttributeListRequest` (struct)
- `Intercom.CreateConversationAttributeListRequest.DataType` (enum)
- `Intercom.CreateConversationAttributeRequest` (enum)
- `Intercom.CustomAttributes` (struct)
- `Intercom.CustomAttributes.Additional` (enum)
- `Intercom.CustomObjectInstanceList` (struct)
- `Intercom.CustomObjectInstancesPaginatedList` (struct)
- `Intercom.DataAttributeList` (struct)
- `Intercom.DataConnectorExecutionResultList` (struct)
- `Intercom.DataConnectorExecutionResultList.Pages` (struct)
- `Intercom.DataConnectorExecutionResultList.Pages.Next` (struct)
- `Intercom.DataConnectorList` (struct)
- `Intercom.DataConnectorList.Pages` (struct)
- `Intercom.DataConnectorList.Pages.Next` (struct)
- `Intercom.DataConnectorVersionList` (struct)
- `Intercom.DataConnectorVersionList.Pages` (struct)
- `Intercom.DataConnectorVersionList.Pages.Next` (struct)
- `Intercom.DataEventList` (struct)
- `Intercom.DataEventList.Pages` (struct)
- `Intercom.DataEventSummary` (struct)
- `Intercom.DeletedContactList` (struct)
- `Intercom.DeletedContactList.Pages` (struct)
- `Intercom.DeletedConversationList` (struct)
- `Intercom.DynamicContent` (struct)
- `Intercom.DynamicContent.ContentType` (enum)
- `Intercom.DynamicContentList` (struct)
- `Intercom.EcommerceOrderEventOrder` (struct)
- `Intercom.EcommerceOrderEventOrder.Customer` (struct)
- `Intercom.EcommerceOrderEventOrder.Status` (enum)
- `Intercom.EcommerceProductEventProduct` (struct)
- `Intercom.EcommerceProductEventProduct.AvailableOptions` (struct)
- `Intercom.EcommerceProductEventProduct.CategoryPath` (enum)
- `Intercom.EcommerceProductEventProduct.Collections` (enum)
- `Intercom.EcommerceProductEventProduct.Collections.Object` (struct)
- `Intercom.EmailList` (struct)
- `Intercom.EmailMessageMetadata` (struct)
- `Intercom.EventDetails` (enum)
- `Intercom.ExternalPage` (struct)
- `Intercom.ExternalPage.TypeValue` (enum)
- `Intercom.ExternalPagesList` (struct)
- `Intercom.Failure` (enum)
- `Intercom.Failure.Explanation` (struct)
- `Intercom.Failure.Explanation.Detail` (struct)
- `Intercom.Failure.Refusal` (struct)
- `Intercom.Failure.Refusal.Body` (typealias)
- `Intercom.Failure.Refusal.Buffer` (typealias)
- `Intercom.Failure.Refusal.Failure` (typealias)
- `Intercom.Failure.Refusal.Input` (typealias)
- `Intercom.Failure.Refusal.Output` (typealias)
- `Intercom.FinAgentConversationMetadata` (struct)
- `Intercom.GroupTranslatedContent` (struct)
- `Intercom.HandlingEvent` (struct)
- `Intercom.HandlingEvent.TypeValue` (enum)
- `Intercom.HandlingEventList` (struct)
- `Intercom.HelpCenterList` (struct)
- `Intercom.HelpCenterRedirectList` (struct)
- `Intercom.HitlEventList` (struct)
- `Intercom.InternalArticle` (struct)
- `Intercom.InternalArticleList` (struct)
- `Intercom.InternalArticleListItem` (struct)
- `Intercom.InternalArticleSearchResponse` (struct)
- `Intercom.LinkedObjectList` (struct)
- `Intercom.MacroList` (struct)
- `Intercom.MacroList.Pages` (struct)
- `Intercom.MacroList.Pages.Next` (struct)
- `Intercom.MergeHistoryList` (struct)
- `Intercom.MergePreviewAllowed` (struct)
- `Intercom.MergePreviewAllowed.Allowed` (enum)
- `Intercom.MergePreviewAttributeChanges` (struct)
- `Intercom.MergePreviewBlocked` (struct)
- `Intercom.MergePreviewBlocked.Allowed` (enum)
- `Intercom.MergePreviewResponse` (enum)
- `Intercom.MergePreviewSummary` (struct)
- `Intercom.Message` (struct)
- `Intercom.Message.MessageType` (enum)
- `Intercom.MultipleFilterSearchRequest` (struct)
- `Intercom.MultipleFilterSearchRequest.Operator` (enum)
- `Intercom.MultipleFilterSearchRequest.Value` (enum)
- `Intercom.NewsItem` (struct)
- `Intercom.NewsItem.State` (enum)
- `Intercom.Note` (struct)
- `Intercom.Note.Author` (struct)
- `Intercom.Note.Author.Avatar` (struct)
- `Intercom.Note.Author.Role` (struct)
- `Intercom.Note.Company` (struct)
- `Intercom.Note.Contact` (struct)
- `Intercom.NoteList` (struct)
- `Intercom.OfficeHoursException` (struct)
- `Intercom.OfficeHoursException.ExceptionType` (enum)
- `Intercom.OfficeHoursExceptionList` (struct)
- `Intercom.OfficeHoursSchedule` (struct)
- `Intercom.OfficeHoursScheduleList` (struct)
- `Intercom.PaginatedResponse` (struct)
- `Intercom.PaginatedResponse.Data` (enum)
- `Intercom.ReplyConversationRequest` (enum)
- `Intercom.RoleList` (struct)
- `Intercom.SegmentList` (struct)
- `Intercom.SideConversationList` (struct)
- `Intercom.SideConversationList.Pages` (struct)
- `Intercom.SideConversationSummary` (struct)
- `Intercom.SlaRuleList` (struct)
- `Intercom.SourceEmailMessageMetadata` (struct)
- `Intercom.SubscriptionType` (struct)
- `Intercom.SubscriptionType.ConsentType` (enum)
- `Intercom.SubscriptionType.ContentTypes` (enum)
- `Intercom.SubscriptionType.State` (enum)
- `Intercom.SubscriptionTypeList` (struct)
- `Intercom.TagList` (struct)
- `Intercom.Tags` (struct)
- `Intercom.Team` (struct)
- `Intercom.TeamHandlingSegmentList` (struct)
- `Intercom.TeamList` (struct)
- `Intercom.TeamMetricList` (struct)
- `Intercom.Ticket` (struct)
- `Intercom.Ticket.Category` (enum)
- `Intercom.Ticket.TicketAttributes` (enum)
- `Intercom.Ticket.TypeValue` (enum)
- `Intercom.TicketContacts` (struct)
- `Intercom.TicketList` (struct)
- `Intercom.TicketPart` (struct)
- `Intercom.TicketPart.PreviousTicketState` (enum)
- `Intercom.TicketPart.TicketState` (enum)
- `Intercom.TicketPart.Translations` (struct)
- `Intercom.TicketPart.UpdatedAttributeData` (struct)
- `Intercom.TicketPart.UpdatedAttributeData.Attribute` (struct)
- `Intercom.TicketPart.UpdatedAttributeData.Attribute.TypeValue` (enum)
- `Intercom.TicketPart.UpdatedAttributeData.Value` (struct)
- `Intercom.TicketPart.UpdatedAttributeData.Value.Id` (enum)
- `Intercom.TicketPart.UpdatedAttributeData.Value.Label` (enum)
- `Intercom.TicketPart.UpdatedAttributeData.Value.TypeValue` (enum)
- `Intercom.TicketParts` (struct)
- `Intercom.TicketReply` (struct)
- `Intercom.TicketReply.PartType` (enum)
- `Intercom.TicketReply.Translations` (struct)
- `Intercom.TicketStateList` (struct)
- `Intercom.TicketType` (struct)
- `Intercom.TicketType.Category` (enum)
- `Intercom.TicketType.TicketStates` (struct)
- `Intercom.TicketTypeAttributeList` (struct)
- `Intercom.TicketTypeList` (struct)
- `Intercom.WhatsappMessageStatusList` (struct)
- `Intercom.WhatsappMessageStatusList.Events` (struct)
- `Intercom.WhatsappMessageStatusList.Events.Status` (enum)
- `Intercom.WhatsappMessageStatusList.Events.TypeValue` (enum)
- `Intercom.WhatsappMessageStatusList.Pages` (struct)
- `Intercom.WhatsappMessageStatusList.Pages.Next` (struct)
- `Intercom.WhatsappMessageStatusList.Pages.TypeValue` (enum)
- `Intercom.WhatsappMessageStatusList.TypeValue` (enum)
- `Intercom.WorkflowExport` (struct)
- `Intercom.WorkflowExport.Workflow` (struct)
- `Intercom.WorkflowExport.Workflow.State` (enum)

### Intercom_Types_1

- `Intercom` (enum)
- `Intercom.ActivityLogEventTypeList` (struct)
- `Intercom.ActivityLogMetadata` (struct)
- `Intercom.ActivityLogMetadata.Changes` (struct)
- `Intercom.ActivityLogMetadata.Team` (struct)
- `Intercom.AddressableList` (struct)
- `Intercom.AdminPriorityLevel` (struct)
- `Intercom.AiAgentEventOtpEmailVerificationFailed` (struct)
- `Intercom.AiAgentEventOtpEmailVerificationFailed.Event` (struct)
- `Intercom.AiAgentEventOtpEmailVerificationFailed.Event.Data` (struct)
- `Intercom.AiAgentEventOtpEmailVerificationFailed.Event.Data.OtpEmailVerificationFailed` (struct)
- `Intercom.AiCallResponse` (struct)
- `Intercom.AiCallResponse.Data` (enum)
- `Intercom.AiTopicSubtopic` (struct)
- `Intercom.Alternatives` (struct)
- `Intercom.Alternatives.Buffer` (typealias)
- `Intercom.Alternatives.Failure` (typealias)
- `Intercom.Alternatives.Input` (typealias)
- `Intercom.ApiTemplate` (struct)
- `Intercom.ApiTemplate.Auth` (struct)
- `Intercom.ApiTemplate.BodyFormat` (enum)
- `Intercom.ApiTemplate.Item` (struct)
- `Intercom.ApiTemplate.Item.NodeValues` (enum)
- `Intercom.ApiTemplate.Mapping` (struct)
- `Intercom.ApiTemplate.Mapping.Body` (enum)
- `Intercom.ApiTemplate.Mapping.Id` (enum)
- `Intercom.ApiTemplate.Mapping.ItemId` (enum)
- `Intercom.ApiTemplate.Mapping.Title` (enum)
- `Intercom.ApiTemplate.Mapping.UpdatedAt` (enum)
- `Intercom.ApiTemplate.Tree` (struct)
- `Intercom.ApiTemplate.Tree.ChildCalls` (struct)
- `Intercom.ApiTemplate.Tree.ChildCalls.NodeValues` (enum)
- `Intercom.ApiTemplate.Tree.ChildCalls.Nodes` (enum)
- `Intercom.ApiTemplate.Tree.ChildCalls.Paging` (struct)
- `Intercom.ApiTemplate.Tree.ChildCalls.Paging.NextCursor` (enum)
- `Intercom.ApiTemplate.Tree.ChildCalls.Paging.PageCount` (enum)
- `Intercom.ApiTemplate.Tree.ChildCalls.Paging.Style` (enum)
- `Intercom.ApiTemplate.Tree.ChildCalls.Paging.Total` (enum)
- `Intercom.ApiTemplate.Tree.Nodes` (enum)
- `Intercom.ApiTemplate.Tree.Paging` (struct)
- `Intercom.ApiTemplate.Tree.Paging.NextCursor` (enum)
- `Intercom.ApiTemplate.Tree.Paging.PageCount` (enum)
- `Intercom.ApiTemplate.Tree.Paging.Style` (enum)
- `Intercom.ApiTemplate.Tree.Paging.Total` (enum)
- `Intercom.ApiTemplateSource` (struct)
- `Intercom.ApiTemplateSource.LatestSync` (struct)
- `Intercom.ApiTemplateSource.LatestSync.Status` (enum)
- `Intercom.ApiTemplateSource.Template` (struct)
- `Intercom.ApiTemplateSource.Template.Auth` (struct)
- `Intercom.ApiTemplateSource.Template.BodyFormat` (enum)
- `Intercom.ApiTemplateSource.Template.Item` (struct)
- `Intercom.ApiTemplateSource.Template.Item.NodeValues` (enum)
- `Intercom.ApiTemplateSource.Template.Mapping` (struct)
- `Intercom.ApiTemplateSource.Template.Mapping.Body` (enum)
- `Intercom.ApiTemplateSource.Template.Mapping.Id` (enum)
- `Intercom.ApiTemplateSource.Template.Mapping.ItemId` (enum)
- `Intercom.ApiTemplateSource.Template.Mapping.Title` (enum)
- `Intercom.ApiTemplateSource.Template.Mapping.UpdatedAt` (enum)
- `Intercom.ApiTemplateSource.Template.Tree` (struct)
- `Intercom.ApiTemplateSource.Template.Tree.ChildCalls` (struct)
- `Intercom.ApiTemplateSource.Template.Tree.ChildCalls.NodeValues` (enum)
- `Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Nodes` (enum)
- `Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging` (struct)
- `Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.NextCursor` (enum)
- `Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.PageCount` (enum)
- `Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.Style` (enum)
- `Intercom.ApiTemplateSource.Template.Tree.ChildCalls.Paging.Total` (enum)
- `Intercom.ApiTemplateSource.Template.Tree.Nodes` (enum)
- `Intercom.ApiTemplateSource.Template.Tree.Paging` (struct)
- `Intercom.ApiTemplateSource.Template.Tree.Paging.NextCursor` (enum)
- `Intercom.ApiTemplateSource.Template.Tree.Paging.PageCount` (enum)
- `Intercom.ApiTemplateSource.Template.Tree.Paging.Style` (enum)
- `Intercom.ApiTemplateSource.Template.Tree.Paging.Total` (enum)
- `Intercom.ApiTemplateSource.TypeValue` (enum)
- `Intercom.App` (struct)
- `Intercom.ArticleContent` (struct)
- `Intercom.ArticleContent.State` (enum)
- `Intercom.ArticleSearchHighlights` (struct)
- `Intercom.ArticleSearchHighlights.HighlightedSummary` (struct)
- `Intercom.ArticleSearchHighlights.HighlightedSummary.TypeValue` (enum)
- `Intercom.ArticleSearchHighlights.HighlightedTitle` (struct)
- `Intercom.ArticleSearchHighlights.HighlightedTitle.TypeValue` (enum)
- `Intercom.ArticleStatistics` (struct)
- `Intercom.ArticleStatistics.TypeValue` (enum)
- `Intercom.ArticleVersion` (struct)
- `Intercom.ArticleVersion.State` (enum)
- `Intercom.ArticleVersionSummary` (struct)
- `Intercom.ArticleVersionSummary.State` (enum)
- `Intercom.AssignConversationRequest` (struct)
- `Intercom.AssignConversationRequest.MessageType` (enum)
- `Intercom.AssignConversationRequest.TypeValue` (enum)
- `Intercom.AuthToken` (struct)
- `Intercom.AwayStatusReason` (struct)
- `Intercom.AwayStatusReason.AssociatedToPhoneStatus` (enum)
- `Intercom.Banner` (struct)
- `Intercom.Banner.Action` (struct)
- `Intercom.Banner.Action.ReactionSet` (struct)
- `Intercom.BannerDismiss` (struct)
- `Intercom.Brand` (struct)
- `Intercom.CallSummary` (struct)
- `Intercom.CallTranscriptTurn` (struct)
- `Intercom.CallTranscriptTurn.ArticleSources` (struct)
- `Intercom.CallTranscriptTurn.EndTime` (enum)
- `Intercom.CallTranscriptTurn.StartTime` (enum)
- `Intercom.CallTranscriptTurn.TriggeredGuidance` (struct)
- `Intercom.Choices` (struct)
- `Intercom.Choices.Buffer` (typealias)
- `Intercom.Choices.Failure` (typealias)
- `Intercom.Choices.Input` (typealias)
- `Intercom.CloseConversationRequest` (struct)
- `Intercom.CloseConversationRequest.MessageType` (enum)
- `Intercom.CloseConversationRequest.TypeValue` (enum)
- `Intercom.CompaniesBulkJob` (struct)
- `Intercom.CompaniesBulkJob.State` (enum)
- `Intercom.CompaniesBulkJob.Tasks` (struct)
- `Intercom.CompaniesBulkJob.Tasks.State` (enum)
- `Intercom.CompanyData` (struct)
- `Intercom.CompanyNote` (struct)
- `Intercom.ContactActivity` (struct)
- `Intercom.ContactActivity.EventType` (enum)
- `Intercom.ContactArchived` (struct)
- `Intercom.ContactBlocked` (struct)
- `Intercom.ContactDeleted` (struct)
- `Intercom.ContactLocation` (struct)
- `Intercom.ContactReference` (struct)
- `Intercom.ContactUnarchived` (struct)
- `Intercom.ContactsBulkJob` (struct)
- `Intercom.ContactsBulkJob.State` (enum)
- `Intercom.ContactsBulkJob.Tasks` (struct)
- `Intercom.ContactsBulkJob.Tasks.State` (enum)
- `Intercom.ContentBulkActionResponse` (struct)
- `Intercom.ContentImportSource` (struct)
- `Intercom.ContentImportSource.Status` (enum)
- `Intercom.ContentImportSource.SyncBehavior` (enum)
- `Intercom.ContentImportSource.TypeValue` (enum)
- `Intercom.ContentSearchArticleContentItem` (struct)
- `Intercom.ContentSearchDefaultItem` (struct)
- `Intercom.ContentSearchDefaultItem.TypeValue` (enum)
- `Intercom.ContentSnippet` (struct)
- `Intercom.ContentSource` (struct)
- `Intercom.ContentSource.ContentType` (enum)
- `Intercom.ConversationAttachmentFiles` (struct)
- `Intercom.ConversationAttributeBooleanType` (struct)
- `Intercom.ConversationAttributeDatetimeType` (struct)
- `Intercom.ConversationAttributeDecimalType` (struct)
- `Intercom.ConversationAttributeFilesType` (struct)
- `Intercom.ConversationAttributeIntegerType` (struct)
- `Intercom.ConversationAttributeOption` (struct)
- `Intercom.ConversationAttributeRelationshipType` (struct)
- `Intercom.ConversationAttributeRelationshipType.Reference` (struct)
- `Intercom.ConversationAttributeRelationshipType.Reference.TypeValue` (enum)
- `Intercom.ConversationAttributeStringType` (struct)
- `Intercom.ConversationAttributeUpdatedByAdmin` (struct)
- `Intercom.ConversationAttributeUpdatedByAdmin.Attribute` (struct)
- `Intercom.ConversationAttributeUpdatedByAdmin.Value` (struct)
- `Intercom.ConversationAttributeUpdatedByUser` (struct)
- `Intercom.ConversationAttributeUpdatedByUser.Attribute` (struct)
- `Intercom.ConversationAttributeUpdatedByUser.Value` (struct)
- `Intercom.ConversationAttributeUpdatedByWorkflow` (struct)
- `Intercom.ConversationAttributeUpdatedByWorkflow.Attribute` (struct)
- `Intercom.ConversationAttributeUpdatedByWorkflow.Value` (struct)
- `Intercom.ConversationAttributeUpdatedByWorkflow.Workflow` (struct)
- `Intercom.ConversationDeleted` (struct)
- `Intercom.ConversationDeleted.Object` (enum)
- `Intercom.ConversationExternalReference` (struct)
- `Intercom.ConversationFirstContactReply` (struct)
- `Intercom.ConversationMonitorEvaluation` (struct)
- `Intercom.ConversationPartAuthor` (struct)
- `Intercom.ConversationPartMetadata` (struct)
- `Intercom.ConversationPartMetadata.QuickReplyOptions` (struct)
- `Intercom.ConversationParticipantsResponse` (struct)
- `Intercom.ConversationParticipantsResponse.Customers` (struct)
- `Intercom.ConversationResponseTime` (struct)
- `Intercom.ConversationScorecardEvaluatorReason` (struct)
- `Intercom.ConversationScorecardNoteAuthor` (struct)
- `Intercom.ConversationScorecardNoteAuthor.TypeValue` (enum)
- `Intercom.ConversationScorecardReviewedTeammate` (struct)
- `Intercom.ConversationScorecardReviewedTeammate.TypeValue` (enum)
- `Intercom.ConversationScorecardReviewer` (struct)
- `Intercom.ConversationScorecardReviewer.TypeValue` (enum)
- `Intercom.ConversationScorecardRevisedBy` (struct)
- `Intercom.ConversationScorecardRevisedBy.TypeValue` (enum)
- `Intercom.ConversationScorecardSubmittedBy` (struct)
- `Intercom.ConversationScorecardSubmittedBy.TypeValue` (enum)
- `Intercom.ConversationSourceAuthor` (struct)
- `Intercom.ConversationStreamToken` (struct)
- `Intercom.ConversationStreamToken.Links` (struct)
- `Intercom.ConversationStreamToken.Links.Revoke` (struct)
- `Intercom.ConversationStreamToken.Links.SelfValue` (struct)
- `Intercom.ConversationStreamToken.Stream` (struct)
- `Intercom.CreateConversationAttributeBooleanRequest` (struct)
- `Intercom.CreateConversationAttributeBooleanRequest.DataType` (enum)
- `Intercom.CreateConversationAttributeDatetimeRequest` (struct)
- `Intercom.CreateConversationAttributeDatetimeRequest.DataType` (enum)
- `Intercom.CreateConversationAttributeDecimalRequest` (struct)
- `Intercom.CreateConversationAttributeDecimalRequest.DataType` (enum)
- `Intercom.CreateConversationAttributeFilesRequest` (struct)
- `Intercom.CreateConversationAttributeFilesRequest.DataType` (enum)
- `Intercom.CreateConversationAttributeIntegerRequest` (struct)
- `Intercom.CreateConversationAttributeIntegerRequest.DataType` (enum)
- `Intercom.CreateConversationAttributeOptionRequest` (struct)
- `Intercom.CreateConversationAttributeRelationshipRequest` (struct)
- `Intercom.CreateConversationAttributeRelationshipRequest.DataType` (enum)
- `Intercom.CreateConversationAttributeRelationshipRequest.Reference` (struct)
- `Intercom.CreateConversationAttributeRelationshipRequest.Reference.TypeValue` (enum)
- `Intercom.CreateConversationAttributeStringRequest` (struct)
- `Intercom.CreateConversationAttributeStringRequest.DataType` (enum)
- `Intercom.CreateOrUpdateTagRequest` (struct)
- `Intercom.CreateOrUpdateTagRequest.TaggableType` (enum)
- `Intercom.CursorPages` (struct)
- `Intercom.CursorPages.Next` (struct)
- `Intercom.CustomActionFinished` (struct)
- `Intercom.CustomActionFinished.Action` (struct)
- `Intercom.CustomActionFinished.Action.Result` (enum)
- `Intercom.CustomActionStarted` (struct)
- `Intercom.CustomActionStarted.Action` (struct)
- `Intercom.CustomObjectInstance` (struct)
- `Intercom.CustomObjectInstance.CustomAttributes` (enum)
- `Intercom.CustomObjectInstanceDeleted` (struct)
- `Intercom.CustomObjectInstanceNotFound` (struct)
- `Intercom.CustomerRequest` (enum)
- `Intercom.CustomerRequest.Email` (struct)
- `Intercom.CustomerRequest.IntercomUserId` (struct)
- `Intercom.CustomerRequest.UserId` (struct)
- `Intercom.CxScoreReason` (struct)
- `Intercom.DataAttribute` (struct)
- `Intercom.DataAttribute.DataType` (enum)
- `Intercom.DataAttribute.Model` (enum)
- `Intercom.DataConnector` (struct)
- `Intercom.DataConnector.HttpMethod` (enum)
- `Intercom.DataConnector.State` (enum)
- `Intercom.DataConnectorDetail` (struct)
- `Intercom.DataConnectorDetail.Audiences` (enum)
- `Intercom.DataConnectorDetail.ConfigurationResponseType` (enum)
- `Intercom.DataConnectorDetail.DataInputs` (struct)
- `Intercom.DataConnectorDetail.DataInputs.TypeValue` (enum)
- `Intercom.DataConnectorDetail.DataTransformationType` (enum)
- `Intercom.DataConnectorDetail.ExecutionType` (enum)
- `Intercom.DataConnectorDetail.Headers` (struct)
- `Intercom.DataConnectorDetail.HttpMethod` (enum)
- `Intercom.DataConnectorDetail.ObjectMappings` (struct)
- `Intercom.DataConnectorDetail.ObjectMappings.AttributeMappings` (struct)
- `Intercom.DataConnectorDetail.ObjectMappings.AttributeMappings.MappingType` (enum)
- `Intercom.DataConnectorDetail.ObjectMappings.IntercomObjectType` (enum)
- `Intercom.DataConnectorDetail.ObjectMappings.ReferenceMappings` (struct)
- `Intercom.DataConnectorDetail.ObjectMappings.ReferenceMappings.IntercomObjectType` (enum)
- `Intercom.DataConnectorDetail.ResponseFields` (struct)
- `Intercom.DataConnectorDetail.ResponseFields.TypeValue` (enum)
- `Intercom.DataConnectorDetail.State` (enum)
- `Intercom.DataConnectorDetail.TransformCodeBlock` (struct)
- `Intercom.DataConnectorExecutionResult` (struct)
- `Intercom.DataConnectorExecutionResult.ErrorType` (enum)
- `Intercom.DataConnectorExecutionResult.HttpMethod` (enum)
- `Intercom.DataConnectorExecutionResult.SourceType` (enum)
- `Intercom.DataConnectorVersion` (struct)
- `Intercom.DataConnectorVersion.Author` (struct)
- `Intercom.DataConnectorVersion.Definition` (struct)
- `Intercom.DataConnectorVersion.Definition.DataInputs` (struct)
- `Intercom.DataConnectorVersion.Definition.Headers` (struct)
- `Intercom.DataConnectorVersion.Definition.ObjectMappings` (struct)
- `Intercom.DataConnectorVersion.Definition.ObjectMappings.AttributeMappings` (struct)
- `Intercom.DataConnectorVersion.Definition.ObjectMappings.ReferenceMappings` (struct)
- `Intercom.DataConnectorVersion.Definition.ResponseFields` (struct)
- `Intercom.DataConnectorVersion.Status` (enum)
- `Intercom.DataEvent` (struct)
- `Intercom.DataEvent.Metadata` (enum)
- `Intercom.DataEventSummaryItem` (struct)
- `Intercom.DataExport` (struct)
- `Intercom.DataExport.Status` (enum)
- `Intercom.Datetime` (enum)
- `Intercom.DeletedArticleObject` (struct)
- `Intercom.DeletedCallRecordingObject` (struct)
- `Intercom.DeletedCollectionObject` (struct)
- `Intercom.DeletedCompanyObject` (struct)
- `Intercom.DeletedContact` (struct)
- `Intercom.DeletedContact.Role` (enum)
- `Intercom.DeletedContact.Status` (enum)
- `Intercom.DeletedConversationItem` (struct)
- `Intercom.DeletedDataConnectorObject` (struct)
- `Intercom.DeletedFolderObject` (struct)
- `Intercom.DeletedHelpCenterRedirectObject` (struct)
- `Intercom.DeletedInternalArticleObject` (struct)
- `Intercom.DeletedNoteObject` (struct)
- `Intercom.DeletedObject` (struct)
- `Intercom.DynamicContentVariation` (struct)
- `Intercom.DynamicContentVariationRequest` (struct)
- `Intercom.EcommerceCatalogUploadPartResponse` (struct)
- `Intercom.EcommerceCatalogUploadResponse` (struct)
- `Intercom.EcommerceCatalogVariant` (struct)
- `Intercom.EcommerceCatalogVariant.SelectedOptions` (struct)
- `Intercom.EcommerceOrderEventLineItem` (struct)
- `Intercom.EcommerceProductEventResponse` (struct)
- `Intercom.EmailAddressHeader` (struct)
- `Intercom.EmailSetting` (struct)
- `Intercom.FileAttribute` (struct)
- `Intercom.FinAgentAttachment` (struct)
- `Intercom.FinAgentAttachment.TypeValue` (enum)
- `Intercom.FinAgentAttributeErrors` (struct)
- `Intercom.FinAgentAttributeErrors.Conversation` (struct)
- `Intercom.FinAgentAttributeErrors.User` (struct)
- `Intercom.FinAgentMessage` (struct)
- `Intercom.FinAgentMessage.Author` (enum)
- `Intercom.FinAgentUser` (struct)
- `Intercom.Folder` (struct)
- `Intercom.GrantedCompanyList` (struct)
- `Intercom.GrantedCompanyList.Pages` (struct)
- `Intercom.GroupContent` (struct)
- `Intercom.HelpCenter` (struct)
- `Intercom.HelpCenterRedirect` (struct)
- `Intercom.HelpCenterRedirect.TargetType` (enum)
- `Intercom.HitlEvent` (struct)
- `Intercom.HitlEvent.Data` (struct)
- `Intercom.HitlEvent.Data.ApprovedDraftType` (enum)
- `Intercom.HitlEvent.Data.Channel` (enum)
- `Intercom.HitlEvent.Data.Outcome` (enum)
- `Intercom.HitlEvent.EventType` (enum)
- `Intercom.Indirect` (struct)
- `Intercom.Indirect.Codec` (struct)
- `Intercom.Indirect.Codec.Buffer` (typealias)
- `Intercom.Indirect.Codec.Failure` (typealias)
- `Intercom.Indirect.Codec.Input` (typealias)
- `Intercom.Indirect.Codec.Output` (typealias)
- `Intercom.IpAllowlist` (struct)
- `Intercom.Jobs` (struct)
- `Intercom.Jobs.Status` (enum)
- `Intercom.Joined` (struct)
- `Intercom.Joined.Fields` (struct)
- `Intercom.Joined.Fields.Buffer` (typealias)
- `Intercom.Joined.Fields.Failure` (typealias)
- `Intercom.Joined.Fields.Input` (typealias)
- `Intercom.Joined.Fields.Output` (typealias)
- `Intercom.LinkedObject` (struct)
- `Intercom.LinkedObject.Category` (enum)
- `Intercom.LinkedObject.TypeValue` (enum)
- `Intercom.Macro` (struct)
- `Intercom.Macro.AvailableOn` (enum)
- `Intercom.Macro.VisibleTo` (enum)
- `Intercom.MergeHistoryItem` (struct)
- `Intercom.MergeHistoryItem.SourceContactRole` (enum)
- `Intercom.MergePreviewAttributeChange` (struct)
- `Intercom.MergePreviewAttributeChange.Outcome` (enum)
- `Intercom.MergePreviewReason` (struct)
- `Intercom.MergePreviewReason.Code` (enum)
- `Intercom.MergePreviewReassignments` (struct)
- `Intercom.MergePreviewReassignments.Conversations` (struct)
- `Intercom.MergePreviewReassignments.Notes` (struct)
- `Intercom.MergePreviewReassignments.PhoneCalls` (struct)
- `Intercom.MergePreviewReassignments.Tags` (struct)
- `Intercom.MergePreviewReassignments.Tickets` (struct)
- `Intercom.Newsfeed` (struct)
- `Intercom.NewsfeedAssignment` (struct)
- `Intercom.OauthConfiguration` (struct)
- `Intercom.OauthConfiguration.RequestFormat` (enum)
- `Intercom.OfficeHoursTimeInterval` (struct)
- `Intercom.OpenConversationRequest` (struct)
- `Intercom.OpenConversationRequest.MessageType` (enum)
- `Intercom.OperatorWorkflowEvent` (struct)
- `Intercom.OperatorWorkflowEvent.Event` (struct)
- `Intercom.OperatorWorkflowEvent.Workflow` (struct)
- `Intercom.PagesLink` (struct)
- `Intercom.PartAttachment` (struct)
- `Intercom.PhoneSwitch` (struct)
- `Intercom.PhoneSwitch.TypeValue` (enum)
- `Intercom.Predicate` (struct)
- `Intercom.QuickReplyOption` (struct)
- `Intercom.RatedConversation` (struct)
- `Intercom.RatedConversation.Customer` (struct)
- `Intercom.RatedConversation.Customer.TypeValue` (enum)
- `Intercom.RatedConversation.Teammate` (struct)
- `Intercom.RatedConversation.Teammate.TypeValue` (enum)
- `Intercom.Recipient` (struct)
- `Intercom.Recipient.TypeValue` (enum)
- `Intercom.RedactConversationRequest` (enum)
- `Intercom.RedactConversationRequest.RedactConversationPartRequest` (struct)
- `Intercom.RedactConversationRequest.RedactConversationPartRequest.TypeValue` (enum)
- `Intercom.RedactConversationRequest.RedactConversationSourceRequest` (struct)
- `Intercom.RedactConversationRequest.RedactConversationSourceRequest.TypeValue` (enum)
- `Intercom.Reference` (struct)
- `Intercom.Role` (struct)
- `Intercom.SalesAgent` (struct)
- `Intercom.SalesAgent.Outcome` (enum)
- `Intercom.Segment` (struct)
- `Intercom.Segment.PersonType` (enum)
- `Intercom.SingleFilterSearchRequest` (struct)
- `Intercom.SingleFilterSearchRequest.Value` (enum)
- `Intercom.SingleFilterSearchRequest.Value.List` (enum)
- `Intercom.SlaApplied` (struct)
- `Intercom.SlaApplied.SlaStatus` (enum)
- `Intercom.SlaRule` (struct)
- `Intercom.SnoozeConversationRequest` (struct)
- `Intercom.SnoozeConversationRequest.MessageType` (enum)
- `Intercom.SocialProfile` (struct)
- `Intercom.StandalonePlatformHandoff` (struct)
- `Intercom.StandalonePlatformHandoff.Handoff` (struct)
- `Intercom.StandalonePlatformHandoff.Handoff.Data` (struct)
- `Intercom.StartingAfterPaging` (struct)
- `Intercom.Tag` (struct)
- `Intercom.Tag.AppliedBy` (struct)
- `Intercom.TagBasic` (struct)
- `Intercom.TagCompanyRequest` (struct)
- `Intercom.TagCompanyRequest.Companies` (struct)
- `Intercom.TagCreateResponse` (struct)
- `Intercom.TagCreateResponse.Companies` (struct)
- `Intercom.TagCreateResponse.Users` (struct)
- `Intercom.TagMultipleUsersRequest` (struct)
- `Intercom.TagMultipleUsersRequest.Users` (struct)
- `Intercom.TeamHandlingSegment` (struct)
- `Intercom.TeamHandlingSegment.Team` (struct)
- `Intercom.TeamHandlingSegment.Team.TypeValue` (enum)
- `Intercom.TeamMetric` (struct)
- `Intercom.TeamPriorityLevel` (struct)
- `Intercom.TeammateReference` (struct)
- `Intercom.TeammateReference.TypeValue` (enum)
- `Intercom.TicketDeleted` (struct)
- `Intercom.TicketPartAuthor` (struct)
- `Intercom.TicketPartAuthor.TypeValue` (enum)
- `Intercom.TicketState` (struct)
- `Intercom.TicketState.Category` (enum)
- `Intercom.TicketStateDetailed` (struct)
- `Intercom.TicketStateDetailed.Category` (enum)
- `Intercom.TicketStateDetailed.TicketTypes` (struct)
- `Intercom.TicketStateDetailed.TicketTypes.Data` (struct)
- `Intercom.TicketStateDetailed.TicketTypes.Data.Category` (enum)
- `Intercom.TicketTypeAttribute` (struct)
- `Intercom.Translation` (struct)
- `Intercom.TriggerProcedureResponse` (struct)
- `Intercom.UntagCompanyRequest` (struct)
- `Intercom.UntagCompanyRequest.Companies` (struct)
- `Intercom.UpdateContactRequest` (struct)
- `Intercom.Visitor` (struct)
- `Intercom.Visitor.Avatar` (struct)
- `Intercom.Visitor.Companies` (struct)
- `Intercom.Visitor.Companies.CompaniesValue` (struct)
- `Intercom.Visitor.CustomAttributes` (enum)
- `Intercom.Visitor.LocationData` (struct)
- `Intercom.Visitor.Segments` (struct)
- `Intercom.Visitor.Segments.SegmentsValue` (struct)
- `Intercom.Visitor.SocialProfiles` (struct)
- `Intercom.Visitor.Tags` (struct)
- `Intercom.Visitor.Tags.TagsValue` (struct)
- `Intercom.WhatsappMessageStatus` (struct)
- `Intercom.WhatsappMessageStatus.Error` (struct)
- `Intercom.WhatsappMessageStatus.Status` (enum)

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
- Another version of the API: the client sends the `Intercom-Version` of its description, unless the client it is given already sends that header.
- Following pages: a list gives one page, with the cursor or the number of the next.
- Telling apart event details that look alike: an attribute changed by an admin from one changed by a user, and a custom action that started from one that finished. Each is read as the first of the two.

## Notice

`Tests/Fixtures/openapi.yaml` is Intercom's own description, 291 operations, copied unchanged from [intercom/Intercom-OpenAPI](https://github.com/intercom/Intercom-OpenAPI/tree/main/descriptions) by the [weekly update](.github/workflows/update.yml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Intercom, which neither makes nor endorses it.

The generated code differs from the description where `Tests/Fixtures/NOTICE.md` says. `swift run --traits Generator "Intercom Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
