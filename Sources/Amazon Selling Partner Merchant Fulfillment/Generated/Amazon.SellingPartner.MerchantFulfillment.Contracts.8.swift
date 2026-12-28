public import Amazon_Selling_Partner_Merchant_Fulfillment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.MerchantFulfillment.Path {
    public struct AdditionalSellerInputs: Sendable {
        package let contract: AmazonSellingPartnerMerchantFulfillmentContracts.API
    }
}

extension Amazon.SellingPartner.MerchantFulfillment.Path {
    public var additionalSellerInputs: Amazon.SellingPartner.MerchantFulfillment.Path.AdditionalSellerInputs { .init(contract: contract) }
}

extension Amazon.SellingPartner.MerchantFulfillment.Path.AdditionalSellerInputs {
    public func get(
        shippingServiceId: String,
        shipFromAddress: Amazon.SellingPartner.MerchantFulfillment.Address,
        orderId: String
    ) async throws(Amazon.SellingPartner.MerchantFulfillment.Failure) -> Amazon.SellingPartner.MerchantFulfillment.GetAdditionalSellerInputsResponse {
        try await self.contract.additionalSellerInputs.get(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Request.Get(shippingServiceId: shippingServiceId, shipFromAddress: shipFromAddress, orderId: orderId)
        ).body
    }

    public func getReply(
        shippingServiceId: String,
        shipFromAddress: Amazon.SellingPartner.MerchantFulfillment.Address,
        orderId: String
    ) async throws(Amazon.SellingPartner.MerchantFulfillment.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Reply.GetHeaders, Amazon.SellingPartner.MerchantFulfillment.GetAdditionalSellerInputsResponse>
    {
        try await self.contract.additionalSellerInputs.get(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Request.Get(shippingServiceId: shippingServiceId, shipFromAddress: shipFromAddress, orderId: orderId)
        )
    }
}
