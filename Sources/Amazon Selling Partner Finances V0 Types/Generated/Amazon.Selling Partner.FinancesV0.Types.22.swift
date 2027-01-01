public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FBALiquidationEvent: Hashable, Sendable, JSON.Coded {
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("OriginalRemovalOrderId")
        public var originalRemovalOrderId: String?
        @Named("LiquidationProceedsAmount")
        public var liquidationProceedsAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("LiquidationFeeAmount")
        public var liquidationFeeAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            originalRemovalOrderId: String? = nil,
            liquidationProceedsAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            liquidationFeeAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.postedDate = postedDate
            self.originalRemovalOrderId = originalRemovalOrderId
            self.liquidationProceedsAmount = liquidationProceedsAmount
            self.liquidationFeeAmount = liquidationFeeAmount
        }
    }
}
