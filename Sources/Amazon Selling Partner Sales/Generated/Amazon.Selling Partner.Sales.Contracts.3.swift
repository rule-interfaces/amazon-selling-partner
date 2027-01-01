public import Amazon_Selling_Partner_Sales_Types

extension Amazon.`Selling Partner`.Sales {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerSalesContracts.API

        public init(_ api: AmazonSellingPartnerSalesContracts.API) { contract = api }
    }
}
