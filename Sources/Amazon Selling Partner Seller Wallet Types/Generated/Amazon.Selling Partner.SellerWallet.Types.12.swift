public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferScheduleInformation: Hashable, Sendable, JSON.Coded {
        @Named("scheduleStartDate")
        public var scheduleStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduleEndDate")
        public var scheduleEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduleExpression")
        public var scheduleExpression: Amazon.`Selling Partner`.SellerWallet.ScheduleExpression?
        @Named("scheduleType")
        public var scheduleType: String?

        public init(
            scheduleStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduleEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduleExpression: Amazon.`Selling Partner`.SellerWallet.ScheduleExpression? = nil,
            scheduleType: String? = nil
        ) {
            self.scheduleStartDate = scheduleStartDate
            self.scheduleEndDate = scheduleEndDate
            self.scheduleExpression = scheduleExpression
            self.scheduleType = scheduleType
        }
    }
}
