public import Amazon_Selling_Partner_Notifications_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Notifications.Path {
    public struct Subscriptions: Sendable {
        package let contract: AmazonSellingPartnerNotificationsContracts.API
    }
}

extension Amazon.SellingPartner.Notifications.Path {
    public var subscriptions: Amazon.SellingPartner.Notifications.Path.Subscriptions { .init(contract: contract) }
}

extension Amazon.SellingPartner.Notifications.Path.Subscriptions {
    public func list(
        notificationTypes: Amazon.SellingPartner.Notifications.Joined<String>,
        payloadVersion: String? = nil,
        pageSize: Int64? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Notifications.Failure) -> Amazon.SellingPartner.Notifications.GetSubscriptionsResponse {
        try await self.contract.subscriptions.list(
            AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.ListQuery(
                notificationTypes: notificationTypes,
                payloadVersion: payloadVersion,
                pageSize: pageSize,
                nextToken: nextToken
            )
        ).body
    }

    public func listReply(
        notificationTypes: Amazon.SellingPartner.Notifications.Joined<String>,
        payloadVersion: String? = nil,
        pageSize: Int64? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Reply.ListHeaders, Amazon.SellingPartner.Notifications.GetSubscriptionsResponse>
    {
        try await self.contract.subscriptions.list(
            AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Request.ListQuery(
                notificationTypes: notificationTypes,
                payloadVersion: payloadVersion,
                pageSize: pageSize,
                nextToken: nextToken
            )
        )
    }
}
