import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpResponseHeaders: Hashable, Sendable, JSON.Coded {
        @Named("Date")
        public var date: String?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?
        @Rest
        public var additional: [String: String]

        public init(date: String? = nil, xAmznRequestId: String? = nil, additional: [String: String] = [:]) {
            self.date = date
            self.xAmznRequestId = xAmznRequestId
            self.additional = additional
        }
    }
}
