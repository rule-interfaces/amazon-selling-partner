public import Amazon_Selling_Partner_Fulfillment_Outbound_Types

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order {
    public struct Packages: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order {
    public var packages: Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order.Packages { .init(contract: contract, orderId: orderId) }
}
