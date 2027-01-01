public import Amazon_Selling_Partner_Shipping_Types

extension Amazon.`Selling Partner`.Shipping {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API

        public init(_ api: AmazonSellingPartnerShippingContracts.API) { contract = api }
    }
}
