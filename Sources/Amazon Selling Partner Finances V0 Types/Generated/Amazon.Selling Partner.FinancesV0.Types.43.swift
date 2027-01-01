public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DebtRecoveryItem: Hashable, Sendable, JSON.Coded {
        @Named("RecoveryAmount")
        public var recoveryAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("OriginalAmount")
        public var originalAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("GroupBeginDate")
        public var groupBeginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("GroupEndDate")
        public var groupEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            recoveryAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            originalAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            groupBeginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            groupEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.recoveryAmount = recoveryAmount
            self.originalAmount = originalAmount
            self.groupBeginDate = groupBeginDate
            self.groupEndDate = groupEndDate
        }
    }
}
