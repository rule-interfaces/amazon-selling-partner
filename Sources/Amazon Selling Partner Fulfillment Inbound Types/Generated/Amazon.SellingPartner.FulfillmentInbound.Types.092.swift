import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrepInstruction: Hashable, Sendable, JSON.Coded {
        public var fee: Amazon.SellingPartner.FulfillmentInbound.Currency?
        @Named("prepOwner")
        public var prepOwner: String?
        @Named("prepType")
        public var prepType: String?

        public init(fee: Amazon.SellingPartner.FulfillmentInbound.Currency? = nil, prepOwner: String? = nil, prepType: String? = nil) {
            self.fee = fee
            self.prepOwner = prepOwner
            self.prepType = prepType
        }
    }
}
