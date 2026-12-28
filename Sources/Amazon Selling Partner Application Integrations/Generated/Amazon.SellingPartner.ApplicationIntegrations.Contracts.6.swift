public import Amazon_Selling_Partner_Application_Integrations_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Amazon.SellingPartner.ApplicationIntegrations.Path.Notifications {
    public struct Deletion: Sendable {
        package let contract: AmazonSellingPartnerApplicationIntegrationsContracts.API
    }
}

extension Amazon.SellingPartner.ApplicationIntegrations.Path.Notifications {
    public var deletion: Amazon.SellingPartner.ApplicationIntegrations.Path.Notifications.Deletion { .init(contract: contract) }
}

extension Amazon.SellingPartner.ApplicationIntegrations.Path.Notifications.Deletion {
    public func callAsFunction(
        templateId: String,
        deletionReason: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction.DeletionReason
    ) async throws(Amazon.SellingPartner.ApplicationIntegrations.Failure) -> JSON {
        try await self.contract.notifications.deletion(
            AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction(templateId: templateId, deletionReason: deletionReason)
        ).body
    }

    public func reply(
        templateId: String,
        deletionReason: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction.DeletionReason
    ) async throws(Amazon.SellingPartner.ApplicationIntegrations.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Reply.CallAsFunctionHeaders, JSON>
    {
        try await self.contract.notifications.deletion(
            AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction(templateId: templateId, deletionReason: deletionReason)
        )
    }
}
