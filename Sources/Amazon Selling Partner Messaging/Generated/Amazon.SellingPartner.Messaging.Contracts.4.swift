public import Amazon_Selling_Partner_Messaging_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Messaging.Path {
    public struct AutomationConfigurations: Sendable {
        package let contract: AmazonSellingPartnerMessagingContracts.API
    }
}

extension Amazon.SellingPartner.Messaging.Path {
    public var automationConfigurations: Amazon.SellingPartner.Messaging.Path.AutomationConfigurations { .init(contract: contract) }
}

extension Amazon.SellingPartner.Messaging.Path.AutomationConfigurations {
    public func list(
        marketplaceIds: Amazon.SellingPartner.Messaging.Joined<String>,
        automationType: String? = nil,
        automationSubType: String? = nil,
        includeMarketplaceAutomations: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery.IncludeMarketplaceAutomations? = nil,
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.Messaging.Failure) -> Amazon.SellingPartner.Messaging.ListAutomationConfigsResponse {
        try await self.contract.automationConfigurations.list(
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                automationType: automationType,
                automationSubType: automationSubType,
                includeMarketplaceAutomations: includeMarketplaceAutomations,
                pageSize: pageSize,
                paginationToken: paginationToken
            )
        ).body
    }

    public func create(
        marketplaceIds: Amazon.SellingPartner.Messaging.Joined<String>,
        automationDisplayName: String,
        automationType: String,
        marketplaceAutomations: [Amazon.SellingPartner.Messaging.MarketplaceAutomation],
        automationSubType: String? = nil
    ) async throws(Amazon.SellingPartner.Messaging.Failure) -> Amazon.SellingPartner.Messaging.AutomationConfiguration {
        try await self.contract.automationConfigurations.create(
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.CreateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Create(
                automationDisplayName: automationDisplayName,
                automationType: automationType,
                marketplaceAutomations: marketplaceAutomations,
                automationSubType: automationSubType
            )
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.SellingPartner.Messaging.Joined<String>,
        automationType: String? = nil,
        automationSubType: String? = nil,
        includeMarketplaceAutomations: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery.IncludeMarketplaceAutomations? = nil,
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.Messaging.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.ListHeaders, Amazon.SellingPartner.Messaging.ListAutomationConfigsResponse>
    {
        try await self.contract.automationConfigurations.list(
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                automationType: automationType,
                automationSubType: automationSubType,
                includeMarketplaceAutomations: includeMarketplaceAutomations,
                pageSize: pageSize,
                paginationToken: paginationToken
            )
        )
    }

    public func createReply(
        marketplaceIds: Amazon.SellingPartner.Messaging.Joined<String>,
        automationDisplayName: String,
        automationType: String,
        marketplaceAutomations: [Amazon.SellingPartner.Messaging.MarketplaceAutomation],
        automationSubType: String? = nil
    ) async throws(Amazon.SellingPartner.Messaging.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.CreateHeaders, Amazon.SellingPartner.Messaging.AutomationConfiguration>
    {
        try await self.contract.automationConfigurations.create(
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.CreateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Create(
                automationDisplayName: automationDisplayName,
                automationType: automationType,
                marketplaceAutomations: marketplaceAutomations,
                automationSubType: automationSubType
            )
        )
    }
}
