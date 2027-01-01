import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationDetails: Hashable, Sendable, JSON.Coded {
        @Named("prescriptionDetail")
        public var prescriptionDetail: Amazon.`Selling Partner`.OrdersV0.PrescriptionDetail?
        @Named("approvedAlternativeDetails")
        public var approvedAlternativeDetails: [Amazon.`Selling Partner`.OrdersV0.ApprovedAttribute]?
        @Named("interimStatusDetail")
        public var interimStatusDetail: Amazon.`Selling Partner`.OrdersV0.InterimStatusDetail?

        public init(
            prescriptionDetail: Amazon.`Selling Partner`.OrdersV0.PrescriptionDetail? = nil,
            approvedAlternativeDetails: [Amazon.`Selling Partner`.OrdersV0.ApprovedAttribute]? = nil,
            interimStatusDetail: Amazon.`Selling Partner`.OrdersV0.InterimStatusDetail? = nil
        ) {
            self.prescriptionDetail = prescriptionDetail
            self.approvedAlternativeDetails = approvedAlternativeDetails
            self.interimStatusDetail = interimStatusDetail
        }
    }
}
