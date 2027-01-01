public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovalShipmentAdjustmentEvent: Hashable, Sendable, JSON.Coded {
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("AdjustmentEventId")
        public var adjustmentEventId: String?
        @Named("MerchantOrderId")
        public var merchantOrderId: String?
        @Named("OrderId")
        public var orderId: String?
        @Named("TransactionType")
        public var transactionType: String?
        @Named("RemovalShipmentItemAdjustmentList")
        public var removalShipmentItemAdjustmentList: [Amazon.`Selling Partner`.FinancesV0.RemovalShipmentItemAdjustment]?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            adjustmentEventId: String? = nil,
            merchantOrderId: String? = nil,
            orderId: String? = nil,
            transactionType: String? = nil,
            removalShipmentItemAdjustmentList: [Amazon.`Selling Partner`.FinancesV0.RemovalShipmentItemAdjustment]? = nil
        ) {
            self.postedDate = postedDate
            self.adjustmentEventId = adjustmentEventId
            self.merchantOrderId = merchantOrderId
            self.orderId = orderId
            self.transactionType = transactionType
            self.removalShipmentItemAdjustmentList = removalShipmentItemAdjustmentList
        }
    }
}
