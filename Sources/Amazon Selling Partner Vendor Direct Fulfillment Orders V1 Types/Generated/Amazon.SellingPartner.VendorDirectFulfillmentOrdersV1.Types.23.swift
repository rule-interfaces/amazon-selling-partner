import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftDetails: Hashable, Sendable, JSON.Coded {
        @Named("giftMessage")
        public var giftMessage: String?
        @Named("giftWrapId")
        public var giftWrapId: String?

        public init(giftMessage: String? = nil, giftWrapId: String? = nil) {
            self.giftMessage = giftMessage
            self.giftWrapId = giftWrapId
        }
    }
}
