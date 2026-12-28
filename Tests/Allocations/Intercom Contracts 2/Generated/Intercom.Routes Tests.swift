#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Intercom_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("IntercomContracts2.Content.BulkActions.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Content.BulkActions.Create.route) }
            Self.record("IntercomContracts2.Content.Search.List.route", expected: 2) { Benchmark.consume(IntercomContracts2.Content.Search.List.route) }
            Self.record("IntercomContracts2.ContentSnippets.Tags.Create.route", expected: 3) { Benchmark.consume(IntercomContracts2.ContentSnippets.Tags.Create.route) }
            Self.record("IntercomContracts2.ContentSnippets.Tags.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts2.ContentSnippets.Tags.Delete.route) }
            Self.record("IntercomContracts2.ContentSnippets.List.route", expected: 2) { Benchmark.consume(IntercomContracts2.ContentSnippets.List.route) }
            Self.record("IntercomContracts2.ContentSnippets.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.ContentSnippets.Create.route) }
            Self.record("IntercomContracts2.ContentSnippets.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.ContentSnippets.Get.route) }
            Self.record("IntercomContracts2.ContentSnippets.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.ContentSnippets.Update.route) }
            Self.record("IntercomContracts2.ContentSnippets.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts2.ContentSnippets.Delete.route) }
            Self.record("IntercomContracts2.DynamicContents.List.route", expected: 2) { Benchmark.consume(IntercomContracts2.DynamicContents.List.route) }
            Self.record("IntercomContracts2.DynamicContents.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.DynamicContents.Create.route) }
            Self.record("IntercomContracts2.DynamicContents.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.DynamicContents.Get.route) }
            Self.record("IntercomContracts2.DynamicContents.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.DynamicContents.Update.route) }
            Self.record("IntercomContracts2.DynamicContents.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts2.DynamicContents.Delete.route) }
            Self.record("IntercomContracts2.Conversations.Tags.Create.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Tags.Create.route) }
            Self.record("IntercomContracts2.Conversations.Tags.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Tags.Delete.route) }
            Self.record("IntercomContracts2.Conversations.Search.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Search.Create.route) }
            Self.record("IntercomContracts2.Conversations.Customers.Create.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Customers.Create.route) }
            Self.record("IntercomContracts2.Conversations.Customers.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Customers.Delete.route) }
            Self.record("IntercomContracts2.Conversations.Redact.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Redact.Create.route) }
            Self.record("IntercomContracts2.Conversations.Deleted.List.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Deleted.List.route) }
            Self.record("IntercomContracts2.Conversations.Stream.Token.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Stream.Token.Create.route) }
            Self.record("IntercomContracts2.Conversations.Stream.Token.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Stream.Token.Delete.route) }
            Self.record("IntercomContracts2.Conversations.Attributes.Options.Create.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Attributes.Options.Create.route) }
            Self.record("IntercomContracts2.Conversations.Attributes.Options.Update.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Attributes.Options.Update.route) }
            Self.record("IntercomContracts2.Conversations.Attributes.Options.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Attributes.Options.Delete.route) }
            Self.record("IntercomContracts2.Conversations.Attributes.GetQuery.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Attributes.GetQuery.route) }
            Self.record("IntercomContracts2.Conversations.Attributes.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Attributes.Create.route) }
            Self.record("IntercomContracts2.Conversations.Attributes.GetId.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Attributes.GetId.route) }
            Self.record("IntercomContracts2.Conversations.Attributes.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Attributes.Update.route) }
            Self.record("IntercomContracts2.Conversations.Attributes.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Attributes.Delete.route) }
            Self.record("IntercomContracts2.Conversations.HandlingEvents.Get.route", expected: 4) { Benchmark.consume(IntercomContracts2.Conversations.HandlingEvents.Get.route) }
            Self.record("IntercomContracts2.Conversations.TeamHandlingSegments.Get.route", expected: 4) { Benchmark.consume(IntercomContracts2.Conversations.TeamHandlingSegments.Get.route) }
            Self.record("IntercomContracts2.Conversations.HitlEvents.Get.route", expected: 4) { Benchmark.consume(IntercomContracts2.Conversations.HitlEvents.Get.route) }
            Self.record("IntercomContracts2.Conversations.SideConversations.List.route", expected: 4) { Benchmark.consume(IntercomContracts2.Conversations.SideConversations.List.route) }
            Self.record("IntercomContracts2.Conversations.List.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.List.route) }
            Self.record("IntercomContracts2.Conversations.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Create.route) }
            Self.record("IntercomContracts2.Conversations.Get.route", expected: 6) { Benchmark.consume(IntercomContracts2.Conversations.Get.route) }
            Self.record("IntercomContracts2.Conversations.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Update.route) }
            Self.record("IntercomContracts2.Conversations.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts2.Conversations.Delete.route) }
            Self.record("IntercomContracts2.Conversations.Reply.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Reply.route) }
            Self.record("IntercomContracts2.Conversations.Manage.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Manage.route) }
            Self.record("IntercomContracts2.Conversations.Rating.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Rating.route) }
            Self.record("IntercomContracts2.Conversations.Convert.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Convert.route) }
            Self.record("IntercomContracts2.Conversations.Merge.route", expected: 3) { Benchmark.consume(IntercomContracts2.Conversations.Merge.route) }
            Self.record("IntercomContracts2.CustomObjectInstances.GetCustomObjectTypeIdentifierQuery.route", expected: 2) {
                Benchmark.consume(IntercomContracts2.CustomObjectInstances.GetCustomObjectTypeIdentifierQuery.route)
            }
            Self.record("IntercomContracts2.CustomObjectInstances.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.CustomObjectInstances.Create.route) }
            Self.record("IntercomContracts2.CustomObjectInstances.DeleteCustomObjectTypeIdentifierQuery.route", expected: 2) {
                Benchmark.consume(IntercomContracts2.CustomObjectInstances.DeleteCustomObjectTypeIdentifierQuery.route)
            }
            Self.record("IntercomContracts2.CustomObjectInstances.GetCustomObjectTypeIdentifierCustomObjectInstanceId.route", expected: 2) {
                Benchmark.consume(IntercomContracts2.CustomObjectInstances.GetCustomObjectTypeIdentifierCustomObjectInstanceId.route)
            }
            Self.record("IntercomContracts2.CustomObjectInstances.DeleteCustomObjectTypeIdentifierCustomObjectInstanceId.route", expected: 2) {
                Benchmark.consume(IntercomContracts2.CustomObjectInstances.DeleteCustomObjectTypeIdentifierCustomObjectInstanceId.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("IntercomContracts2.DataAttributes.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.DataAttributes.Get.route) }
            Self.record("IntercomContracts2.DataAttributes.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.DataAttributes.Create.route) }
            Self.record("IntercomContracts2.DataAttributes.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.DataAttributes.Update.route) }
            Self.record("IntercomContracts2.AuthTokens.GetQuery.route", expected: 2) { Benchmark.consume(IntercomContracts2.AuthTokens.GetQuery.route) }
            Self.record("IntercomContracts2.AuthTokens.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.AuthTokens.Create.route) }
            Self.record("IntercomContracts2.AuthTokens.GetId.route", expected: 2) { Benchmark.consume(IntercomContracts2.AuthTokens.GetId.route) }
            Self.record("IntercomContracts2.AuthTokens.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.AuthTokens.Update.route) }
            Self.record("IntercomContracts2.DataConnectors.ExecutionResults.GetDataConnectorIdQuery.route", expected: 3) {
                Benchmark.consume(IntercomContracts2.DataConnectors.ExecutionResults.GetDataConnectorIdQuery.route)
            }
            Self.record("IntercomContracts2.DataConnectors.ExecutionResults.GetDataConnectorIdId.route", expected: 3) {
                Benchmark.consume(IntercomContracts2.DataConnectors.ExecutionResults.GetDataConnectorIdId.route)
            }
            Self.record("IntercomContracts2.DataConnectors.Versions.GetDataConnectorIdQuery.route", expected: 3) {
                Benchmark.consume(IntercomContracts2.DataConnectors.Versions.GetDataConnectorIdQuery.route)
            }
            Self.record("IntercomContracts2.DataConnectors.Versions.GetDataConnectorIdVersionId.route", expected: 3) {
                Benchmark.consume(IntercomContracts2.DataConnectors.Versions.GetDataConnectorIdVersionId.route)
            }
            Self.record("IntercomContracts2.DataConnectors.Versions.Update.route", expected: 3) { Benchmark.consume(IntercomContracts2.DataConnectors.Versions.Update.route) }
            Self.record("IntercomContracts2.DataConnectors.GetQuery.route", expected: 2) { Benchmark.consume(IntercomContracts2.DataConnectors.GetQuery.route) }
            Self.record("IntercomContracts2.DataConnectors.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.DataConnectors.Create.route) }
            Self.record("IntercomContracts2.DataConnectors.GetDataConnectorId.route", expected: 2) { Benchmark.consume(IntercomContracts2.DataConnectors.GetDataConnectorId.route) }
            Self.record("IntercomContracts2.DataConnectors.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.DataConnectors.Update.route) }
            Self.record("IntercomContracts2.DataConnectors.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts2.DataConnectors.Delete.route) }
            Self.record("IntercomContracts2.Ecommerce.Connectors.Catalog.route", expected: 3) { Benchmark.consume(IntercomContracts2.Ecommerce.Connectors.Catalog.route) }
            Self.record("IntercomContracts2.Ecommerce.Connectors.Events.route", expected: 3) { Benchmark.consume(IntercomContracts2.Ecommerce.Connectors.Events.route) }
            Self.record("IntercomContracts2.Events.Summaries.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Events.Summaries.Create.route) }
            Self.record("IntercomContracts2.Events.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Events.Get.route) }
            Self.record("IntercomContracts2.Events.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Events.Create.route) }
            Self.record("IntercomContracts2.Jobs.Status.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Jobs.Status.Get.route) }
            Self.record("IntercomContracts2.Messages.Whatsapp.Status.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Messages.Whatsapp.Status.Get.route) }
            Self.record("IntercomContracts2.Messages.Status.List.route", expected: 2) { Benchmark.consume(IntercomContracts2.Messages.Status.List.route) }
            Self.record("IntercomContracts2.Messages.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Messages.Create.route) }
            Self.record("IntercomContracts2.News.NewsItems.List.route", expected: 2) { Benchmark.consume(IntercomContracts2.News.NewsItems.List.route) }
            Self.record("IntercomContracts2.News.NewsItems.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.News.NewsItems.Create.route) }
            Self.record("IntercomContracts2.News.NewsItems.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.News.NewsItems.Get.route) }
            Self.record("IntercomContracts2.News.NewsItems.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.News.NewsItems.Update.route) }
            Self.record("IntercomContracts2.News.NewsItems.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts2.News.NewsItems.Delete.route) }
            Self.record("IntercomContracts2.News.Newsfeeds.Items.List.route", expected: 3) { Benchmark.consume(IntercomContracts2.News.Newsfeeds.Items.List.route) }
            Self.record("IntercomContracts2.News.Newsfeeds.List.route", expected: 2) { Benchmark.consume(IntercomContracts2.News.Newsfeeds.List.route) }
            Self.record("IntercomContracts2.News.Newsfeeds.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.News.Newsfeeds.Get.route) }
            Self.record("IntercomContracts2.Roles.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Roles.Get.route) }
            Self.record("IntercomContracts2.Roles.GetId.route", expected: 2) { Benchmark.consume(IntercomContracts2.Roles.GetId.route) }
            Self.record("IntercomContracts2.Notes.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Notes.Get.route) }
            Self.record("IntercomContracts2.Notes.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts2.Notes.Delete.route) }
            Self.record("IntercomContracts2.Segments.GetQuery.route", expected: 2) { Benchmark.consume(IntercomContracts2.Segments.GetQuery.route) }
            Self.record("IntercomContracts2.Segments.GetSegmentId.route", expected: 2) { Benchmark.consume(IntercomContracts2.Segments.GetSegmentId.route) }
            Self.record("IntercomContracts2.SlaRules.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.SlaRules.Get.route) }
            Self.record("IntercomContracts2.SlaRules.GetId.route", expected: 2) { Benchmark.consume(IntercomContracts2.SlaRules.GetId.route) }
            Self.record("IntercomContracts2.SubscriptionTypes.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.SubscriptionTypes.Get.route) }
            Self.record("IntercomContracts2.SubscriptionTypes.GetId.route", expected: 2) { Benchmark.consume(IntercomContracts2.SubscriptionTypes.GetId.route) }
            Self.record("IntercomContracts2.PhoneCallRedirects.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.PhoneCallRedirects.Create.route) }
            Self.record("IntercomContracts2.Calls.Recording.Get.route", expected: 3) { Benchmark.consume(IntercomContracts2.Calls.Recording.Get.route) }
            Self.record("IntercomContracts2.Calls.Recording.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts2.Calls.Recording.Delete.route) }
            Self.record("IntercomContracts2.Calls.Search.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Calls.Search.Create.route) }
            Self.record("IntercomContracts2.Calls.Transcript.List.route", expected: 3) { Benchmark.consume(IntercomContracts2.Calls.Transcript.List.route) }
            Self.record("IntercomContracts2.Calls.List.route", expected: 2) { Benchmark.consume(IntercomContracts2.Calls.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("IntercomContracts2.Calls.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Calls.Get.route) }
            Self.record("IntercomContracts2.Tags.GetQuery.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tags.GetQuery.route) }
            Self.record("IntercomContracts2.Tags.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tags.Create.route) }
            Self.record("IntercomContracts2.Tags.GetTagId.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tags.GetTagId.route) }
            Self.record("IntercomContracts2.Tags.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tags.Update.route) }
            Self.record("IntercomContracts2.Tags.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tags.Delete.route) }
            Self.record("IntercomContracts2.Teams.Metrics.Get.route", expected: 3) { Benchmark.consume(IntercomContracts2.Teams.Metrics.Get.route) }
            Self.record("IntercomContracts2.Teams.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Teams.Get.route) }
            Self.record("IntercomContracts2.Teams.GetTeamId.route", expected: 2) { Benchmark.consume(IntercomContracts2.Teams.GetTeamId.route) }
            Self.record("IntercomContracts2.TicketStates.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.TicketStates.Get.route) }
            Self.record("IntercomContracts2.TicketTypes.Attributes.Create.route", expected: 3) { Benchmark.consume(IntercomContracts2.TicketTypes.Attributes.Create.route) }
            Self.record("IntercomContracts2.TicketTypes.Attributes.Update.route", expected: 3) { Benchmark.consume(IntercomContracts2.TicketTypes.Attributes.Update.route) }
            Self.record("IntercomContracts2.TicketTypes.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.TicketTypes.Get.route) }
            Self.record("IntercomContracts2.TicketTypes.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.TicketTypes.Create.route) }
            Self.record("IntercomContracts2.TicketTypes.GetTicketTypeId.route", expected: 2) { Benchmark.consume(IntercomContracts2.TicketTypes.GetTicketTypeId.route) }
            Self.record("IntercomContracts2.TicketTypes.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.TicketTypes.Update.route) }
            Self.record("IntercomContracts2.Tickets.Tags.Create.route", expected: 3) { Benchmark.consume(IntercomContracts2.Tickets.Tags.Create.route) }
            Self.record("IntercomContracts2.Tickets.Tags.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts2.Tickets.Tags.Delete.route) }
            Self.record("IntercomContracts2.Tickets.LinkedConversations.Create.route", expected: 3) { Benchmark.consume(IntercomContracts2.Tickets.LinkedConversations.Create.route) }
            Self.record("IntercomContracts2.Tickets.LinkedConversations.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts2.Tickets.LinkedConversations.Delete.route) }
            Self.record("IntercomContracts2.Tickets.Enqueue.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tickets.Enqueue.Create.route) }
            Self.record("IntercomContracts2.Tickets.Search.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tickets.Search.Create.route) }
            Self.record("IntercomContracts2.Tickets.Reply.route", expected: 3) { Benchmark.consume(IntercomContracts2.Tickets.Reply.route) }
            Self.record("IntercomContracts2.Tickets.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tickets.Create.route) }
            Self.record("IntercomContracts2.Tickets.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tickets.Get.route) }
            Self.record("IntercomContracts2.Tickets.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tickets.Update.route) }
            Self.record("IntercomContracts2.Tickets.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts2.Tickets.Delete.route) }
            Self.record("IntercomContracts2.Tickets.ChangeType.route", expected: 3) { Benchmark.consume(IntercomContracts2.Tickets.ChangeType.route) }
            Self.record("IntercomContracts2.Visitors.Convert.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.Visitors.Convert.Create.route) }
            Self.record("IntercomContracts2.Visitors.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Visitors.Get.route) }
            Self.record("IntercomContracts2.Visitors.Update.route", expected: 2) { Benchmark.consume(IntercomContracts2.Visitors.Update.route) }
            Self.record("IntercomContracts2.Brands.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Brands.Get.route) }
            Self.record("IntercomContracts2.Brands.GetId.route", expected: 2) { Benchmark.consume(IntercomContracts2.Brands.GetId.route) }
            Self.record("IntercomContracts2.Emails.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.Emails.Get.route) }
            Self.record("IntercomContracts2.Emails.GetId.route", expected: 2) { Benchmark.consume(IntercomContracts2.Emails.GetId.route) }
            Self.record("IntercomContracts2.FinVoice.Register.Create.route", expected: 2) { Benchmark.consume(IntercomContracts2.FinVoice.Register.Create.route) }
            Self.record("IntercomContracts2.FinVoice.Collect.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.FinVoice.Collect.Get.route) }
            Self.record("IntercomContracts2.FinVoice.ExternalId.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.FinVoice.ExternalId.Get.route) }
            Self.record("IntercomContracts2.FinVoice.PhoneNumber.Get.route", expected: 2) { Benchmark.consume(IntercomContracts2.FinVoice.PhoneNumber.Get.route) }
            Self.record("IntercomContracts2.FinVoice.Conversation.List.route", expected: 2) { Benchmark.consume(IntercomContracts2.FinVoice.Conversation.List.route) }
        }
    }
#endif
