public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAFETReimbursementEvent: Hashable, Sendable, JSON.Coded {
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("SAFETClaimId")
        public var safetClaimId: String?
        @Named("ReimbursedAmount")
        public var reimbursedAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("ReasonCode")
        public var reasonCode: String?
        @Named("SAFETReimbursementItemList")
        public var safetReimbursementItemList: [Amazon.`Selling Partner`.FinancesV0.SAFETReimbursementItem]?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            safetClaimId: String? = nil,
            reimbursedAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            reasonCode: String? = nil,
            safetReimbursementItemList: [Amazon.`Selling Partner`.FinancesV0.SAFETReimbursementItem]? = nil
        ) {
            self.postedDate = postedDate
            self.safetClaimId = safetClaimId
            self.reimbursedAmount = reimbursedAmount
            self.reasonCode = reasonCode
            self.safetReimbursementItemList = safetReimbursementItemList
        }
    }
}
