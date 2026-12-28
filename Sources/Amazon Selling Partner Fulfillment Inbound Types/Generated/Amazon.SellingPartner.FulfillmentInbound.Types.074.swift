import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreightInformation: Hashable, Sendable, JSON.Coded {
        @Named("declaredValue")
        public var declaredValue: Amazon.SellingPartner.FulfillmentInbound.Currency?
        @Named("freightClass")
        public var freightClass: String?

        public init(declaredValue: Amazon.SellingPartner.FulfillmentInbound.Currency? = nil, freightClass: String? = nil) {
            self.declaredValue = declaredValue
            self.freightClass = freightClass
        }
    }
}
