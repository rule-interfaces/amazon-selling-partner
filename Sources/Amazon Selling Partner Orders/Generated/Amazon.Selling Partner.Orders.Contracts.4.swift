public import Amazon_Selling_Partner_Orders_Types

extension Amazon.`Selling Partner`.Orders {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerOrdersContracts.API

        public init(_ api: AmazonSellingPartnerOrdersContracts.API) { contract = api }
    }
}
