import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLocation: Hashable, Sendable, JSON.Coded {
        @Named("postalCode")
        public var postalCode: Amazon.SellingPartner.ProductPricing.PostalCode?

        public init(postalCode: Amazon.SellingPartner.ProductPricing.PostalCode? = nil) {
            self.postalCode = postalCode
        }
    }
}
