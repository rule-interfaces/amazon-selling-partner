import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Constraint: Hashable, Sendable, JSON.Coded {
        @Named("ValidationString")
        public var validationString: String
        @Named("ValidationRegEx")
        public var validationRegEx: String?

        public init(validationString: String, validationRegEx: String? = nil) {
            self.validationString = validationString
            self.validationRegEx = validationRegEx
        }
    }
}
