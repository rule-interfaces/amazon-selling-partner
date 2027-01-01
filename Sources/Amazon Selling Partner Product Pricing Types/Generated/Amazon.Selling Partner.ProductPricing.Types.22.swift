import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostalCode: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String?
        public var value: String?

        public init(countryCode: String? = nil, value: String? = nil) {
            self.countryCode = countryCode
            self.value = value
        }
    }
}
