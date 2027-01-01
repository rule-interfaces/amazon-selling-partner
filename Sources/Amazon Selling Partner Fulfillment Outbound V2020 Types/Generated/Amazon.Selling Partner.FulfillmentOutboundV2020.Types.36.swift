import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Origin: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String

        public init(countryCode: String) {
            self.countryCode = countryCode
        }
    }
}
