import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LtlTrackingDetailInput: Hashable, Sendable, JSON.Coded {
        @Named("freightBillNumber")
        public var freightBillNumber: [String]
        @Named("billOfLadingNumber")
        public var billOfLadingNumber: String?

        public init(freightBillNumber: [String], billOfLadingNumber: String? = nil) {
            self.freightBillNumber = freightBillNumber
            self.billOfLadingNumber = billOfLadingNumber
        }
    }
}
