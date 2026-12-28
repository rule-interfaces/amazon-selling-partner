public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAdditionalSellerInputsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.MerchantFulfillment.GetAdditionalSellerInputsResult?
        public var errors: [Amazon.SellingPartner.MerchantFulfillment.Error]?

        public init(payload: Amazon.SellingPartner.MerchantFulfillment.GetAdditionalSellerInputsResult? = nil, errors: [Amazon.SellingPartner.MerchantFulfillment.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
