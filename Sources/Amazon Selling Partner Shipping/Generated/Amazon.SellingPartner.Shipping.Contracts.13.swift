public import Amazon_Selling_Partner_Shipping_Types

extension Amazon.SellingPartner.Shipping.Path {
    public struct Tracking: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
    }
}

extension Amazon.SellingPartner.Shipping.Path {
    public var tracking: Amazon.SellingPartner.Shipping.Path.Tracking { .init(contract: contract) }
}
