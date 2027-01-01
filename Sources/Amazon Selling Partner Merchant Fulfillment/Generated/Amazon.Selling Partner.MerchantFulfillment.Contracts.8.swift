public import Amazon_Selling_Partner_Merchant_Fulfillment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.MerchantFulfillment.Path {
    public struct AdditionalSellerInputs: Sendable {
        package let contract: AmazonSellingPartnerMerchantFulfillmentContracts.API
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Path {
    public var additionalSellerInputs: Amazon.`Selling Partner`.MerchantFulfillment.Path.AdditionalSellerInputs { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Path.AdditionalSellerInputs {
    public func get(
        shippingServiceId: String,
        shipFromAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address,
        orderId: String
    ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure) -> Amazon.`Selling Partner`.MerchantFulfillment.GetAdditionalSellerInputsResponse {
        try await self.contract.additionalSellerInputs.get(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Request.Get(shippingServiceId: shippingServiceId, shipFromAddress: shipFromAddress, orderId: orderId)
        ).body
    }

    public func getReply(
        shippingServiceId: String,
        shipFromAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address,
        orderId: String
    ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Reply.GetHeaders,
            Amazon.`Selling Partner`.MerchantFulfillment.GetAdditionalSellerInputsResponse
        >
    {
        try await self.contract.additionalSellerInputs.get(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Request.Get(shippingServiceId: shippingServiceId, shipFromAddress: shipFromAddress, orderId: orderId)
        )
    }
}
