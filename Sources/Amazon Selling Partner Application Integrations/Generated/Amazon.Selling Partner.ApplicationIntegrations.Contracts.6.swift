public import Amazon_Selling_Partner_Application_Integrations_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ApplicationIntegrations.Path.Notifications {
    public struct Deletion: Sendable {
        package let contract: AmazonSellingPartnerApplicationIntegrationsContracts.API
    }
}

extension Amazon.`Selling Partner`.ApplicationIntegrations.Path.Notifications {
    public var deletion: Amazon.`Selling Partner`.ApplicationIntegrations.Path.Notifications.Deletion { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ApplicationIntegrations.Path.Notifications.Deletion {
    public func callAsFunction(
        templateId: String,
        deletionReason: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction.DeletionReason
    ) async throws(Amazon.`Selling Partner`.ApplicationIntegrations.Failure) {
        _ = try await self.contract.notifications.deletion(
            AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction(templateId: templateId, deletionReason: deletionReason)
        )
    }

    public func reply(
        templateId: String,
        deletionReason: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction.DeletionReason
    ) async throws(Amazon.`Selling Partner`.ApplicationIntegrations.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Reply.CallAsFunctionHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.notifications.deletion(
            AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction(templateId: templateId, deletionReason: deletionReason)
        )
    }
}
