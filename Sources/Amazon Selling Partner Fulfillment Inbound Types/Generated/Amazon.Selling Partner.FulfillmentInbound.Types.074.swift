import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreightInformation: Hashable, Sendable, JSON.Coded {
        @Named("declaredValue")
        public var declaredValue: Amazon.`Selling Partner`.FulfillmentInbound.Currency?
        @Named("freightClass")
        public var freightClass: String?

        public init(declaredValue: Amazon.`Selling Partner`.FulfillmentInbound.Currency? = nil, freightClass: String? = nil) {
            self.declaredValue = declaredValue
            self.freightClass = freightClass
        }
    }
}
