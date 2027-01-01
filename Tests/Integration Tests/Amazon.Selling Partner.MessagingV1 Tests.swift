import Amazon_Selling_Partner_Messaging_V1
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.MessagingV1 Tests` {}

extension `Amazon.Selling Partner.MessagingV1 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("messaging-api-model/messaging")["paths"]
        var count = 0
        count += Example.holds(
            Example.requests(
                paths["/messaging/v1/orders/{amazonOrderId}/messages/confirmCustomizationDetails"]["post"]["responses"]["201"],
                at: "POST /messaging/v1/orders/{amazonOrderId}/messages/confirmCustomizationDetails 201"
            ),
            as: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmCustomizationDetails.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.requests(
                paths["/messaging/v1/orders/{amazonOrderId}/messages/confirmDeliveryDetails"]["post"]["responses"]["201"],
                at: "POST /messaging/v1/orders/{amazonOrderId}/messages/confirmDeliveryDetails 201"
            ),
            as: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmDeliveryDetails.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.requests(
                paths["/messaging/v1/orders/{amazonOrderId}/messages/legalDisclosure"]["post"]["responses"]["201"],
                at: "POST /messaging/v1/orders/{amazonOrderId}/messages/legalDisclosure 201"
            ),
            as: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.LegalDisclosure.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.requests(
                paths["/messaging/v1/orders/{amazonOrderId}/messages/confirmOrderDetails"]["post"]["responses"]["201"],
                at: "POST /messaging/v1/orders/{amazonOrderId}/messages/confirmOrderDetails 201"
            ),
            as: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmOrderDetails.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.requests(
                paths["/messaging/v1/orders/{amazonOrderId}/messages/confirmServiceDetails"]["post"]["responses"]["201"],
                at: "POST /messaging/v1/orders/{amazonOrderId}/messages/confirmServiceDetails 201"
            ),
            as: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmServiceDetails.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.requests(
                paths["/messaging/v1/orders/{amazonOrderId}/messages/warranty"]["post"]["responses"]["201"],
                at: "POST /messaging/v1/orders/{amazonOrderId}/messages/warranty 201"
            ),
            as: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.requests(
                paths["/messaging/v1/orders/{amazonOrderId}/messages/digitalAccessKey"]["post"]["responses"]["201"],
                at: "POST /messaging/v1/orders/{amazonOrderId}/messages/digitalAccessKey 201"
            ),
            as: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.requests(
                paths["/messaging/v1/orders/{amazonOrderId}/messages/unexpectedProblem"]["post"]["responses"]["201"],
                at: "POST /messaging/v1/orders/{amazonOrderId}/messages/unexpectedProblem 201"
            ),
            as: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.UnexpectedProblem.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.replies(
                paths["/messaging/v1/orders/{amazonOrderId}/attributes"]["get"]["responses"]["200"],
                at: "GET /messaging/v1/orders/{amazonOrderId}/attributes 200"
            ),
            as: Amazon.`Selling Partner`.MessagingV1.GetAttributesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/messaging/v1/orders/{amazonOrderId}"]["get"]["responses"]["200"],
                at: "GET /messaging/v1/orders/{amazonOrderId} 200"
            ),
            as: Amazon.`Selling Partner`.MessagingV1.GetMessagingActionsForOrderResponse.self
        )
        #expect(count == 12)
    }
}
