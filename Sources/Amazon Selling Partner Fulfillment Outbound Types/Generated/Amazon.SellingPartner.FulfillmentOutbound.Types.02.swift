import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderOrigin: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String

        public init(countryCode: String) {
            self.countryCode = countryCode
        }
    }
}
