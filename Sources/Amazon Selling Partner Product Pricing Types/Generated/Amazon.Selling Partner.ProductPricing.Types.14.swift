import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLocation: Hashable, Sendable, JSON.Coded {
        @Named("postalCode")
        public var postalCode: Amazon.`Selling Partner`.ProductPricing.PostalCode?

        public init(postalCode: Amazon.`Selling Partner`.ProductPricing.PostalCode? = nil) {
            self.postalCode = postalCode
        }
    }
}
