public import Amazon_Selling_Partner_Notifications_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Notifications.Path {
    public struct NotificationType: Sendable {
        package let contract: AmazonSellingPartnerNotificationsContracts.API
        package let notificationType: String
    }
}

extension Amazon.`Selling Partner`.Notifications.Path {
    public func notificationType(_ notificationType: String) -> Amazon.`Selling Partner`.Notifications.Path.NotificationType { .init(contract: contract, notificationType: notificationType) }
}

extension Amazon.`Selling Partner`.Notifications.Path.NotificationType {
    public func get(payloadVersion: String? = nil) async throws(Amazon.`Selling Partner`.Notifications.Failure) -> Amazon.`Selling Partner`.Notifications.GetSubscriptionResponse {
        try await self.contract.subscriptions.get(
            notificationType: self.notificationType,
            AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.GetNotificationTypeQuery(payloadVersion: payloadVersion)
        ).body
    }

    public func create(
        payloadVersion: String,
        destinationId: String,
        processingDirective: Amazon.`Selling Partner`.Notifications.ProcessingDirective? = nil
    ) async throws(Amazon.`Selling Partner`.Notifications.Failure) -> Amazon.`Selling Partner`.Notifications.CreateSubscriptionResponse {
        try await self.contract.subscriptions.create(
            notificationType: self.notificationType,
            AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.Create(payloadVersion: payloadVersion, destinationId: destinationId, processingDirective: processingDirective)
        ).body
    }

    public func sendTestNotification(
        destinationId: String? = nil,
        testNotification: Amazon.`Selling Partner`.Notifications.TestNotification? = nil
    ) async throws(Amazon.`Selling Partner`.Notifications.Failure) -> Amazon.`Selling Partner`.Notifications.SendTestNotificationResponse {
        try await self.contract.subscriptions.sendTestNotification(
            notificationType: self.notificationType,
            AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.SendTestNotification(destinationId: destinationId, testNotification: testNotification)
        ).body
    }

    public func getReply(
        payloadVersion: String? = nil
    ) async throws(Amazon.`Selling Partner`.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeQueryHeaders, Amazon.`Selling Partner`.Notifications.GetSubscriptionResponse>
    {
        try await self.contract.subscriptions.get(
            notificationType: self.notificationType,
            AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.GetNotificationTypeQuery(payloadVersion: payloadVersion)
        )
    }

    public func createReply(
        payloadVersion: String,
        destinationId: String,
        processingDirective: Amazon.`Selling Partner`.Notifications.ProcessingDirective? = nil
    ) async throws(Amazon.`Selling Partner`.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.CreateHeaders, Amazon.`Selling Partner`.Notifications.CreateSubscriptionResponse>
    {
        try await self.contract.subscriptions.create(
            notificationType: self.notificationType,
            AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.Create(payloadVersion: payloadVersion, destinationId: destinationId, processingDirective: processingDirective)
        )
    }

    public func sendTestNotificationReply(
        destinationId: String? = nil,
        testNotification: Amazon.`Selling Partner`.Notifications.TestNotification? = nil
    ) async throws(Amazon.`Selling Partner`.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.SendTestNotificationHeaders, Amazon.`Selling Partner`.Notifications.SendTestNotificationResponse>
    {
        try await self.contract.subscriptions.sendTestNotification(
            notificationType: self.notificationType,
            AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.SendTestNotification(destinationId: destinationId, testNotification: testNotification)
        )
    }
}
