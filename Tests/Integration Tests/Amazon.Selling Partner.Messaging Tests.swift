import Amazon_Selling_Partner_Messaging
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Messaging Tests` {}

extension `Amazon.Selling Partner.Messaging Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("messaging-api-model/messaging_2026-04-20")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/messaging/2026-04-20/automationConfigurations"]["get"]["responses"]["200"],
                at: "GET /messaging/2026-04-20/automationConfigurations 200"
            ),
            as: Amazon.`Selling Partner`.Messaging.ListAutomationConfigsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/messaging/2026-04-20/automationConfigurations"]["post"]["responses"]["200"],
                at: "POST /messaging/2026-04-20/automationConfigurations 200"
            ),
            as: Amazon.`Selling Partner`.Messaging.AutomationConfiguration.self
        )
        count += Example.holds(
            Example.requests(
                paths["/messaging/2026-04-20/automationConfigurations"]["post"]["responses"]["200"],
                at: "POST /messaging/2026-04-20/automationConfigurations 200"
            ),
            as: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/messaging/2026-04-20/automationConfigurations/{automationId}"]["get"]["responses"]["200"],
                at: "GET /messaging/2026-04-20/automationConfigurations/{automationId} 200"
            ),
            as: Amazon.`Selling Partner`.Messaging.AutomationConfiguration.self
        )
        count += Example.holds(
            Example.replies(
                paths["/messaging/2026-04-20/automationConfigurations/{automationId}"]["put"]["responses"]["200"],
                at: "PUT /messaging/2026-04-20/automationConfigurations/{automationId} 200"
            ),
            as: Amazon.`Selling Partner`.Messaging.AutomationConfiguration.self
        )
        count += Example.holds(
            Example.requests(
                paths["/messaging/2026-04-20/automationConfigurations/{automationId}"]["put"]["responses"]["200"],
                at: "PUT /messaging/2026-04-20/automationConfigurations/{automationId} 200"
            ),
            as: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Request.Update.self
        )
        #expect(count == 10)
    }
}
