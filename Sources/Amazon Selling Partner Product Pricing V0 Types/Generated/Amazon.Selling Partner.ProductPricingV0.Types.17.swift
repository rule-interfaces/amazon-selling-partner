import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOffersHttpStatusLine: Hashable, Sendable, JSON.Coded {
        @Named("statusCode")
        public var statusCode: Int64?
        @Named("reasonPhrase")
        public var reasonPhrase: String?

        public init(statusCode: Int64? = nil, reasonPhrase: String? = nil) {
            self.statusCode = statusCode
            self.reasonPhrase = reasonPhrase
        }
    }
}
