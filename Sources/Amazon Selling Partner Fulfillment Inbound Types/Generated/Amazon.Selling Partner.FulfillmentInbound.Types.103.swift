import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LtlTrackingDetail: Hashable, Sendable, JSON.Coded {
        @Named("billOfLadingNumber")
        public var billOfLadingNumber: String?
        @Named("freightBillNumber")
        public var freightBillNumber: [String]?

        public init(billOfLadingNumber: String? = nil, freightBillNumber: [String]? = nil) {
            self.billOfLadingNumber = billOfLadingNumber
            self.freightBillNumber = freightBillNumber
        }
    }
}
