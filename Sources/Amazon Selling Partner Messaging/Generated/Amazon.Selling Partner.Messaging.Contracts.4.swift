public import Amazon_Selling_Partner_Messaging_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Messaging.Path {
    public struct AutomationConfigurations: Sendable {
        package let contract: AmazonSellingPartnerMessagingContracts.API
    }
}

extension Amazon.`Selling Partner`.Messaging.Path {
    public var automationConfigurations: Amazon.`Selling Partner`.Messaging.Path.AutomationConfigurations { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Messaging.Path.AutomationConfigurations {
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>,
        automationType: String? = nil,
        automationSubType: String? = nil,
        includeMarketplaceAutomations: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery.IncludeMarketplaceAutomations? = nil,
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Messaging.Failure) -> Amazon.`Selling Partner`.Messaging.ListAutomationConfigsResponse {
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
        marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>,
        automationDisplayName: String,
        automationType: String,
        marketplaceAutomations: [Amazon.`Selling Partner`.Messaging.MarketplaceAutomation],
        automationSubType: String? = nil
    ) async throws(Amazon.`Selling Partner`.Messaging.Failure) -> Amazon.`Selling Partner`.Messaging.AutomationConfiguration {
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
        marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>,
        automationType: String? = nil,
        automationSubType: String? = nil,
        includeMarketplaceAutomations: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.ListQuery.IncludeMarketplaceAutomations? = nil,
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Messaging.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.ListHeaders, Amazon.`Selling Partner`.Messaging.ListAutomationConfigsResponse>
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
        marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>,
        automationDisplayName: String,
        automationType: String,
        marketplaceAutomations: [Amazon.`Selling Partner`.Messaging.MarketplaceAutomation],
        automationSubType: String? = nil
    ) async throws(Amazon.`Selling Partner`.Messaging.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.CreateHeaders, Amazon.`Selling Partner`.Messaging.AutomationConfiguration>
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
