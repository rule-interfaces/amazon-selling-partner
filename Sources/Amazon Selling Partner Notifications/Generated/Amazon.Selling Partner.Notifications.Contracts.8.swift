public import Amazon_Selling_Partner_Notifications_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Notifications.Path {
    public struct Subscription: Sendable {
        package let contract: AmazonSellingPartnerNotificationsContracts.API
        package let notificationType: String
        package let subscriptionId: String
    }
}

extension Amazon.`Selling Partner`.Notifications.Path {
    public func subscription(_ notificationType: String, _ subscriptionId: String) -> Amazon.`Selling Partner`.Notifications.Path.Subscription {
        .init(contract: contract, notificationType: notificationType, subscriptionId: subscriptionId)
    }
}

extension Amazon.`Selling Partner`.Notifications.Path.Subscription {
    public func get() async throws(Amazon.`Selling Partner`.Notifications.Failure) -> Amazon.`Selling Partner`.Notifications.GetSubscriptionByIdResponse {
        try await self.contract.subscriptions.get(notificationType: self.notificationType, subscriptionId: self.subscriptionId).body
    }

    public func delete() async throws(Amazon.`Selling Partner`.Notifications.Failure) -> Amazon.`Selling Partner`.Notifications.DeleteSubscriptionByIdResponse {
        try await self.contract.subscriptions.delete(notificationType: self.notificationType, subscriptionId: self.subscriptionId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.Notifications.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.GetNotificationTypeSubscriptionIdHeaders,
            Amazon.`Selling Partner`.Notifications.GetSubscriptionByIdResponse
        >
    {
        try await self.contract.subscriptions.get(notificationType: self.notificationType, subscriptionId: self.subscriptionId)
    }

    public func deleteReply() async throws(Amazon.`Selling Partner`.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.DeleteHeaders, Amazon.`Selling Partner`.Notifications.DeleteSubscriptionByIdResponse>
    {
        try await self.contract.subscriptions.delete(notificationType: self.notificationType, subscriptionId: self.subscriptionId)
    }
}
