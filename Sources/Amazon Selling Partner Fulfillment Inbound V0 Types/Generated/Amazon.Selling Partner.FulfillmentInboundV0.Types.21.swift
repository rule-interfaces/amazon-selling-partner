import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoxContentsFeeDetails: Hashable, Sendable, JSON.Coded {
        @Named("TotalUnits")
        public var totalUnits: Int32?
        @Named("FeePerUnit")
        public var feePerUnit: Amazon.`Selling Partner`.FulfillmentInboundV0.Amount?
        @Named("TotalFee")
        public var totalFee: Amazon.`Selling Partner`.FulfillmentInboundV0.Amount?

        public init(totalUnits: Int32? = nil, feePerUnit: Amazon.`Selling Partner`.FulfillmentInboundV0.Amount? = nil, totalFee: Amazon.`Selling Partner`.FulfillmentInboundV0.Amount? = nil) {
            self.totalUnits = totalUnits
            self.feePerUnit = feePerUnit
            self.totalFee = totalFee
        }
    }
}
