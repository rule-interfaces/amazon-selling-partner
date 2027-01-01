public import Amazon_Selling_Partner_Messaging_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Messaging.Path {
    public struct AutomationConfiguration: Sendable {
        package let contract: AmazonSellingPartnerMessagingContracts.API
        package let automationId: String
    }
}

extension Amazon.`Selling Partner`.Messaging.Path {
    public func automationConfiguration(_ automationId: String) -> Amazon.`Selling Partner`.Messaging.Path.AutomationConfiguration { .init(contract: contract, automationId: automationId) }
}

extension Amazon.`Selling Partner`.Messaging.Path.AutomationConfiguration {
    public func get(
        marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>
    ) async throws(Amazon.`Selling Partner`.Messaging.Failure) -> Amazon.`Selling Partner`.Messaging.AutomationConfiguration {
        try await self.contract.automationConfigurations.get(
            automationId: self.automationId,
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.GetQuery(marketplaceIds: marketplaceIds)
        ).body
    }

    public func update(
        marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>,
        automationDisplayName: String,
        automationStatus: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update.AutomationStatus,
        marketplaceAutomations: [Amazon.`Selling Partner`.Messaging.MarketplaceAutomation]
    ) async throws(Amazon.`Selling Partner`.Messaging.Failure) -> Amazon.`Selling Partner`.Messaging.AutomationConfiguration {
        try await self.contract.automationConfigurations.update(
            automationId: self.automationId,
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.UpdateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update(
                automationDisplayName: automationDisplayName,
                automationStatus: automationStatus,
                marketplaceAutomations: marketplaceAutomations
            )
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>
    ) async throws(Amazon.`Selling Partner`.Messaging.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.GetHeaders, Amazon.`Selling Partner`.Messaging.AutomationConfiguration>
    {
        try await self.contract.automationConfigurations.get(
            automationId: self.automationId,
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.GetQuery(marketplaceIds: marketplaceIds)
        )
    }

    public func updateReply(
        marketplaceIds: Amazon.`Selling Partner`.Messaging.Joined<String>,
        automationDisplayName: String,
        automationStatus: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update.AutomationStatus,
        marketplaceAutomations: [Amazon.`Selling Partner`.Messaging.MarketplaceAutomation]
    ) async throws(Amazon.`Selling Partner`.Messaging.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.UpdateHeaders, Amazon.`Selling Partner`.Messaging.AutomationConfiguration>
    {
        try await self.contract.automationConfigurations.update(
            automationId: self.automationId,
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.UpdateQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update(
                automationDisplayName: automationDisplayName,
                automationStatus: automationStatus,
                marketplaceAutomations: marketplaceAutomations
            )
        )
    }
}
