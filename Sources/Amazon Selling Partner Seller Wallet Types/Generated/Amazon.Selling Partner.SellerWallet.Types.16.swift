public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferScheduleFailures: Hashable, Sendable, JSON.Coded {
        @Named("transferScheduleFailureDate")
        public var transferScheduleFailureDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("transferScheduleFailureReason")
        public var transferScheduleFailureReason: String

        public init(transferScheduleFailureDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, transferScheduleFailureReason: String) {
            self.transferScheduleFailureDate = transferScheduleFailureDate
            self.transferScheduleFailureReason = transferScheduleFailureReason
        }
    }
}
