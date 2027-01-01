public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompleteServiceJobByServiceJobIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.Services.Error]?

        public init(errors: [Amazon.`Selling Partner`.Services.Error]? = nil) {
            self.errors = errors
        }
    }
}
