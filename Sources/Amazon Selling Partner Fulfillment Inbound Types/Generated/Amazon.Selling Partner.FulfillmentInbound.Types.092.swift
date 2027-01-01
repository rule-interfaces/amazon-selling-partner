import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrepInstruction: Hashable, Sendable, JSON.Coded {
        public var fee: Amazon.`Selling Partner`.FulfillmentInbound.Currency?
        @Named("prepOwner")
        public var prepOwner: String?
        @Named("prepType")
        public var prepType: String?

        public init(fee: Amazon.`Selling Partner`.FulfillmentInbound.Currency? = nil, prepOwner: String? = nil, prepType: String? = nil) {
            self.fee = fee
            self.prepOwner = prepOwner
            self.prepType = prepType
        }
    }
}
