#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Intercom_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("IntercomContracts1.Me.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Me.Get.route) }
            Self.record("IntercomContracts1.Macros.GetId.route", expected: 2) { Benchmark.consume(IntercomContracts1.Macros.GetId.route) }
            Self.record("IntercomContracts1.Macros.GetQuery.route", expected: 2) { Benchmark.consume(IntercomContracts1.Macros.GetQuery.route) }
            Self.record("IntercomContracts1.Admins.Away.Update.route", expected: 3) { Benchmark.consume(IntercomContracts1.Admins.Away.Update.route) }
            Self.record("IntercomContracts1.Admins.ActivityLogs.Search.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Admins.ActivityLogs.Search.Create.route) }
            Self.record("IntercomContracts1.Admins.ActivityLogs.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Admins.ActivityLogs.Get.route) }
            Self.record("IntercomContracts1.Admins.ActivityLogEventTypes.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.Admins.ActivityLogEventTypes.Get.route) }
            Self.record("IntercomContracts1.Admins.FindByEmail.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Admins.FindByEmail.Get.route) }
            Self.record("IntercomContracts1.Admins.Remove.Delete.route", expected: 4) { Benchmark.consume(IntercomContracts1.Admins.Remove.Delete.route) }
            Self.record("IntercomContracts1.Admins.GetQuery.route", expected: 2) { Benchmark.consume(IntercomContracts1.Admins.GetQuery.route) }
            Self.record("IntercomContracts1.Admins.GetAdminId.route", expected: 3) { Benchmark.consume(IntercomContracts1.Admins.GetAdminId.route) }
            Self.record("IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.GetOfficeHoursScheduleIdId.route", expected: 3) {
                Benchmark.consume(IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.GetOfficeHoursScheduleIdId.route)
            }
            Self.record("IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Update.route", expected: 3) {
                Benchmark.consume(IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Update.route)
            }
            Self.record("IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Delete.route", expected: 3) {
                Benchmark.consume(IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Delete.route)
            }
            Self.record("IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.GetOfficeHoursScheduleId.route", expected: 3) {
                Benchmark.consume(IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.GetOfficeHoursScheduleId.route)
            }
            Self.record("IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Create.route", expected: 3) {
                Benchmark.consume(IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Create.route)
            }
            Self.record("IntercomContracts1.OfficeHoursSchedules.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.OfficeHoursSchedules.Get.route) }
            Self.record("IntercomContracts1.OfficeHoursSchedules.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.OfficeHoursSchedules.Create.route) }
            Self.record("IntercomContracts1.OfficeHoursSchedules.GetOfficeHoursScheduleId.route", expected: 2) {
                Benchmark.consume(IntercomContracts1.OfficeHoursSchedules.GetOfficeHoursScheduleId.route)
            }
            Self.record("IntercomContracts1.OfficeHoursSchedules.Update.route", expected: 2) { Benchmark.consume(IntercomContracts1.OfficeHoursSchedules.Update.route) }
            Self.record("IntercomContracts1.OfficeHoursSchedules.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts1.OfficeHoursSchedules.Delete.route) }
            Self.record("IntercomContracts1.Ai.ApiTemplateSources.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.Ai.ApiTemplateSources.Create.route) }
            Self.record("IntercomContracts1.Ai.ApiTemplateSources.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.Ai.ApiTemplateSources.Get.route) }
            Self.record("IntercomContracts1.Ai.ApiTemplateSources.Update.route", expected: 3) { Benchmark.consume(IntercomContracts1.Ai.ApiTemplateSources.Update.route) }
            Self.record("IntercomContracts1.Ai.ApiTemplateSources.Sync.route", expected: 4) { Benchmark.consume(IntercomContracts1.Ai.ApiTemplateSources.Sync.route) }
            Self.record("IntercomContracts1.Ai.ContentImportSources.List.route", expected: 3) { Benchmark.consume(IntercomContracts1.Ai.ContentImportSources.List.route) }
            Self.record("IntercomContracts1.Ai.ContentImportSources.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.Ai.ContentImportSources.Create.route) }
            Self.record("IntercomContracts1.Ai.ContentImportSources.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.Ai.ContentImportSources.Get.route) }
            Self.record("IntercomContracts1.Ai.ContentImportSources.Update.route", expected: 3) { Benchmark.consume(IntercomContracts1.Ai.ContentImportSources.Update.route) }
            Self.record("IntercomContracts1.Ai.ContentImportSources.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts1.Ai.ContentImportSources.Delete.route) }
            Self.record("IntercomContracts1.Ai.ExternalPages.Tags.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.Ai.ExternalPages.Tags.Create.route) }
            Self.record("IntercomContracts1.Ai.ExternalPages.Tags.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts1.Ai.ExternalPages.Tags.Delete.route) }
            Self.record("IntercomContracts1.Ai.ExternalPages.List.route", expected: 2) { Benchmark.consume(IntercomContracts1.Ai.ExternalPages.List.route) }
            Self.record("IntercomContracts1.Ai.ExternalPages.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Ai.ExternalPages.Create.route) }
            Self.record("IntercomContracts1.Ai.ExternalPages.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Ai.ExternalPages.Get.route) }
            Self.record("IntercomContracts1.Ai.ExternalPages.Update.route", expected: 2) { Benchmark.consume(IntercomContracts1.Ai.ExternalPages.Update.route) }
            Self.record("IntercomContracts1.Ai.ExternalPages.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts1.Ai.ExternalPages.Delete.route) }
            Self.record("IntercomContracts1.Articles.Tags.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.Articles.Tags.Create.route) }
            Self.record("IntercomContracts1.Articles.Tags.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts1.Articles.Tags.Delete.route) }
            Self.record("IntercomContracts1.Articles.Versions.List.route", expected: 3) { Benchmark.consume(IntercomContracts1.Articles.Versions.List.route) }
            Self.record("IntercomContracts1.Articles.Versions.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.Articles.Versions.Get.route) }
            Self.record("IntercomContracts1.Articles.Search.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Articles.Search.Get.route) }
            Self.record("IntercomContracts1.Articles.Draft.Publish.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.Articles.Draft.Publish.Create.route) }
            Self.record("IntercomContracts1.Articles.Draft.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.Articles.Draft.Get.route) }
            Self.record("IntercomContracts1.Articles.Draft.Replace.route", expected: 3) { Benchmark.consume(IntercomContracts1.Articles.Draft.Replace.route) }
            Self.record("IntercomContracts1.Articles.List.route", expected: 2) { Benchmark.consume(IntercomContracts1.Articles.List.route) }
            Self.record("IntercomContracts1.Articles.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Articles.Create.route) }
            Self.record("IntercomContracts1.Articles.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.Articles.Get.route) }
            Self.record("IntercomContracts1.Articles.Update.route", expected: 2) { Benchmark.consume(IntercomContracts1.Articles.Update.route) }
            Self.record("IntercomContracts1.Articles.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts1.Articles.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("IntercomContracts1.AwayStatusReasons.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.AwayStatusReasons.Get.route) }
            Self.record("IntercomContracts1.Audiences.List.route", expected: 2) { Benchmark.consume(IntercomContracts1.Audiences.List.route) }
            Self.record("IntercomContracts1.Audiences.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Audiences.Create.route) }
            Self.record("IntercomContracts1.Audiences.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Audiences.Get.route) }
            Self.record("IntercomContracts1.Audiences.Update.route", expected: 2) { Benchmark.consume(IntercomContracts1.Audiences.Update.route) }
            Self.record("IntercomContracts1.Audiences.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts1.Audiences.Delete.route) }
            Self.record("IntercomContracts1.Export.ReportingData.Enqueue.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Export.ReportingData.Enqueue.Create.route) }
            Self.record("IntercomContracts1.Export.ReportingData.GetDatasets.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Export.ReportingData.GetDatasets.Get.route) }
            Self.record("IntercomContracts1.Export.ReportingData.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.Export.ReportingData.Get.route) }
            Self.record("IntercomContracts1.Export.Content.Data.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Export.Content.Data.Create.route) }
            Self.record("IntercomContracts1.Export.Content.Data.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Export.Content.Data.Get.route) }
            Self.record("IntercomContracts1.Export.Cancel.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Export.Cancel.Create.route) }
            Self.record("IntercomContracts1.Export.Workflows.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Export.Workflows.Get.route) }
            Self.record("IntercomContracts1.Download.ReportingData.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Download.ReportingData.Get.route) }
            Self.record("IntercomContracts1.Download.Content.Data.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Download.Content.Data.Get.route) }
            Self.record("IntercomContracts1.Fin.Start.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Fin.Start.Create.route) }
            Self.record("IntercomContracts1.Fin.Reply.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Fin.Reply.Create.route) }
            Self.record("IntercomContracts1.Fin.Csat.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Fin.Csat.Create.route) }
            Self.record("IntercomContracts1.Fin.Capabilities.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Fin.Capabilities.Create.route) }
            Self.record("IntercomContracts1.Fin.Ask.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Fin.Ask.Create.route) }
            Self.record("IntercomContracts1.Fin.Procedures.Run.route", expected: 3) { Benchmark.consume(IntercomContracts1.Fin.Procedures.Run.route) }
            Self.record("IntercomContracts1.Fin.Escalate.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Fin.Escalate.Create.route) }
            Self.record("IntercomContracts1.Procedures.ProactiveTrigger.route", expected: 3) { Benchmark.consume(IntercomContracts1.Procedures.ProactiveTrigger.route) }
            Self.record("IntercomContracts1.HelpCenter.HelpCenters.Redirects.List.route", expected: 3) { Benchmark.consume(IntercomContracts1.HelpCenter.HelpCenters.Redirects.List.route) }
            Self.record("IntercomContracts1.HelpCenter.HelpCenters.Redirects.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.HelpCenter.HelpCenters.Redirects.Create.route) }
            Self.record("IntercomContracts1.HelpCenter.HelpCenters.Redirects.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.HelpCenter.HelpCenters.Redirects.Get.route) }
            Self.record("IntercomContracts1.HelpCenter.HelpCenters.Redirects.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts1.HelpCenter.HelpCenters.Redirects.Delete.route) }
            Self.record("IntercomContracts1.HelpCenter.HelpCenters.GetHelpCenterId.route", expected: 2) { Benchmark.consume(IntercomContracts1.HelpCenter.HelpCenters.GetHelpCenterId.route) }
            Self.record("IntercomContracts1.HelpCenter.HelpCenters.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.HelpCenter.HelpCenters.Get.route) }
            Self.record("IntercomContracts1.HelpCenter.Collections.List.route", expected: 2) { Benchmark.consume(IntercomContracts1.HelpCenter.Collections.List.route) }
            Self.record("IntercomContracts1.HelpCenter.Collections.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.HelpCenter.Collections.Create.route) }
            Self.record("IntercomContracts1.HelpCenter.Collections.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.HelpCenter.Collections.Get.route) }
            Self.record("IntercomContracts1.HelpCenter.Collections.Update.route", expected: 2) { Benchmark.consume(IntercomContracts1.HelpCenter.Collections.Update.route) }
            Self.record("IntercomContracts1.HelpCenter.Collections.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts1.HelpCenter.Collections.Delete.route) }
            Self.record("IntercomContracts1.InternalArticles.Tags.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.InternalArticles.Tags.Create.route) }
            Self.record("IntercomContracts1.InternalArticles.Tags.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts1.InternalArticles.Tags.Delete.route) }
            Self.record("IntercomContracts1.InternalArticles.Search.List.route", expected: 3) { Benchmark.consume(IntercomContracts1.InternalArticles.Search.List.route) }
            Self.record("IntercomContracts1.InternalArticles.List.route", expected: 2) { Benchmark.consume(IntercomContracts1.InternalArticles.List.route) }
            Self.record("IntercomContracts1.InternalArticles.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.InternalArticles.Create.route) }
            Self.record("IntercomContracts1.InternalArticles.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.InternalArticles.Get.route) }
            Self.record("IntercomContracts1.InternalArticles.Update.route", expected: 2) { Benchmark.consume(IntercomContracts1.InternalArticles.Update.route) }
            Self.record("IntercomContracts1.InternalArticles.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts1.InternalArticles.Delete.route) }
            Self.record("IntercomContracts1.Folders.List.route", expected: 2) { Benchmark.consume(IntercomContracts1.Folders.List.route) }
            Self.record("IntercomContracts1.Folders.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Folders.Create.route) }
            Self.record("IntercomContracts1.Folders.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Folders.Get.route) }
            Self.record("IntercomContracts1.Folders.Update.route", expected: 2) { Benchmark.consume(IntercomContracts1.Folders.Update.route) }
            Self.record("IntercomContracts1.Folders.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts1.Folders.Delete.route) }
            Self.record("IntercomContracts1.IpAllowlist.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.IpAllowlist.Get.route) }
            Self.record("IntercomContracts1.IpAllowlist.Update.route", expected: 2) { Benchmark.consume(IntercomContracts1.IpAllowlist.Update.route) }
            Self.record("IntercomContracts1.Companies.Contacts.List.route", expected: 4) { Benchmark.consume(IntercomContracts1.Companies.Contacts.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("IntercomContracts1.Companies.Segments.Get.route", expected: 4) { Benchmark.consume(IntercomContracts1.Companies.Segments.Get.route) }
            Self.record("IntercomContracts1.Companies.Notes.List.route", expected: 4) { Benchmark.consume(IntercomContracts1.Companies.Notes.List.route) }
            Self.record("IntercomContracts1.Companies.Notes.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.Companies.Notes.Create.route) }
            Self.record("IntercomContracts1.Companies.Search.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Companies.Search.Create.route) }
            Self.record("IntercomContracts1.Companies.List.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Companies.List.Create.route) }
            Self.record("IntercomContracts1.Companies.Scroll.List.route", expected: 2) { Benchmark.consume(IntercomContracts1.Companies.Scroll.List.route) }
            Self.record("IntercomContracts1.Companies.Bulk.Delete.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Companies.Bulk.Delete.Create.route) }
            Self.record("IntercomContracts1.Companies.Bulk.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Companies.Bulk.Create.route) }
            Self.record("IntercomContracts1.Companies.Bulk.Update.route", expected: 2) { Benchmark.consume(IntercomContracts1.Companies.Bulk.Update.route) }
            Self.record("IntercomContracts1.Companies.Bulk.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Companies.Bulk.Get.route) }
            Self.record("IntercomContracts1.Companies.GetQuery.route", expected: 2) { Benchmark.consume(IntercomContracts1.Companies.GetQuery.route) }
            Self.record("IntercomContracts1.Companies.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Companies.Create.route) }
            Self.record("IntercomContracts1.Companies.GetCompanyId.route", expected: 3) { Benchmark.consume(IntercomContracts1.Companies.GetCompanyId.route) }
            Self.record("IntercomContracts1.Companies.Update.route", expected: 3) { Benchmark.consume(IntercomContracts1.Companies.Update.route) }
            Self.record("IntercomContracts1.Companies.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts1.Companies.Delete.route) }
            Self.record("IntercomContracts1.Contacts.GrantedCompanies.List.route", expected: 4) { Benchmark.consume(IntercomContracts1.Contacts.GrantedCompanies.List.route) }
            Self.record("IntercomContracts1.Contacts.GrantedCompanies.Replace.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.GrantedCompanies.Replace.route) }
            Self.record("IntercomContracts1.Contacts.GrantedCompanies.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.GrantedCompanies.Delete.route) }
            Self.record("IntercomContracts1.Contacts.Companies.List.route", expected: 4) { Benchmark.consume(IntercomContracts1.Contacts.Companies.List.route) }
            Self.record("IntercomContracts1.Contacts.Companies.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Companies.Create.route) }
            Self.record("IntercomContracts1.Contacts.Companies.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Companies.Delete.route) }
            Self.record("IntercomContracts1.Contacts.Notes.List.route", expected: 4) { Benchmark.consume(IntercomContracts1.Contacts.Notes.List.route) }
            Self.record("IntercomContracts1.Contacts.Notes.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Notes.Create.route) }
            Self.record("IntercomContracts1.Contacts.Segments.Get.route", expected: 4) { Benchmark.consume(IntercomContracts1.Contacts.Segments.Get.route) }
            Self.record("IntercomContracts1.Contacts.Subscriptions.Get.route", expected: 4) { Benchmark.consume(IntercomContracts1.Contacts.Subscriptions.Get.route) }
            Self.record("IntercomContracts1.Contacts.Subscriptions.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Subscriptions.Create.route) }
            Self.record("IntercomContracts1.Contacts.Subscriptions.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Subscriptions.Delete.route) }
            Self.record("IntercomContracts1.Contacts.Tags.Get.route", expected: 4) { Benchmark.consume(IntercomContracts1.Contacts.Tags.Get.route) }
            Self.record("IntercomContracts1.Contacts.Tags.Create.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Tags.Create.route) }
            Self.record("IntercomContracts1.Contacts.Tags.Delete.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Tags.Delete.route) }
            Self.record("IntercomContracts1.Contacts.Deleted.List.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Deleted.List.route) }
            Self.record("IntercomContracts1.Contacts.Merge.Preview.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Merge.Preview.Create.route) }
            Self.record("IntercomContracts1.Contacts.Merge.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Merge.Create.route) }
            Self.record("IntercomContracts1.Contacts.Search.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Search.Create.route) }
            Self.record("IntercomContracts1.Contacts.Activities.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Activities.Get.route) }
            Self.record("IntercomContracts1.Contacts.FindByExternalId.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.FindByExternalId.Get.route) }
            Self.record("IntercomContracts1.Contacts.Bulk.Delete.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Bulk.Delete.Create.route) }
            Self.record("IntercomContracts1.Contacts.Bulk.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Bulk.Create.route) }
            Self.record("IntercomContracts1.Contacts.Bulk.Update.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Bulk.Update.route) }
            Self.record("IntercomContracts1.Contacts.Bulk.Get.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Bulk.Get.route) }
            Self.record("IntercomContracts1.Contacts.Banners.Get.route", expected: 4) { Benchmark.consume(IntercomContracts1.Contacts.Banners.Get.route) }
            Self.record("IntercomContracts1.Contacts.Banners.Dismiss.route", expected: 4) { Benchmark.consume(IntercomContracts1.Contacts.Banners.Dismiss.route) }
            Self.record("IntercomContracts1.Contacts.MergeHistories.List.route", expected: 4) { Benchmark.consume(IntercomContracts1.Contacts.MergeHistories.List.route) }
            Self.record("IntercomContracts1.Contacts.Get.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Get.route) }
            Self.record("IntercomContracts1.Contacts.Update.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Update.route) }
            Self.record("IntercomContracts1.Contacts.Delete.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Delete.route) }
            Self.record("IntercomContracts1.Contacts.List.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.List.route) }
            Self.record("IntercomContracts1.Contacts.Create.route", expected: 2) { Benchmark.consume(IntercomContracts1.Contacts.Create.route) }
            Self.record("IntercomContracts1.Contacts.Archive.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Archive.route) }
            Self.record("IntercomContracts1.Contacts.Unarchive.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Unarchive.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("IntercomContracts1.Contacts.Block.route", expected: 3) { Benchmark.consume(IntercomContracts1.Contacts.Block.route) }
        }
    }
#endif
