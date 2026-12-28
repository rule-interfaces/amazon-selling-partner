import Amazon_Selling_Partner_Application_Integrations
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.ApplicationIntegrations Tests` {}

extension `Amazon.SellingPartner.ApplicationIntegrations Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("application-integrations-api-model/appIntegrations-2024-04-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.requests(
                paths["/appIntegrations/2024-04-01/notifications/deletion"]["post"]["responses"]["204"],
                at: "POST /appIntegrations/2024-04-01/notifications/deletion 204"
            ),
            as: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.replies(
                paths["/appIntegrations/2024-04-01/notifications"]["post"]["responses"]["200"],
                at: "POST /appIntegrations/2024-04-01/notifications 200"
            ),
            as: Amazon.SellingPartner.ApplicationIntegrations.CreateNotificationResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/appIntegrations/2024-04-01/notifications"]["post"]["responses"]["200"],
                at: "POST /appIntegrations/2024-04-01/notifications 200"
            ),
            as: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.Create.self
        )
        count += Example.holds(
            Example.requests(
                paths["/appIntegrations/2024-04-01/notifications/{notificationId}/feedback"]["post"]["responses"]["204"],
                at: "POST /appIntegrations/2024-04-01/notifications/{notificationId}/feedback 204"
            ),
            as: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.RecordFeedback.self
        )
        #expect(count == 5)
    }
}
