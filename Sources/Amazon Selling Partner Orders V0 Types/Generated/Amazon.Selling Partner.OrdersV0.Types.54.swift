import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidInterimStatusCode: Hashable, Sendable, JSON.Coded {
        @Named("StatusCode")
        public var statusCode: String
        @Named("StatusDescription")
        public var statusDescription: String

        public init(statusCode: String, statusDescription: String) {
            self.statusCode = statusCode
            self.statusDescription = statusDescription
        }
    }
}
