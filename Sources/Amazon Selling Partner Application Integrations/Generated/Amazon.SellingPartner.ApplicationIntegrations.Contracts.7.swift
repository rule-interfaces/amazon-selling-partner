public import Amazon_Selling_Partner_Application_Integrations_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ApplicationIntegrations.Path {
    public struct Notification: Sendable {
        package let contract: AmazonSellingPartnerApplicationIntegrationsContracts.API
        package let notificationId: String
    }
}

extension Amazon.SellingPartner.ApplicationIntegrations.Path {
    public func notification(_ notificationId: String) -> Amazon.SellingPartner.ApplicationIntegrations.Path.Notification { .init(contract: contract, notificationId: notificationId) }
}

extension Amazon.SellingPartner.ApplicationIntegrations.Path.Notification {
    public func recordFeedback() async throws(Amazon.SellingPartner.ApplicationIntegrations.Failure) {
        _ = try await self.contract.notifications.recordFeedback(notificationId: self.notificationId, AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.RecordFeedback())
    }

    public func recordFeedbackReply() async throws(Amazon.SellingPartner.ApplicationIntegrations.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Reply.RecordFeedbackHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.notifications.recordFeedback(notificationId: self.notificationId, AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.RecordFeedback())
    }
}
