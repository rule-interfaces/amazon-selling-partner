import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderRegulatedInfo: Hashable, Sendable, JSON.Coded {
        @Named("AmazonOrderId")
        public var amazonOrderId: String
        @Named("RegulatedInformation")
        public var regulatedInformation: Amazon.`Selling Partner`.OrdersV0.RegulatedInformation
        @Named("RequiresDosageLabel")
        public var requiresDosageLabel: Bool
        @Named("RegulatedOrderVerificationStatus")
        public var regulatedOrderVerificationStatus: Amazon.`Selling Partner`.OrdersV0.RegulatedOrderVerificationStatus

        public init(
            amazonOrderId: String,
            regulatedInformation: Amazon.`Selling Partner`.OrdersV0.RegulatedInformation,
            requiresDosageLabel: Bool,
            regulatedOrderVerificationStatus: Amazon.`Selling Partner`.OrdersV0.RegulatedOrderVerificationStatus
        ) {
            self.amazonOrderId = amazonOrderId
            self.regulatedInformation = regulatedInformation
            self.requiresDosageLabel = requiresDosageLabel
            self.regulatedOrderVerificationStatus = regulatedOrderVerificationStatus
        }
    }
}
