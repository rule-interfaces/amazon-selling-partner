import Amazon_Selling_Partner_Notifications
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Notifications Tests` {}

extension `Amazon.Selling Partner.Notifications Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("notifications-api-model/notifications")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/notifications/v1/subscriptions"]["get"]["responses"]["200"],
                at: "GET /notifications/v1/subscriptions 200"
            ),
            as: Amazon.`Selling Partner`.Notifications.GetSubscriptionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/notifications/v1/subscriptions/{notificationType}"]["get"]["responses"]["200"],
                at: "GET /notifications/v1/subscriptions/{notificationType} 200"
            ),
            as: Amazon.`Selling Partner`.Notifications.GetSubscriptionResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/notifications/v1/subscriptions/{notificationType}"]["post"]["responses"]["200"],
                at: "POST /notifications/v1/subscriptions/{notificationType} 200"
            ),
            as: Amazon.`Selling Partner`.Notifications.CreateSubscriptionResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/notifications/v1/subscriptions/{notificationType}/{subscriptionId}"]["get"]["responses"]["200"],
                at: "GET /notifications/v1/subscriptions/{notificationType}/{subscriptionId} 200"
            ),
            as: Amazon.`Selling Partner`.Notifications.GetSubscriptionByIdResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/notifications/v1/subscriptions/{notificationType}/{subscriptionId}"]["delete"]["responses"]["200"],
                at: "DELETE /notifications/v1/subscriptions/{notificationType}/{subscriptionId} 200"
            ),
            as: Amazon.`Selling Partner`.Notifications.DeleteSubscriptionByIdResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/notifications/v1/subscriptions/{notificationType}/testNotification"]["post"]["responses"]["200"],
                at: "POST /notifications/v1/subscriptions/{notificationType}/testNotification 200"
            ),
            as: Amazon.`Selling Partner`.Notifications.SendTestNotificationResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/notifications/v1/destinations"]["get"]["responses"]["200"],
                at: "GET /notifications/v1/destinations 200"
            ),
            as: Amazon.`Selling Partner`.Notifications.GetDestinationsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/notifications/v1/destinations"]["post"]["responses"]["200"],
                at: "POST /notifications/v1/destinations 200"
            ),
            as: Amazon.`Selling Partner`.Notifications.CreateDestinationResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/notifications/v1/destinations/{destinationId}"]["get"]["responses"]["200"],
                at: "GET /notifications/v1/destinations/{destinationId} 200"
            ),
            as: Amazon.`Selling Partner`.Notifications.GetDestinationResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/notifications/v1/destinations/{destinationId}"]["delete"]["responses"]["200"],
                at: "DELETE /notifications/v1/destinations/{destinationId} 200"
            ),
            as: Amazon.`Selling Partner`.Notifications.DeleteDestinationResponse.self
        )
        #expect(count == 16)
    }
}
