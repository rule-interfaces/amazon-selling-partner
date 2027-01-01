public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetServiceJobByServiceJobIdResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.Services.ServiceJob?
        public var errors: [Amazon.`Selling Partner`.Services.Error]?

        public init(payload: Amazon.`Selling Partner`.Services.ServiceJob? = nil, errors: [Amazon.`Selling Partner`.Services.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
