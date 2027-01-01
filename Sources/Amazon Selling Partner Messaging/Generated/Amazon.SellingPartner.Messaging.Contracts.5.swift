public import Amazon_Selling_Partner_Messaging_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Messaging.Path {
    public struct AutomationConfiguration: Sendable {
        package let contract: AmazonSellingPartnerMessagingContracts.API
        package let automationId: String
    }
}

extension Amazon.SellingPartner.Messaging.Path {
    public func automationConfiguration(_ automationId: String) -> Amazon.SellingPartner.Messaging.Path.AutomationConfiguration { .init(contract: contract, automationId: automationId) }
}

extension Amazon.SellingPartner.Messaging.Path.AutomationConfiguration {
    public func get(marketplaceIds: Amazon.SellingPartner.Messaging.Joined<String>) async throws(Amazon.SellingPartner.Messaging.Failure) -> Amazon.SellingPartner.Messaging.AutomationConfiguration {
        try await self.contract.automationConfigurations.get(
            automationId: self.automationId,
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.GetQuery(marketplaceIds: marketplaceIds)
        ).body
    }

    public func update(
        marketplaceIds: Amazon.SellingPartner.Messaging.Joined<String>,
        automationDisplayName: String,
        automationStatus: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update.AutomationStatus,
        marketplaceAutomations: [Amazon.SellingPartner.Messaging.MarketplaceAutomation]
    ) async throws(Amazon.SellingPartner.Messaging.Failure) -> Amazon.SellingPartner.Messaging.AutomationConfiguration {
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
        marketplaceIds: Amazon.SellingPartner.Messaging.Joined<String>
    ) async throws(Amazon.SellingPartner.Messaging.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.GetHeaders, Amazon.SellingPartner.Messaging.AutomationConfiguration>
    {
        try await self.contract.automationConfigurations.get(
            automationId: self.automationId,
            AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.GetQuery(marketplaceIds: marketplaceIds)
        )
    }

    public func updateReply(
        marketplaceIds: Amazon.SellingPartner.Messaging.Joined<String>,
        automationDisplayName: String,
        automationStatus: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update.AutomationStatus,
        marketplaceAutomations: [Amazon.SellingPartner.Messaging.MarketplaceAutomation]
    ) async throws(Amazon.SellingPartner.Messaging.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Reply.UpdateHeaders, Amazon.SellingPartner.Messaging.AutomationConfiguration>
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
