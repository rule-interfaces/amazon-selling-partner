import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeesEstimateError: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: String
        @Named("Code")
        public var code: String
        @Named("Message")
        public var message: String
        @Named("Detail")
        public var detail: [JSON]

        public init(type: String, code: String, message: String, detail: [JSON]) {
            self.type = type
            self.code = code
            self.message = message
            self.detail = detail
        }
    }
}
