public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationProblem: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var severity: String
        public var details: String?

        public init(code: String, message: String, severity: String, details: String? = nil) {
            self.code = code
            self.message = message
            self.severity = severity
            self.details = details
        }
    }
}
