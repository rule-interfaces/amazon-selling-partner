public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorList: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.SupplySources.Error]

        public init(errors: [Amazon.SellingPartner.SupplySources.Error]) {
            self.errors = errors
        }
    }
}
