public import Amazon_Selling_Partner_Shipping_Types

extension Amazon.`Selling Partner`.Shipping.Path {
    public struct Tracking: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
    }
}

extension Amazon.`Selling Partner`.Shipping.Path {
    public var tracking: Amazon.`Selling Partner`.Shipping.Path.Tracking { .init(contract: contract) }
}
