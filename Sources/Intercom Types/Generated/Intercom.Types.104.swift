public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLog: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var performedBy: Intercom.ActivityLog.PerformedBy?
        public var metadata: Intercom.ActivityLogMetadata?
        public var createdAt: Int64?
        public var activityType: Intercom.ActivityLog.ActivityType?
        public var activityDescription: String?

        public init(
            type: String? = nil,
            id: String? = nil,
            performedBy: Intercom.ActivityLog.PerformedBy? = nil,
            metadata: Intercom.ActivityLogMetadata? = nil,
            createdAt: Int64? = nil,
            activityType: Intercom.ActivityLog.ActivityType? = nil,
            activityDescription: String? = nil
        ) {
            self.type = type
            self.id = id
            self.performedBy = performedBy
            self.metadata = metadata
            self.createdAt = createdAt
            self.activityType = activityType
            self.activityDescription = activityDescription
        }
    }
}

extension Intercom.ActivityLog.ActivityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin_avatar_change": .adminAvatarChange
            case "admin_away_mode_change": .adminAwayModeChange
            case "admin_occupancy_state_change": .adminOccupancyStateChange
            case "admin_channel_change": .adminChannelChange
            case "admin_deletion": .adminDeletion
            case "admin_deprovisioned": .adminDeprovisioned
            case "intercom_teammate_removal": .intercomTeammateRemoval
            case "admin_impersonation_consent_approved": .adminImpersonationConsentApproved
            case "admin_impersonation_consent_revoked": .adminImpersonationConsentRevoked
            case "admin_impersonation_end": .adminImpersonationEnd
            case "admin_impersonation_start": .adminImpersonationStart
            case "admin_invite_change": .adminInviteChange
            case "admin_bulk_invite_creation": .adminBulkInviteCreation
            case "admin_bulk_notification_settings_change": .adminBulkNotificationSettingsChange
            case "admin_invite_creation": .adminInviteCreation
            case "admin_invite_deletion": .adminInviteDeletion
            case "admin_unauthorized_sign_in_method": .adminUnauthorizedSignInMethod
            case "admin_login_failure": .adminLoginFailure
            case "admin_login_success": .adminLoginSuccess
            case "admin_logout": .adminLogout
            case "admin_login_attempts_reset": .adminLoginAttemptsReset
            case "admin_mobile_login_failure": .adminMobileLoginFailure
            case "admin_mobile_login_success": .adminMobileLoginSuccess
            case "admin_sign_in_method_expired": .adminSignInMethodExpired
            case "admin_password_reset_request": .adminPasswordResetRequest
            case "admin_password_reset_success": .adminPasswordResetSuccess
            case "admin_permission_change": .adminPermissionChange
            case "admin_provisioned": .adminProvisioned
            case "admin_name_change": .adminNameChange
            case "admin_email_change": .adminEmailChange
            case "admin_password_change": .adminPasswordChange
            case "admin_locale_change": .adminLocaleChange
            case "app_admin_join": .appAdminJoin
            case "app_authentication_method_change": .appAuthenticationMethodChange
            case "app_data_deletion": .appDataDeletion
            case "app_data_export": .appDataExport
            case "request_log_export_requested": .requestLogExportRequested
            case "workspace_deletion_request": .workspaceDeletionRequest
            case "workspace_owner_designation_change": .workspaceOwnerDesignationChange
            case "app_google_sso_domain_change": .appGoogleSsoDomainChange
            case "app_identity_verification_change": .appIdentityVerificationChange
            case "app_identity_verification_reminder_disabled": .appIdentityVerificationReminderDisabled
            case "identity_verification_unmarked": .identityVerificationUnmarked
            case "app_name_change": .appNameChange
            case "app_outbound_address_change": .appOutboundAddressChange
            case "app_package_installation": .appPackageInstallation
            case "app_package_token_regeneration": .appPackageTokenRegeneration
            case "app_package_uninstallation": .appPackageUninstallation
            case "developer_hub_secret_revealed": .developerHubSecretRevealed
            case "developer_hub_secret_copied": .developerHubSecretCopied
            case "app_team_creation": .appTeamCreation
            case "app_team_deletion": .appTeamDeletion
            case "app_team_membership_modification": .appTeamMembershipModification
            case "app_timezone_change": .appTimezoneChange
            case "app_webhook_creation": .appWebhookCreation
            case "app_webhook_deletion": .appWebhookDeletion
            case "articles_in_messenger_enabled_change": .articlesInMessengerEnabledChange
            case "automatic_domain_authentication_started": .automaticDomainAuthenticationStarted
            case "automatic_domain_authentication_complete": .automaticDomainAuthenticationComplete
            case "messenger_api_secret_creation": .messengerApiSecretCreation
            case "messenger_api_secret_deletion": .messengerApiSecretDeletion
            case "messenger_search_required_change": .messengerSearchRequiredChange
            case "messenger_spaces_change": .messengerSpacesChange
            case "bulk_data_export_creation": .bulkDataExportCreation
            case "bulk_data_export_delete": .bulkDataExportDelete
            case "bulk_data_export_run": .bulkDataExportRun
            case "bulk_data_export_settings_change": .bulkDataExportSettingsChange
            case "bulk_delete": .bulkDelete
            case "bulk_export": .bulkExport
            case "call_settings_change": .callSettingsChange
            case "campaign_deletion": .campaignDeletion
            case "campaign_state_change": .campaignStateChange
            case "content_sync_pair_creation": .contentSyncPairCreation
            case "content_sync_pair_deletion": .contentSyncPairDeletion
            case "content_sync_pair_run": .contentSyncPairRun
            case "content_sync_pair_update": .contentSyncPairUpdate
            case "conversation_attribute_archive": .conversationAttributeArchive
            case "conversation_deletion": .conversationDeletion
            case "conversation_deletion_schedule_creation": .conversationDeletionScheduleCreation
            case "conversation_deletion_schedule_state_change": .conversationDeletionScheduleStateChange
            case "conversation_deletion_schedule_update": .conversationDeletionScheduleUpdate
            case "conversation_hard_deletion_enqueued": .conversationHardDeletionEnqueued
            case "conversation_part_deletion": .conversationPartDeletion
            case "conversation_part_edited": .conversationPartEdited
            case "conversation_part_redaction": .conversationPartRedaction
            case "conversation_pdf_export": .conversationPdfExport
            case "conversation_redaction_enqueued": .conversationRedactionEnqueued
            case "conversation_sla_change": .conversationSlaChange
            case "conversation_topic_change": .conversationTopicChange
            case "conversation_topic_creation": .conversationTopicCreation
            case "conversation_topic_deletion": .conversationTopicDeletion
            case "csv_import_completion": .csvImportCompletion
            case "csv_import_creation": .csvImportCreation
            case "taxonomy_upload_creation": .taxonomyUploadCreation
            case "automation_roadmap_form_submission_creation": .automationRoadmapFormSubmissionCreation
            case "data_connector_log_retention_setting_creation": .dataConnectorLogRetentionSettingCreation
            case "data_connector_log_retention_setting_update": .dataConnectorLogRetentionSettingUpdate
            case "email_settings_change": .emailSettingsChange
            case "strip_inbound_email_links_change": .stripInboundEmailLinksChange
            case "help_center_settings_change": .helpCenterSettingsChange
            case "inbound_conversations_change": .inboundConversationsChange
            case "inbox_access_change": .inboxAccessChange
            case "inbox_bulk_action": .inboxBulkAction
            case "internal_agent_instruction_change": .internalAgentInstructionChange
            case "internal_agent_proposal_applied": .internalAgentProposalApplied
            case "message_deletion": .messageDeletion
            case "ruleset_activation": .rulesetActivation
            case "ruleset_deletion": .rulesetDeletion
            case "ruleset_creation": .rulesetCreation
            case "workflow_creation": .workflowCreation
            case "workflow_deletion": .workflowDeletion
            case "workflow_update": .workflowUpdate
            case "workflow_status_change": .workflowStatusChange
            case "workflow_participant_action_configured": .workflowParticipantActionConfigured
            case "oauth_token_revocation": .oauthTokenRevocation
            case "article_creation": .articleCreation
            case "article_deletion": .articleDeletion
            case "article_content_creation": .articleContentCreation
            case "article_content_update": .articleContentUpdate
            case "article_content_deletion": .articleContentDeletion
            case "article_content_published": .articleContentPublished
            case "article_content_unpublished": .articleContentUnpublished
            case "article_content_audience_updated": .articleContentAudienceUpdated
            case "message_state_change": .messageStateChange
            case "messenger_look_and_feel_change": .messengerLookAndFeelChange
            case "office_hours_change": .officeHoursChange
            case "office_hours_exception_change": .officeHoursExceptionChange
            case "role_change": .roleChange
            case "role_creation": .roleCreation
            case "role_deletion": .roleDeletion
            case "seat_change": .seatChange
            case "seat_revoke": .seatRevoke
            case "pre_migration_seat_expiration_date_change": .preMigrationSeatExpirationDateChange
            case "post_migration_seat_deletion": .postMigrationSeatDeletion
            case "post_migration_seat_update": .postMigrationSeatUpdate
            case "post_migration_seat_creation": .postMigrationSeatCreation
            case "security_settings_change": .securitySettingsChange
            case "temporary_expectation_auto_expired": .temporaryExpectationAutoExpired
            case "temporary_expectation_change": .temporaryExpectationChange
            case "temporary_expectation_messages_change": .temporaryExpectationMessagesChange
            case "welcome_message_change": .welcomeMessageChange
            case "start_conversation_button_text_change": .startConversationButtonTextChange
            case "upfront_email_collection_change": .upfrontEmailCollectionChange
            case "admin_assignment_limit_change": .adminAssignmentLimitChange
            case "admin_channel_limit_change": .adminChannelLimitChange
            case "admin_conversation_assignment_limit_change": .adminConversationAssignmentLimitChange
            case "admin_ticket_assignment_limit_change": .adminTicketAssignmentLimitChange
            case "admin_unassign_unsnoozed_at_capacity_change": .adminUnassignUnsnoozedAtCapacityChange
            case "team_assignment_limit_change": .teamAssignmentLimitChange
            case "teammate_skills_synced": .teammateSkillsSynced
            case "skill_category_created": .skillCategoryCreated
            case "skill_category_updated": .skillCategoryUpdated
            case "snooze_presets_change": .snoozePresetsChange
            case "team_skill_categories_updated": .teamSkillCategoriesUpdated
            case "admin_two_factor_auth_change": .adminTwoFactorAuthChange
            case "admin_two_factor_login_failure": .adminTwoFactorLoginFailure
            case "email_signature_change": .emailSignatureChange
            case "recovery_code_sent": .recoveryCodeSent
            case "billing_addressees_change": .billingAddresseesChange
            case "billing_addressees_bounced_and_removed": .billingAddresseesBouncedAndRemoved
            case "billing_details_change": .billingDetailsChange
            case "broadcast_deletion": .broadcastDeletion
            case "fin_opt_in": .finOptIn
            case "fin_free_usage_window_create": .finFreeUsageWindowCreate
            case "fin_free_usage_window_extension": .finFreeUsageWindowExtension
            case "fin_ingestion_consent": .finIngestionConsent
            case "ip_allowlist_setting_change": .ipAllowlistSettingChange
            case "rest_api_ip_allowlist_setting_change": .restApiIpAllowlistSettingChange
            case "messenger_platform_availability_change": .messengerPlatformAvailabilityChange
            case "messenger_platform_inactivity_disable_event": .messengerPlatformInactivityDisableEvent
            case "custom_report_update": .customReportUpdate
            case "custom_report_delete": .customReportDelete
            case "custom_report_create": .customReportCreate
            case "reporting_folder_create": .reportingFolderCreate
            case "reporting_folder_delete": .reportingFolderDelete
            case "teammate_office_hours_schedule_assign": .teammateOfficeHoursScheduleAssign
            case "teammate_office_hours_schedule_unassign": .teammateOfficeHoursScheduleUnassign
            case "report_snapshot_create": .reportSnapshotCreate
            case "report_scheduled_share_create": .reportScheduledShareCreate
            case "report_scheduled_share_update": .reportScheduledShareUpdate
            case "report_scheduled_share_delete": .reportScheduledShareDelete
            case "reporting_folder_name_change": .reportingFolderNameChange
            case "reporting_folder_position_change": .reportingFolderPositionChange
            case "reporting_folder_reports_change": .reportingFolderReportsChange
            case "reporting_folder_pin_change": .reportingFolderPinChange
            case "reporting_csv_export": .reportingCsvExport
            case "pii_data_revealed": .piiDataRevealed
            case "privacy_policy_notice_change": .privacyPolicyNoticeChange
            case "privacy_policy_notice_contents_change": .privacyPolicyNoticeContentsChange
            case "report_access_create": .reportAccessCreate
            case "report_access_delete": .reportAccessDelete
            case "report_access_update": .reportAccessUpdate
            case "fin_persisted_data_context_attribute_change": .finPersistedDataContextAttributeChange
            case "fin_sdr_connector_generated": .finSdrConnectorGenerated
            case "fin_sdr_connector_activated": .finSdrConnectorActivated
            case "fin_sdr_marketo_connected": .finSdrMarketoConnected
            case "fin_sdr_marketo_partition_selected": .finSdrMarketoPartitionSelected
            case "fin_sdr_marketo_disconnected": .finSdrMarketoDisconnected
            case "fin_sdr_playbook_updated": .finSdrPlaybookUpdated
            case "generic_ecommerce_connector_creation": .genericEcommerceConnectorCreation
            case "ai_agent_customization_settings_change": .aiAgentCustomizationSettingsChange
            case "ai_agent_identity_settings_change": .aiAgentIdentitySettingsChange
            case "ai_agent_multilingual_settings_change": .aiAgentMultilingualSettingsChange
            case "ai_agent_safety_guard_settings_change": .aiAgentSafetyGuardSettingsChange
            case "messenger_language_change": .messengerLanguageChange
            case "ai_agent_guidance_change": .aiAgentGuidanceChange
            case "ai_category_change": .aiCategoryChange
            case "escalation_rule_change": .escalationRuleChange
            case "hitl_rule_change": .hitlRuleChange
            case "safety_response_category_config_change": .safetyResponseCategoryConfigChange
            case "hitl_inbox_action": .hitlInboxAction
            case "brand_creation": .brandCreation
            case "brand_update": .brandUpdate
            case "brand_deletion": .brandDeletion
            case "brand_settings_change": .brandSettingsChange
            case "action_created": .actionCreated
            case "action_risk_accepted_change": .actionRiskAcceptedChange
            case "data_connector_security_warning_acknowledged": .dataConnectorSecurityWarningAcknowledged
            case "action_published": .actionPublished
            case "action_status_change": .actionStatusChange
            case "action_update": .actionUpdate
            case "allowed_attachment_filetypes_setting_change": .allowedAttachmentFiletypesSettingChange
            case "ai_agent_fin_playground_change": .aiAgentFinPlaygroundChange
            case "ai_agent_preview_token_generated": .aiAgentPreviewTokenGenerated
            case "selection_set_creation": .selectionSetCreation
            case "selection_set_archive": .selectionSetArchive
            case "series_creation": .seriesCreation
            case "series_deletion": .seriesDeletion
            case "series_settings_update": .seriesSettingsUpdate
            case "series_status_change": .seriesStatusChange
            case "series_update": .seriesUpdate
            case "messenger_launch_to_conversation_change": .messengerLaunchToConversationChange
            case "messenger_launcher_display_condition_change": .messengerLauncherDisplayConditionChange
            case "alias_mode_change": .aliasModeChange
            case "alias_name_change": .aliasNameChange
            case "hippa_compliance_settings_change": .hippaComplianceSettingsChange
            case "ai_inbox_translation_setting_change": .aiInboxTranslationSettingChange
            case "slack_integration_auto_promoted": .slackIntegrationAutoPromoted
            case "slack_oauth_fresh_install": .slackOauthFreshInstall
            case "slack_oauth_reinstall": .slackOauthReinstall
            case "slack_oauth_reauthentication": .slackOauthReauthentication
            case "slack_integration_uninstalled": .slackIntegrationUninstalled
            case "telegram_identity_reset": .telegramIdentityReset
            case "telegram_integration_installed": .telegramIntegrationInstalled
            case "telegram_integration_uninstalled": .telegramIntegrationUninstalled
            case "slack_user_association_setting_change": .slackUserAssociationSettingChange
            case "ms_teams_user_association_setting_change": .msTeamsUserAssociationSettingChange
            case "slack_integration_type_change": .slackIntegrationTypeChange
            case "slack_multi_conversational_changed": .slackMultiConversationalChanged
            case "whatsapp_direct_send_changed": .whatsappDirectSendChanged
            case "slack_user_token_creation": .slackUserTokenCreation
            case "standalone_channel_change": .standaloneChannelChange
            case "standalone_connection_config_change": .standaloneConnectionConfigChange
            case "standalone_schedule_sync_deletion": .standaloneScheduleSyncDeletion
            case "skill_category_deleted": .skillCategoryDeleted
            case "skill_based_routing_toggled": .skillBasedRoutingToggled
            case "consent_banner_settings_change": .consentBannerSettingsChange
            case "content_redaction_rule_creation": .contentRedactionRuleCreation
            case "content_redaction_rule_deletion": .contentRedactionRuleDeletion
            case "content_redaction_rule_update": .contentRedactionRuleUpdate
            case "content_suggestions_change": .contentSuggestionsChange
            case "suggestions_limiters_reset": .suggestionsLimitersReset
            case "custom_authentication_token_creation": .customAuthenticationTokenCreation
            case "custom_authentication_token_update": .customAuthenticationTokenUpdate
            case "custom_authentication_token_deletion": .customAuthenticationTokenDeletion
            case "device_token_deletion": .deviceTokenDeletion
            case "predictive_answers_settings_change": .predictiveAnswersSettingsChange
            case "custom_emoji_deletion": .customEmojiDeletion
            case "customer_facing_name_change": .customerFacingNameChange
            case "attach_uploads_inline_setting_change": .attachUploadsInlineSettingChange
            case "user_camera_attachments_setting_change": .userCameraAttachmentsSettingChange
            case "user_media_attachments_setting_change": .userMediaAttachmentsSettingChange
            case "user_file_attachments_setting_change": .userFileAttachmentsSettingChange
            case "file_upload_audience_predicates_setting_change": .fileUploadAudiencePredicatesSettingChange
            case "user_gifs_setting_change": .userGifsSettingChange
            case "user_emojis_setting_change": .userEmojisSettingChange
            case "user_voice_notes_setting_change": .userVoiceNotesSettingChange
            case "user_conversation_attachments_setting_change": .userConversationAttachmentsSettingChange
            case "teammate_gifs_setting_change": .teammateGifsSettingChange
            case "scim_group_creation": .scimGroupCreation
            case "scim_group_update": .scimGroupUpdate
            case "scim_groups_bulk_update": .scimGroupsBulkUpdate
            case "scim_group_deletion": .scimGroupDeletion
            case "scim_group_membership_change": .scimGroupMembershipChange
            case "scim_admin_role_change": .scimAdminRoleChange
            case "scim_admin_bulk_role_assignment": .scimAdminBulkRoleAssignment
            case "scim_admin_profile_update": .scimAdminProfileUpdate
            case "scim_admin_password_update": .scimAdminPasswordUpdate
            case "scim_system_enabled": .scimSystemEnabled
            case "scim_system_disabled": .scimSystemDisabled
            case "scim_settings_change": .scimSettingsChange
            case "macro_content_export_run": .macroContentExportRun
            case "personal_macro_admin_read": .personalMacroAdminRead
            case "personal_macro_admin_convert": .personalMacroAdminConvert
            case "personal_macro_admin_destroy": .personalMacroAdminDestroy
            case "macro_creation": .macroCreation
            case "macro_deletion": .macroDeletion
            case "macro_update": .macroUpdate
            case "macro_usage_export": .macroUsageExport
            case "mcp_server_created": .mcpServerCreated
            case "mcp_server_updated": .mcpServerUpdated
            case "mcp_server_deleted": .mcpServerDeleted
            case "mcp_server_enabled": .mcpServerEnabled
            case "mcp_server_disabled": .mcpServerDisabled
            case "mcp_server_oauth_connected": .mcpServerOauthConnected
            case "mcp_server_oauth_disconnected": .mcpServerOauthDisconnected
            case "mcp_server_reconnected": .mcpServerReconnected
            case "mcp_action_added": .mcpActionAdded
            case "mcp_actions_batch_added": .mcpActionsBatchAdded
            case "mcp_action_updated": .mcpActionUpdated
            case "mcp_action_removed": .mcpActionRemoved
            case "fin_agent_api_settings_change": .finAgentApiSettingsChange
            case "fin_procedures_hitl_settings_change": .finProceduresHitlSettingsChange
            case "fin_procedures_hitl_access_token_rotated": .finProceduresHitlAccessTokenRotated
            case "fin_procedure_teammate_input_submitted": .finProcedureTeammateInputSubmitted
            case "fin_skill_teammate_input_submitted": .finSkillTeammateInputSubmitted
            case "fin_agent_api_secret_revealed": .finAgentApiSecretRevealed
            case "fin_agent_api_secret_copied": .finAgentApiSecretCopied
            case "a2a_agent_registered": .a2aAgentRegistered
            case "a2a_agent_oauth_connected": .a2aAgentOauthConnected
            case "automatic_away_mode_setting_change": .automaticAwayModeSettingChange
            case "admin_occupancy_setting_change": .adminOccupancySettingChange
            case "unassign_unsnoozed_at_capacity_setting_change": .unassignUnsnoozedAtCapacitySettingChange
            case "unassign_unsnoozed_when_away_setting_change": .unassignUnsnoozedWhenAwaySettingChange
            case "unassign_triggers_setting_change": .unassignTriggersSettingChange
            case "malicious_domains_setting_change": .maliciousDomainsSettingChange
            case "trusted_domains_setting_change": .trustedDomainsSettingChange
            case "messenger_allowed_domains_change": .messengerAllowedDomainsChange
            case "qa_monitor_creation": .qaMonitorCreation
            case "qa_monitor_update": .qaMonitorUpdate
            case "qa_monitor_archive": .qaMonitorArchive
            case "qa_monitor_restore": .qaMonitorRestore
            case "qa_scorecard_creation": .qaScorecardCreation
            case "qa_scorecard_update": .qaScorecardUpdate
            case "qa_scorecard_archive": .qaScorecardArchive
            case "qa_review_plan_creation": .qaReviewPlanCreation
            case "qa_review_plan_archive": .qaReviewPlanArchive
            case "lead_to_user_merge": .leadToUserMerge
            case "user_to_user_merge": .userToUserMerge
            case "sales_messenger_configuration_change": .salesMessengerConfigurationChange
            case "shopify_refund_order": .shopifyRefundOrder
            case "shopify_replacement_order": .shopifyReplacementOrder
            case "shopify_gift_card_compensation": .shopifyGiftCardCompensation
            case "shopify_add_replacement_item": .shopifyAddReplacementItem
            case "shopify_disable_discount_code": .shopifyDisableDiscountCode
            case "shopify_disable_gift_card": .shopifyDisableGiftCard
            case "shopify_create_discount_code": .shopifyCreateDiscountCode
            case "shopify_update_shipping_address": .shopifyUpdateShippingAddress
            case "channel_identity_rule_change": .channelIdentityRuleChange
            case "topic_curation_set_live": .topicCurationSetLive
            case "hide_csat_from_agents_setting_change": .hideCsatFromAgentsSettingChange
            case "phone_purchase_diagnostic": .phonePurchaseDiagnostic
            case "phone_number_purchase": .phoneNumberPurchase
            case "sip_domain_provisioned": .sipDomainProvisioned
            case "sip_domain_deleted": .sipDomainDeleted
            case "sip_integration_stage_confirmed": .sipIntegrationStageConfirmed
            case "sip_header_mappings_updated": .sipHeaderMappingsUpdated
            case "phone_queue_call_pinned": .phoneQueueCallPinned
            case "phone_queue_call_unpinned": .phoneQueueCallUnpinned
            case "phone_queue_call_pin_cleared": .phoneQueueCallPinCleared
            case "outbound_phone_campaign_creation": .outboundPhoneCampaignCreation
            case "outbound_phone_campaign_change": .outboundPhoneCampaignChange
            case "outbound_phone_campaign_deletion": .outboundPhoneCampaignDeletion
            case "outbound_phone_campaign_state_change": .outboundPhoneCampaignStateChange
            case "outbound_phone_campaign_csv_upload": .outboundPhoneCampaignCsvUpload
            case "outbound_phone_campaign_import": .outboundPhoneCampaignImport
            case "outbound_phone_campaign_session_start": .outboundPhoneCampaignSessionStart
            case "channel_wrap_up_settings_change": .channelWrapUpSettingsChange
            case "ticket_state_customer_notifications_change": .ticketStateCustomerNotificationsChange
            case "schedule_template_update": .scheduleTemplateUpdate
            case "schedule_template_creation": .scheduleTemplateCreation
            case "schedule_template_deletion": .scheduleTemplateDeletion
            case "workstream_deletion": .workstreamDeletion
            case "schedule_template_apply": .scheduleTemplateApply
            case "wfm_calendar_events_bulk_create": .wfmCalendarEventsBulkCreate
            case "schedule_event_change": .scheduleEventChange
            case "schedule_events_changed": .scheduleEventsChanged
            case "wfm_google_calendar_connected": .wfmGoogleCalendarConnected
            case "wfm_google_calendar_disconnected": .wfmGoogleCalendarDisconnected
            case "wfm_google_calendar_sync_setting_change": .wfmGoogleCalendarSyncSettingChange
            case "github_sync_disconnected": .githubSyncDisconnected
            case "github_sync_cleanup_deleted_folder": .githubSyncCleanupDeletedFolder
            case "github_sync_installed": .githubSyncInstalled
            case "github_sync_connector_cloned": .githubSyncConnectorCloned
            case "github_sync_pulled": .githubSyncPulled
            case "fallback_admin_alias_change": .fallbackAdminAliasChange
            case "spam_email_deletion": .spamEmailDeletion
            case "snowflake_share_activated": .snowflakeShareActivated
            case "snowflake_share_torn_down": .snowflakeShareTornDown
            case "calendar_mapping_rule_creation": .calendarMappingRuleCreation
            case "calendar_mapping_rule_deletion": .calendarMappingRuleDeletion
            case "calendar_mapping_rule_update": .calendarMappingRuleUpdate
            case "activity_type_creation": .activityTypeCreation
            case "activity_type_deletion": .activityTypeDeletion
            case "activity_type_update": .activityTypeUpdate
            case "masked_admin_avatar_change": .maskedAdminAvatarChange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminAvatarChange: "admin_avatar_change"
        case .adminAwayModeChange: "admin_away_mode_change"
        case .adminOccupancyStateChange: "admin_occupancy_state_change"
        case .adminChannelChange: "admin_channel_change"
        case .adminDeletion: "admin_deletion"
        case .adminDeprovisioned: "admin_deprovisioned"
        case .intercomTeammateRemoval: "intercom_teammate_removal"
        case .adminImpersonationConsentApproved: "admin_impersonation_consent_approved"
        case .adminImpersonationConsentRevoked: "admin_impersonation_consent_revoked"
        case .adminImpersonationEnd: "admin_impersonation_end"
        case .adminImpersonationStart: "admin_impersonation_start"
        case .adminInviteChange: "admin_invite_change"
        case .adminBulkInviteCreation: "admin_bulk_invite_creation"
        case .adminBulkNotificationSettingsChange: "admin_bulk_notification_settings_change"
        case .adminInviteCreation: "admin_invite_creation"
        case .adminInviteDeletion: "admin_invite_deletion"
        case .adminUnauthorizedSignInMethod: "admin_unauthorized_sign_in_method"
        case .adminLoginFailure: "admin_login_failure"
        case .adminLoginSuccess: "admin_login_success"
        case .adminLogout: "admin_logout"
        case .adminLoginAttemptsReset: "admin_login_attempts_reset"
        case .adminMobileLoginFailure: "admin_mobile_login_failure"
        case .adminMobileLoginSuccess: "admin_mobile_login_success"
        case .adminSignInMethodExpired: "admin_sign_in_method_expired"
        case .adminPasswordResetRequest: "admin_password_reset_request"
        case .adminPasswordResetSuccess: "admin_password_reset_success"
        case .adminPermissionChange: "admin_permission_change"
        case .adminProvisioned: "admin_provisioned"
        case .adminNameChange: "admin_name_change"
        case .adminEmailChange: "admin_email_change"
        case .adminPasswordChange: "admin_password_change"
        case .adminLocaleChange: "admin_locale_change"
        case .appAdminJoin: "app_admin_join"
        case .appAuthenticationMethodChange: "app_authentication_method_change"
        case .appDataDeletion: "app_data_deletion"
        case .appDataExport: "app_data_export"
        case .requestLogExportRequested: "request_log_export_requested"
        case .workspaceDeletionRequest: "workspace_deletion_request"
        case .workspaceOwnerDesignationChange: "workspace_owner_designation_change"
        case .appGoogleSsoDomainChange: "app_google_sso_domain_change"
        case .appIdentityVerificationChange: "app_identity_verification_change"
        case .appIdentityVerificationReminderDisabled: "app_identity_verification_reminder_disabled"
        case .identityVerificationUnmarked: "identity_verification_unmarked"
        case .appNameChange: "app_name_change"
        case .appOutboundAddressChange: "app_outbound_address_change"
        case .appPackageInstallation: "app_package_installation"
        case .appPackageTokenRegeneration: "app_package_token_regeneration"
        case .appPackageUninstallation: "app_package_uninstallation"
        case .developerHubSecretRevealed: "developer_hub_secret_revealed"
        case .developerHubSecretCopied: "developer_hub_secret_copied"
        case .appTeamCreation: "app_team_creation"
        case .appTeamDeletion: "app_team_deletion"
        case .appTeamMembershipModification: "app_team_membership_modification"
        case .appTimezoneChange: "app_timezone_change"
        case .appWebhookCreation: "app_webhook_creation"
        case .appWebhookDeletion: "app_webhook_deletion"
        case .articlesInMessengerEnabledChange: "articles_in_messenger_enabled_change"
        case .automaticDomainAuthenticationStarted: "automatic_domain_authentication_started"
        case .automaticDomainAuthenticationComplete: "automatic_domain_authentication_complete"
        case .messengerApiSecretCreation: "messenger_api_secret_creation"
        case .messengerApiSecretDeletion: "messenger_api_secret_deletion"
        case .messengerSearchRequiredChange: "messenger_search_required_change"
        case .messengerSpacesChange: "messenger_spaces_change"
        case .bulkDataExportCreation: "bulk_data_export_creation"
        case .bulkDataExportDelete: "bulk_data_export_delete"
        case .bulkDataExportRun: "bulk_data_export_run"
        case .bulkDataExportSettingsChange: "bulk_data_export_settings_change"
        case .bulkDelete: "bulk_delete"
        case .bulkExport: "bulk_export"
        case .callSettingsChange: "call_settings_change"
        case .campaignDeletion: "campaign_deletion"
        case .campaignStateChange: "campaign_state_change"
        case .contentSyncPairCreation: "content_sync_pair_creation"
        case .contentSyncPairDeletion: "content_sync_pair_deletion"
        case .contentSyncPairRun: "content_sync_pair_run"
        case .contentSyncPairUpdate: "content_sync_pair_update"
        case .conversationAttributeArchive: "conversation_attribute_archive"
        case .conversationDeletion: "conversation_deletion"
        case .conversationDeletionScheduleCreation: "conversation_deletion_schedule_creation"
        case .conversationDeletionScheduleStateChange: "conversation_deletion_schedule_state_change"
        case .conversationDeletionScheduleUpdate: "conversation_deletion_schedule_update"
        case .conversationHardDeletionEnqueued: "conversation_hard_deletion_enqueued"
        case .conversationPartDeletion: "conversation_part_deletion"
        case .conversationPartEdited: "conversation_part_edited"
        case .conversationPartRedaction: "conversation_part_redaction"
        case .conversationPdfExport: "conversation_pdf_export"
        case .conversationRedactionEnqueued: "conversation_redaction_enqueued"
        case .conversationSlaChange: "conversation_sla_change"
        case .conversationTopicChange: "conversation_topic_change"
        case .conversationTopicCreation: "conversation_topic_creation"
        case .conversationTopicDeletion: "conversation_topic_deletion"
        case .csvImportCompletion: "csv_import_completion"
        case .csvImportCreation: "csv_import_creation"
        case .taxonomyUploadCreation: "taxonomy_upload_creation"
        case .automationRoadmapFormSubmissionCreation: "automation_roadmap_form_submission_creation"
        case .dataConnectorLogRetentionSettingCreation: "data_connector_log_retention_setting_creation"
        case .dataConnectorLogRetentionSettingUpdate: "data_connector_log_retention_setting_update"
        case .emailSettingsChange: "email_settings_change"
        case .stripInboundEmailLinksChange: "strip_inbound_email_links_change"
        case .helpCenterSettingsChange: "help_center_settings_change"
        case .inboundConversationsChange: "inbound_conversations_change"
        case .inboxAccessChange: "inbox_access_change"
        case .inboxBulkAction: "inbox_bulk_action"
        case .internalAgentInstructionChange: "internal_agent_instruction_change"
        case .internalAgentProposalApplied: "internal_agent_proposal_applied"
        case .messageDeletion: "message_deletion"
        case .rulesetActivation: "ruleset_activation"
        case .rulesetDeletion: "ruleset_deletion"
        case .rulesetCreation: "ruleset_creation"
        case .workflowCreation: "workflow_creation"
        case .workflowDeletion: "workflow_deletion"
        case .workflowUpdate: "workflow_update"
        case .workflowStatusChange: "workflow_status_change"
        case .workflowParticipantActionConfigured: "workflow_participant_action_configured"
        case .oauthTokenRevocation: "oauth_token_revocation"
        case .articleCreation: "article_creation"
        case .articleDeletion: "article_deletion"
        case .articleContentCreation: "article_content_creation"
        case .articleContentUpdate: "article_content_update"
        case .articleContentDeletion: "article_content_deletion"
        case .articleContentPublished: "article_content_published"
        case .articleContentUnpublished: "article_content_unpublished"
        case .articleContentAudienceUpdated: "article_content_audience_updated"
        case .messageStateChange: "message_state_change"
        case .messengerLookAndFeelChange: "messenger_look_and_feel_change"
        case .officeHoursChange: "office_hours_change"
        case .officeHoursExceptionChange: "office_hours_exception_change"
        case .roleChange: "role_change"
        case .roleCreation: "role_creation"
        case .roleDeletion: "role_deletion"
        case .seatChange: "seat_change"
        case .seatRevoke: "seat_revoke"
        case .preMigrationSeatExpirationDateChange: "pre_migration_seat_expiration_date_change"
        case .postMigrationSeatDeletion: "post_migration_seat_deletion"
        case .postMigrationSeatUpdate: "post_migration_seat_update"
        case .postMigrationSeatCreation: "post_migration_seat_creation"
        case .securitySettingsChange: "security_settings_change"
        case .temporaryExpectationAutoExpired: "temporary_expectation_auto_expired"
        case .temporaryExpectationChange: "temporary_expectation_change"
        case .temporaryExpectationMessagesChange: "temporary_expectation_messages_change"
        case .welcomeMessageChange: "welcome_message_change"
        case .startConversationButtonTextChange: "start_conversation_button_text_change"
        case .upfrontEmailCollectionChange: "upfront_email_collection_change"
        case .adminAssignmentLimitChange: "admin_assignment_limit_change"
        case .adminChannelLimitChange: "admin_channel_limit_change"
        case .adminConversationAssignmentLimitChange: "admin_conversation_assignment_limit_change"
        case .adminTicketAssignmentLimitChange: "admin_ticket_assignment_limit_change"
        case .adminUnassignUnsnoozedAtCapacityChange: "admin_unassign_unsnoozed_at_capacity_change"
        case .teamAssignmentLimitChange: "team_assignment_limit_change"
        case .teammateSkillsSynced: "teammate_skills_synced"
        case .skillCategoryCreated: "skill_category_created"
        case .skillCategoryUpdated: "skill_category_updated"
        case .snoozePresetsChange: "snooze_presets_change"
        case .teamSkillCategoriesUpdated: "team_skill_categories_updated"
        case .adminTwoFactorAuthChange: "admin_two_factor_auth_change"
        case .adminTwoFactorLoginFailure: "admin_two_factor_login_failure"
        case .emailSignatureChange: "email_signature_change"
        case .recoveryCodeSent: "recovery_code_sent"
        case .billingAddresseesChange: "billing_addressees_change"
        case .billingAddresseesBouncedAndRemoved: "billing_addressees_bounced_and_removed"
        case .billingDetailsChange: "billing_details_change"
        case .broadcastDeletion: "broadcast_deletion"
        case .finOptIn: "fin_opt_in"
        case .finFreeUsageWindowCreate: "fin_free_usage_window_create"
        case .finFreeUsageWindowExtension: "fin_free_usage_window_extension"
        case .finIngestionConsent: "fin_ingestion_consent"
        case .ipAllowlistSettingChange: "ip_allowlist_setting_change"
        case .restApiIpAllowlistSettingChange: "rest_api_ip_allowlist_setting_change"
        case .messengerPlatformAvailabilityChange: "messenger_platform_availability_change"
        case .messengerPlatformInactivityDisableEvent: "messenger_platform_inactivity_disable_event"
        case .customReportUpdate: "custom_report_update"
        case .customReportDelete: "custom_report_delete"
        case .customReportCreate: "custom_report_create"
        case .reportingFolderCreate: "reporting_folder_create"
        case .reportingFolderDelete: "reporting_folder_delete"
        case .teammateOfficeHoursScheduleAssign: "teammate_office_hours_schedule_assign"
        case .teammateOfficeHoursScheduleUnassign: "teammate_office_hours_schedule_unassign"
        case .reportSnapshotCreate: "report_snapshot_create"
        case .reportScheduledShareCreate: "report_scheduled_share_create"
        case .reportScheduledShareUpdate: "report_scheduled_share_update"
        case .reportScheduledShareDelete: "report_scheduled_share_delete"
        case .reportingFolderNameChange: "reporting_folder_name_change"
        case .reportingFolderPositionChange: "reporting_folder_position_change"
        case .reportingFolderReportsChange: "reporting_folder_reports_change"
        case .reportingFolderPinChange: "reporting_folder_pin_change"
        case .reportingCsvExport: "reporting_csv_export"
        case .piiDataRevealed: "pii_data_revealed"
        case .privacyPolicyNoticeChange: "privacy_policy_notice_change"
        case .privacyPolicyNoticeContentsChange: "privacy_policy_notice_contents_change"
        case .reportAccessCreate: "report_access_create"
        case .reportAccessDelete: "report_access_delete"
        case .reportAccessUpdate: "report_access_update"
        case .finPersistedDataContextAttributeChange: "fin_persisted_data_context_attribute_change"
        case .finSdrConnectorGenerated: "fin_sdr_connector_generated"
        case .finSdrConnectorActivated: "fin_sdr_connector_activated"
        case .finSdrMarketoConnected: "fin_sdr_marketo_connected"
        case .finSdrMarketoPartitionSelected: "fin_sdr_marketo_partition_selected"
        case .finSdrMarketoDisconnected: "fin_sdr_marketo_disconnected"
        case .finSdrPlaybookUpdated: "fin_sdr_playbook_updated"
        case .genericEcommerceConnectorCreation: "generic_ecommerce_connector_creation"
        case .aiAgentCustomizationSettingsChange: "ai_agent_customization_settings_change"
        case .aiAgentIdentitySettingsChange: "ai_agent_identity_settings_change"
        case .aiAgentMultilingualSettingsChange: "ai_agent_multilingual_settings_change"
        case .aiAgentSafetyGuardSettingsChange: "ai_agent_safety_guard_settings_change"
        case .messengerLanguageChange: "messenger_language_change"
        case .aiAgentGuidanceChange: "ai_agent_guidance_change"
        case .aiCategoryChange: "ai_category_change"
        case .escalationRuleChange: "escalation_rule_change"
        case .hitlRuleChange: "hitl_rule_change"
        case .safetyResponseCategoryConfigChange: "safety_response_category_config_change"
        case .hitlInboxAction: "hitl_inbox_action"
        case .brandCreation: "brand_creation"
        case .brandUpdate: "brand_update"
        case .brandDeletion: "brand_deletion"
        case .brandSettingsChange: "brand_settings_change"
        case .actionCreated: "action_created"
        case .actionRiskAcceptedChange: "action_risk_accepted_change"
        case .dataConnectorSecurityWarningAcknowledged: "data_connector_security_warning_acknowledged"
        case .actionPublished: "action_published"
        case .actionStatusChange: "action_status_change"
        case .actionUpdate: "action_update"
        case .allowedAttachmentFiletypesSettingChange: "allowed_attachment_filetypes_setting_change"
        case .aiAgentFinPlaygroundChange: "ai_agent_fin_playground_change"
        case .aiAgentPreviewTokenGenerated: "ai_agent_preview_token_generated"
        case .selectionSetCreation: "selection_set_creation"
        case .selectionSetArchive: "selection_set_archive"
        case .seriesCreation: "series_creation"
        case .seriesDeletion: "series_deletion"
        case .seriesSettingsUpdate: "series_settings_update"
        case .seriesStatusChange: "series_status_change"
        case .seriesUpdate: "series_update"
        case .messengerLaunchToConversationChange: "messenger_launch_to_conversation_change"
        case .messengerLauncherDisplayConditionChange: "messenger_launcher_display_condition_change"
        case .aliasModeChange: "alias_mode_change"
        case .aliasNameChange: "alias_name_change"
        case .hippaComplianceSettingsChange: "hippa_compliance_settings_change"
        case .aiInboxTranslationSettingChange: "ai_inbox_translation_setting_change"
        case .slackIntegrationAutoPromoted: "slack_integration_auto_promoted"
        case .slackOauthFreshInstall: "slack_oauth_fresh_install"
        case .slackOauthReinstall: "slack_oauth_reinstall"
        case .slackOauthReauthentication: "slack_oauth_reauthentication"
        case .slackIntegrationUninstalled: "slack_integration_uninstalled"
        case .telegramIdentityReset: "telegram_identity_reset"
        case .telegramIntegrationInstalled: "telegram_integration_installed"
        case .telegramIntegrationUninstalled: "telegram_integration_uninstalled"
        case .slackUserAssociationSettingChange: "slack_user_association_setting_change"
        case .msTeamsUserAssociationSettingChange: "ms_teams_user_association_setting_change"
        case .slackIntegrationTypeChange: "slack_integration_type_change"
        case .slackMultiConversationalChanged: "slack_multi_conversational_changed"
        case .whatsappDirectSendChanged: "whatsapp_direct_send_changed"
        case .slackUserTokenCreation: "slack_user_token_creation"
        case .standaloneChannelChange: "standalone_channel_change"
        case .standaloneConnectionConfigChange: "standalone_connection_config_change"
        case .standaloneScheduleSyncDeletion: "standalone_schedule_sync_deletion"
        case .skillCategoryDeleted: "skill_category_deleted"
        case .skillBasedRoutingToggled: "skill_based_routing_toggled"
        case .consentBannerSettingsChange: "consent_banner_settings_change"
        case .contentRedactionRuleCreation: "content_redaction_rule_creation"
        case .contentRedactionRuleDeletion: "content_redaction_rule_deletion"
        case .contentRedactionRuleUpdate: "content_redaction_rule_update"
        case .contentSuggestionsChange: "content_suggestions_change"
        case .suggestionsLimitersReset: "suggestions_limiters_reset"
        case .customAuthenticationTokenCreation: "custom_authentication_token_creation"
        case .customAuthenticationTokenUpdate: "custom_authentication_token_update"
        case .customAuthenticationTokenDeletion: "custom_authentication_token_deletion"
        case .deviceTokenDeletion: "device_token_deletion"
        case .predictiveAnswersSettingsChange: "predictive_answers_settings_change"
        case .customEmojiDeletion: "custom_emoji_deletion"
        case .customerFacingNameChange: "customer_facing_name_change"
        case .attachUploadsInlineSettingChange: "attach_uploads_inline_setting_change"
        case .userCameraAttachmentsSettingChange: "user_camera_attachments_setting_change"
        case .userMediaAttachmentsSettingChange: "user_media_attachments_setting_change"
        case .userFileAttachmentsSettingChange: "user_file_attachments_setting_change"
        case .fileUploadAudiencePredicatesSettingChange: "file_upload_audience_predicates_setting_change"
        case .userGifsSettingChange: "user_gifs_setting_change"
        case .userEmojisSettingChange: "user_emojis_setting_change"
        case .userVoiceNotesSettingChange: "user_voice_notes_setting_change"
        case .userConversationAttachmentsSettingChange: "user_conversation_attachments_setting_change"
        case .teammateGifsSettingChange: "teammate_gifs_setting_change"
        case .scimGroupCreation: "scim_group_creation"
        case .scimGroupUpdate: "scim_group_update"
        case .scimGroupsBulkUpdate: "scim_groups_bulk_update"
        case .scimGroupDeletion: "scim_group_deletion"
        case .scimGroupMembershipChange: "scim_group_membership_change"
        case .scimAdminRoleChange: "scim_admin_role_change"
        case .scimAdminBulkRoleAssignment: "scim_admin_bulk_role_assignment"
        case .scimAdminProfileUpdate: "scim_admin_profile_update"
        case .scimAdminPasswordUpdate: "scim_admin_password_update"
        case .scimSystemEnabled: "scim_system_enabled"
        case .scimSystemDisabled: "scim_system_disabled"
        case .scimSettingsChange: "scim_settings_change"
        case .macroContentExportRun: "macro_content_export_run"
        case .personalMacroAdminRead: "personal_macro_admin_read"
        case .personalMacroAdminConvert: "personal_macro_admin_convert"
        case .personalMacroAdminDestroy: "personal_macro_admin_destroy"
        case .macroCreation: "macro_creation"
        case .macroDeletion: "macro_deletion"
        case .macroUpdate: "macro_update"
        case .macroUsageExport: "macro_usage_export"
        case .mcpServerCreated: "mcp_server_created"
        case .mcpServerUpdated: "mcp_server_updated"
        case .mcpServerDeleted: "mcp_server_deleted"
        case .mcpServerEnabled: "mcp_server_enabled"
        case .mcpServerDisabled: "mcp_server_disabled"
        case .mcpServerOauthConnected: "mcp_server_oauth_connected"
        case .mcpServerOauthDisconnected: "mcp_server_oauth_disconnected"
        case .mcpServerReconnected: "mcp_server_reconnected"
        case .mcpActionAdded: "mcp_action_added"
        case .mcpActionsBatchAdded: "mcp_actions_batch_added"
        case .mcpActionUpdated: "mcp_action_updated"
        case .mcpActionRemoved: "mcp_action_removed"
        case .finAgentApiSettingsChange: "fin_agent_api_settings_change"
        case .finProceduresHitlSettingsChange: "fin_procedures_hitl_settings_change"
        case .finProceduresHitlAccessTokenRotated: "fin_procedures_hitl_access_token_rotated"
        case .finProcedureTeammateInputSubmitted: "fin_procedure_teammate_input_submitted"
        case .finSkillTeammateInputSubmitted: "fin_skill_teammate_input_submitted"
        case .finAgentApiSecretRevealed: "fin_agent_api_secret_revealed"
        case .finAgentApiSecretCopied: "fin_agent_api_secret_copied"
        case .a2aAgentRegistered: "a2a_agent_registered"
        case .a2aAgentOauthConnected: "a2a_agent_oauth_connected"
        case .automaticAwayModeSettingChange: "automatic_away_mode_setting_change"
        case .adminOccupancySettingChange: "admin_occupancy_setting_change"
        case .unassignUnsnoozedAtCapacitySettingChange: "unassign_unsnoozed_at_capacity_setting_change"
        case .unassignUnsnoozedWhenAwaySettingChange: "unassign_unsnoozed_when_away_setting_change"
        case .unassignTriggersSettingChange: "unassign_triggers_setting_change"
        case .maliciousDomainsSettingChange: "malicious_domains_setting_change"
        case .trustedDomainsSettingChange: "trusted_domains_setting_change"
        case .messengerAllowedDomainsChange: "messenger_allowed_domains_change"
        case .qaMonitorCreation: "qa_monitor_creation"
        case .qaMonitorUpdate: "qa_monitor_update"
        case .qaMonitorArchive: "qa_monitor_archive"
        case .qaMonitorRestore: "qa_monitor_restore"
        case .qaScorecardCreation: "qa_scorecard_creation"
        case .qaScorecardUpdate: "qa_scorecard_update"
        case .qaScorecardArchive: "qa_scorecard_archive"
        case .qaReviewPlanCreation: "qa_review_plan_creation"
        case .qaReviewPlanArchive: "qa_review_plan_archive"
        case .leadToUserMerge: "lead_to_user_merge"
        case .userToUserMerge: "user_to_user_merge"
        case .salesMessengerConfigurationChange: "sales_messenger_configuration_change"
        case .shopifyRefundOrder: "shopify_refund_order"
        case .shopifyReplacementOrder: "shopify_replacement_order"
        case .shopifyGiftCardCompensation: "shopify_gift_card_compensation"
        case .shopifyAddReplacementItem: "shopify_add_replacement_item"
        case .shopifyDisableDiscountCode: "shopify_disable_discount_code"
        case .shopifyDisableGiftCard: "shopify_disable_gift_card"
        case .shopifyCreateDiscountCode: "shopify_create_discount_code"
        case .shopifyUpdateShippingAddress: "shopify_update_shipping_address"
        case .channelIdentityRuleChange: "channel_identity_rule_change"
        case .topicCurationSetLive: "topic_curation_set_live"
        case .hideCsatFromAgentsSettingChange: "hide_csat_from_agents_setting_change"
        case .phonePurchaseDiagnostic: "phone_purchase_diagnostic"
        case .phoneNumberPurchase: "phone_number_purchase"
        case .sipDomainProvisioned: "sip_domain_provisioned"
        case .sipDomainDeleted: "sip_domain_deleted"
        case .sipIntegrationStageConfirmed: "sip_integration_stage_confirmed"
        case .sipHeaderMappingsUpdated: "sip_header_mappings_updated"
        case .phoneQueueCallPinned: "phone_queue_call_pinned"
        case .phoneQueueCallUnpinned: "phone_queue_call_unpinned"
        case .phoneQueueCallPinCleared: "phone_queue_call_pin_cleared"
        case .outboundPhoneCampaignCreation: "outbound_phone_campaign_creation"
        case .outboundPhoneCampaignChange: "outbound_phone_campaign_change"
        case .outboundPhoneCampaignDeletion: "outbound_phone_campaign_deletion"
        case .outboundPhoneCampaignStateChange: "outbound_phone_campaign_state_change"
        case .outboundPhoneCampaignCsvUpload: "outbound_phone_campaign_csv_upload"
        case .outboundPhoneCampaignImport: "outbound_phone_campaign_import"
        case .outboundPhoneCampaignSessionStart: "outbound_phone_campaign_session_start"
        case .channelWrapUpSettingsChange: "channel_wrap_up_settings_change"
        case .ticketStateCustomerNotificationsChange: "ticket_state_customer_notifications_change"
        case .scheduleTemplateUpdate: "schedule_template_update"
        case .scheduleTemplateCreation: "schedule_template_creation"
        case .scheduleTemplateDeletion: "schedule_template_deletion"
        case .workstreamDeletion: "workstream_deletion"
        case .scheduleTemplateApply: "schedule_template_apply"
        case .wfmCalendarEventsBulkCreate: "wfm_calendar_events_bulk_create"
        case .scheduleEventChange: "schedule_event_change"
        case .scheduleEventsChanged: "schedule_events_changed"
        case .wfmGoogleCalendarConnected: "wfm_google_calendar_connected"
        case .wfmGoogleCalendarDisconnected: "wfm_google_calendar_disconnected"
        case .wfmGoogleCalendarSyncSettingChange: "wfm_google_calendar_sync_setting_change"
        case .githubSyncDisconnected: "github_sync_disconnected"
        case .githubSyncCleanupDeletedFolder: "github_sync_cleanup_deleted_folder"
        case .githubSyncInstalled: "github_sync_installed"
        case .githubSyncConnectorCloned: "github_sync_connector_cloned"
        case .githubSyncPulled: "github_sync_pulled"
        case .fallbackAdminAliasChange: "fallback_admin_alias_change"
        case .spamEmailDeletion: "spam_email_deletion"
        case .snowflakeShareActivated: "snowflake_share_activated"
        case .snowflakeShareTornDown: "snowflake_share_torn_down"
        case .calendarMappingRuleCreation: "calendar_mapping_rule_creation"
        case .calendarMappingRuleDeletion: "calendar_mapping_rule_deletion"
        case .calendarMappingRuleUpdate: "calendar_mapping_rule_update"
        case .activityTypeCreation: "activity_type_creation"
        case .activityTypeDeletion: "activity_type_deletion"
        case .activityTypeUpdate: "activity_type_update"
        case .maskedAdminAvatarChange: "masked_admin_avatar_change"
        case .other(let value): value
        }
    }
}

extension Intercom.ActivityLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformedBy: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var email: String?
        public var ip: String?

        public init(type: String? = nil, id: String? = nil, email: String? = nil, ip: String? = nil) {
            self.type = type
            self.id = id
            self.email = email
            self.ip = ip
        }
    }
}

extension Intercom.ActivityLog {
    public enum ActivityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminAvatarChange
        case adminAwayModeChange
        case adminOccupancyStateChange
        case adminChannelChange
        case adminDeletion
        case adminDeprovisioned
        case intercomTeammateRemoval
        case adminImpersonationConsentApproved
        case adminImpersonationConsentRevoked
        case adminImpersonationEnd
        case adminImpersonationStart
        case adminInviteChange
        case adminBulkInviteCreation
        case adminBulkNotificationSettingsChange
        case adminInviteCreation
        case adminInviteDeletion
        case adminUnauthorizedSignInMethod
        case adminLoginFailure
        case adminLoginSuccess
        case adminLogout
        case adminLoginAttemptsReset
        case adminMobileLoginFailure
        case adminMobileLoginSuccess
        case adminSignInMethodExpired
        case adminPasswordResetRequest
        case adminPasswordResetSuccess
        case adminPermissionChange
        case adminProvisioned
        case adminNameChange
        case adminEmailChange
        case adminPasswordChange
        case adminLocaleChange
        case appAdminJoin
        case appAuthenticationMethodChange
        case appDataDeletion
        case appDataExport
        case requestLogExportRequested
        case workspaceDeletionRequest
        case workspaceOwnerDesignationChange
        case appGoogleSsoDomainChange
        case appIdentityVerificationChange
        case appIdentityVerificationReminderDisabled
        case identityVerificationUnmarked
        case appNameChange
        case appOutboundAddressChange
        case appPackageInstallation
        case appPackageTokenRegeneration
        case appPackageUninstallation
        case developerHubSecretRevealed
        case developerHubSecretCopied
        case appTeamCreation
        case appTeamDeletion
        case appTeamMembershipModification
        case appTimezoneChange
        case appWebhookCreation
        case appWebhookDeletion
        case articlesInMessengerEnabledChange
        case automaticDomainAuthenticationStarted
        case automaticDomainAuthenticationComplete
        case messengerApiSecretCreation
        case messengerApiSecretDeletion
        case messengerSearchRequiredChange
        case messengerSpacesChange
        case bulkDataExportCreation
        case bulkDataExportDelete
        case bulkDataExportRun
        case bulkDataExportSettingsChange
        case bulkDelete
        case bulkExport
        case callSettingsChange
        case campaignDeletion
        case campaignStateChange
        case contentSyncPairCreation
        case contentSyncPairDeletion
        case contentSyncPairRun
        case contentSyncPairUpdate
        case conversationAttributeArchive
        case conversationDeletion
        case conversationDeletionScheduleCreation
        case conversationDeletionScheduleStateChange
        case conversationDeletionScheduleUpdate
        case conversationHardDeletionEnqueued
        case conversationPartDeletion
        case conversationPartEdited
        case conversationPartRedaction
        case conversationPdfExport
        case conversationRedactionEnqueued
        case conversationSlaChange
        case conversationTopicChange
        case conversationTopicCreation
        case conversationTopicDeletion
        case csvImportCompletion
        case csvImportCreation
        case taxonomyUploadCreation
        case automationRoadmapFormSubmissionCreation
        case dataConnectorLogRetentionSettingCreation
        case dataConnectorLogRetentionSettingUpdate
        case emailSettingsChange
        case stripInboundEmailLinksChange
        case helpCenterSettingsChange
        case inboundConversationsChange
        case inboxAccessChange
        case inboxBulkAction
        case internalAgentInstructionChange
        case internalAgentProposalApplied
        case messageDeletion
        case rulesetActivation
        case rulesetDeletion
        case rulesetCreation
        case workflowCreation
        case workflowDeletion
        case workflowUpdate
        case workflowStatusChange
        case workflowParticipantActionConfigured
        case oauthTokenRevocation
        case articleCreation
        case articleDeletion
        case articleContentCreation
        case articleContentUpdate
        case articleContentDeletion
        case articleContentPublished
        case articleContentUnpublished
        case articleContentAudienceUpdated
        case messageStateChange
        case messengerLookAndFeelChange
        case officeHoursChange
        case officeHoursExceptionChange
        case roleChange
        case roleCreation
        case roleDeletion
        case seatChange
        case seatRevoke
        case preMigrationSeatExpirationDateChange
        case postMigrationSeatDeletion
        case postMigrationSeatUpdate
        case postMigrationSeatCreation
        case securitySettingsChange
        case temporaryExpectationAutoExpired
        case temporaryExpectationChange
        case temporaryExpectationMessagesChange
        case welcomeMessageChange
        case startConversationButtonTextChange
        case upfrontEmailCollectionChange
        case adminAssignmentLimitChange
        case adminChannelLimitChange
        case adminConversationAssignmentLimitChange
        case adminTicketAssignmentLimitChange
        case adminUnassignUnsnoozedAtCapacityChange
        case teamAssignmentLimitChange
        case teammateSkillsSynced
        case skillCategoryCreated
        case skillCategoryUpdated
        case snoozePresetsChange
        case teamSkillCategoriesUpdated
        case adminTwoFactorAuthChange
        case adminTwoFactorLoginFailure
        case emailSignatureChange
        case recoveryCodeSent
        case billingAddresseesChange
        case billingAddresseesBouncedAndRemoved
        case billingDetailsChange
        case broadcastDeletion
        case finOptIn
        case finFreeUsageWindowCreate
        case finFreeUsageWindowExtension
        case finIngestionConsent
        case ipAllowlistSettingChange
        case restApiIpAllowlistSettingChange
        case messengerPlatformAvailabilityChange
        case messengerPlatformInactivityDisableEvent
        case customReportUpdate
        case customReportDelete
        case customReportCreate
        case reportingFolderCreate
        case reportingFolderDelete
        case teammateOfficeHoursScheduleAssign
        case teammateOfficeHoursScheduleUnassign
        case reportSnapshotCreate
        case reportScheduledShareCreate
        case reportScheduledShareUpdate
        case reportScheduledShareDelete
        case reportingFolderNameChange
        case reportingFolderPositionChange
        case reportingFolderReportsChange
        case reportingFolderPinChange
        case reportingCsvExport
        case piiDataRevealed
        case privacyPolicyNoticeChange
        case privacyPolicyNoticeContentsChange
        case reportAccessCreate
        case reportAccessDelete
        case reportAccessUpdate
        case finPersistedDataContextAttributeChange
        case finSdrConnectorGenerated
        case finSdrConnectorActivated
        case finSdrMarketoConnected
        case finSdrMarketoPartitionSelected
        case finSdrMarketoDisconnected
        case finSdrPlaybookUpdated
        case genericEcommerceConnectorCreation
        case aiAgentCustomizationSettingsChange
        case aiAgentIdentitySettingsChange
        case aiAgentMultilingualSettingsChange
        case aiAgentSafetyGuardSettingsChange
        case messengerLanguageChange
        case aiAgentGuidanceChange
        case aiCategoryChange
        case escalationRuleChange
        case hitlRuleChange
        case safetyResponseCategoryConfigChange
        case hitlInboxAction
        case brandCreation
        case brandUpdate
        case brandDeletion
        case brandSettingsChange
        case actionCreated
        case actionRiskAcceptedChange
        case dataConnectorSecurityWarningAcknowledged
        case actionPublished
        case actionStatusChange
        case actionUpdate
        case allowedAttachmentFiletypesSettingChange
        case aiAgentFinPlaygroundChange
        case aiAgentPreviewTokenGenerated
        case selectionSetCreation
        case selectionSetArchive
        case seriesCreation
        case seriesDeletion
        case seriesSettingsUpdate
        case seriesStatusChange
        case seriesUpdate
        case messengerLaunchToConversationChange
        case messengerLauncherDisplayConditionChange
        case aliasModeChange
        case aliasNameChange
        case hippaComplianceSettingsChange
        case aiInboxTranslationSettingChange
        case slackIntegrationAutoPromoted
        case slackOauthFreshInstall
        case slackOauthReinstall
        case slackOauthReauthentication
        case slackIntegrationUninstalled
        case telegramIdentityReset
        case telegramIntegrationInstalled
        case telegramIntegrationUninstalled
        case slackUserAssociationSettingChange
        case msTeamsUserAssociationSettingChange
        case slackIntegrationTypeChange
        case slackMultiConversationalChanged
        case whatsappDirectSendChanged
        case slackUserTokenCreation
        case standaloneChannelChange
        case standaloneConnectionConfigChange
        case standaloneScheduleSyncDeletion
        case skillCategoryDeleted
        case skillBasedRoutingToggled
        case consentBannerSettingsChange
        case contentRedactionRuleCreation
        case contentRedactionRuleDeletion
        case contentRedactionRuleUpdate
        case contentSuggestionsChange
        case suggestionsLimitersReset
        case customAuthenticationTokenCreation
        case customAuthenticationTokenUpdate
        case customAuthenticationTokenDeletion
        case deviceTokenDeletion
        case predictiveAnswersSettingsChange
        case customEmojiDeletion
        case customerFacingNameChange
        case attachUploadsInlineSettingChange
        case userCameraAttachmentsSettingChange
        case userMediaAttachmentsSettingChange
        case userFileAttachmentsSettingChange
        case fileUploadAudiencePredicatesSettingChange
        case userGifsSettingChange
        case userEmojisSettingChange
        case userVoiceNotesSettingChange
        case userConversationAttachmentsSettingChange
        case teammateGifsSettingChange
        case scimGroupCreation
        case scimGroupUpdate
        case scimGroupsBulkUpdate
        case scimGroupDeletion
        case scimGroupMembershipChange
        case scimAdminRoleChange
        case scimAdminBulkRoleAssignment
        case scimAdminProfileUpdate
        case scimAdminPasswordUpdate
        case scimSystemEnabled
        case scimSystemDisabled
        case scimSettingsChange
        case macroContentExportRun
        case personalMacroAdminRead
        case personalMacroAdminConvert
        case personalMacroAdminDestroy
        case macroCreation
        case macroDeletion
        case macroUpdate
        case macroUsageExport
        case mcpServerCreated
        case mcpServerUpdated
        case mcpServerDeleted
        case mcpServerEnabled
        case mcpServerDisabled
        case mcpServerOauthConnected
        case mcpServerOauthDisconnected
        case mcpServerReconnected
        case mcpActionAdded
        case mcpActionsBatchAdded
        case mcpActionUpdated
        case mcpActionRemoved
        case finAgentApiSettingsChange
        case finProceduresHitlSettingsChange
        case finProceduresHitlAccessTokenRotated
        case finProcedureTeammateInputSubmitted
        case finSkillTeammateInputSubmitted
        case finAgentApiSecretRevealed
        case finAgentApiSecretCopied
        case a2aAgentRegistered
        case a2aAgentOauthConnected
        case automaticAwayModeSettingChange
        case adminOccupancySettingChange
        case unassignUnsnoozedAtCapacitySettingChange
        case unassignUnsnoozedWhenAwaySettingChange
        case unassignTriggersSettingChange
        case maliciousDomainsSettingChange
        case trustedDomainsSettingChange
        case messengerAllowedDomainsChange
        case qaMonitorCreation
        case qaMonitorUpdate
        case qaMonitorArchive
        case qaMonitorRestore
        case qaScorecardCreation
        case qaScorecardUpdate
        case qaScorecardArchive
        case qaReviewPlanCreation
        case qaReviewPlanArchive
        case leadToUserMerge
        case userToUserMerge
        case salesMessengerConfigurationChange
        case shopifyRefundOrder
        case shopifyReplacementOrder
        case shopifyGiftCardCompensation
        case shopifyAddReplacementItem
        case shopifyDisableDiscountCode
        case shopifyDisableGiftCard
        case shopifyCreateDiscountCode
        case shopifyUpdateShippingAddress
        case channelIdentityRuleChange
        case topicCurationSetLive
        case hideCsatFromAgentsSettingChange
        case phonePurchaseDiagnostic
        case phoneNumberPurchase
        case sipDomainProvisioned
        case sipDomainDeleted
        case sipIntegrationStageConfirmed
        case sipHeaderMappingsUpdated
        case phoneQueueCallPinned
        case phoneQueueCallUnpinned
        case phoneQueueCallPinCleared
        case outboundPhoneCampaignCreation
        case outboundPhoneCampaignChange
        case outboundPhoneCampaignDeletion
        case outboundPhoneCampaignStateChange
        case outboundPhoneCampaignCsvUpload
        case outboundPhoneCampaignImport
        case outboundPhoneCampaignSessionStart
        case channelWrapUpSettingsChange
        case ticketStateCustomerNotificationsChange
        case scheduleTemplateUpdate
        case scheduleTemplateCreation
        case scheduleTemplateDeletion
        case workstreamDeletion
        case scheduleTemplateApply
        case wfmCalendarEventsBulkCreate
        case scheduleEventChange
        case scheduleEventsChanged
        case wfmGoogleCalendarConnected
        case wfmGoogleCalendarDisconnected
        case wfmGoogleCalendarSyncSettingChange
        case githubSyncDisconnected
        case githubSyncCleanupDeletedFolder
        case githubSyncInstalled
        case githubSyncConnectorCloned
        case githubSyncPulled
        case fallbackAdminAliasChange
        case spamEmailDeletion
        case snowflakeShareActivated
        case snowflakeShareTornDown
        case calendarMappingRuleCreation
        case calendarMappingRuleDeletion
        case calendarMappingRuleUpdate
        case activityTypeCreation
        case activityTypeDeletion
        case activityTypeUpdate
        case maskedAdminAvatarChange
        case other(String)
    }
}
