public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompleteServiceJobByServiceJobIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.Services.Error]?

        public init(errors: [Amazon.SellingPartner.Services.Error]? = nil) {
            self.errors = errors
        }
    }
}
