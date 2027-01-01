public import Amazon_Selling_Partner_Application_Integrations_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Amazon.`Selling Partner`.ApplicationIntegrations.Path {
    public struct Notifications: Sendable {
        package let contract: AmazonSellingPartnerApplicationIntegrationsContracts.API
    }
}

extension Amazon.`Selling Partner`.ApplicationIntegrations.Path {
    public var notifications: Amazon.`Selling Partner`.ApplicationIntegrations.Path.Notifications { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ApplicationIntegrations.Path.Notifications {
    public func create(
        templateId: String,
        notificationParameters: JSON,
        marketplaceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.ApplicationIntegrations.Failure) -> Amazon.`Selling Partner`.ApplicationIntegrations.CreateNotificationResponse {
        try await self.contract.notifications.create(
            AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.Create(templateId: templateId, notificationParameters: notificationParameters, marketplaceId: marketplaceId)
        ).body
    }

    public func createReply(
        templateId: String,
        notificationParameters: JSON,
        marketplaceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.ApplicationIntegrations.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.CreateHeaders, Amazon.`Selling Partner`.ApplicationIntegrations.CreateNotificationResponse>
    {
        try await self.contract.notifications.create(
            AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.Create(templateId: templateId, notificationParameters: notificationParameters, marketplaceId: marketplaceId)
        )
    }
}
