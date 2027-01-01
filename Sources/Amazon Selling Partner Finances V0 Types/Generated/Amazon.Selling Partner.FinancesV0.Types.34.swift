public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailedAdhocDisbursementEvent: Hashable, Sendable, JSON.Coded {
        @Named("FundsTransfersType")
        public var fundsTransfersType: String?
        @Named("TransferId")
        public var transferId: String?
        @Named("DisbursementId")
        public var disbursementId: String?
        @Named("PaymentDisbursementType")
        public var paymentDisbursementType: String?
        @Named("Status")
        public var status: String?
        @Named("TransferAmount")
        public var transferAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            fundsTransfersType: String? = nil,
            transferId: String? = nil,
            disbursementId: String? = nil,
            paymentDisbursementType: String? = nil,
            status: String? = nil,
            transferAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.fundsTransfersType = fundsTransfersType
            self.transferId = transferId
            self.disbursementId = disbursementId
            self.paymentDisbursementType = paymentDisbursementType
            self.status = status
            self.transferAmount = transferAmount
            self.postedDate = postedDate
        }
    }
}
