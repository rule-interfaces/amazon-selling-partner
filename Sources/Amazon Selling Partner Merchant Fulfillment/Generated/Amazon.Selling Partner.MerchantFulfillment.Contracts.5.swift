public import Amazon_Selling_Partner_Merchant_Fulfillment_Types

extension Amazon.`Selling Partner`.MerchantFulfillment {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerMerchantFulfillmentContracts.API

        public init(_ api: AmazonSellingPartnerMerchantFulfillmentContracts.API) { contract = api }
    }
}
