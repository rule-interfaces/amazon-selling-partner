public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovalShipmentEvent: Hashable, Sendable, JSON.Coded {
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("MerchantOrderId")
        public var merchantOrderId: String?
        @Named("OrderId")
        public var orderId: String?
        @Named("TransactionType")
        public var transactionType: String?
        @Named("StoreName")
        public var storeName: String?
        @Named("RemovalShipmentItemList")
        public var removalShipmentItemList: [Amazon.`Selling Partner`.FinancesV0.RemovalShipmentItem]?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            merchantOrderId: String? = nil,
            orderId: String? = nil,
            transactionType: String? = nil,
            storeName: String? = nil,
            removalShipmentItemList: [Amazon.`Selling Partner`.FinancesV0.RemovalShipmentItem]? = nil
        ) {
            self.postedDate = postedDate
            self.merchantOrderId = merchantOrderId
            self.orderId = orderId
            self.transactionType = transactionType
            self.storeName = storeName
            self.removalShipmentItemList = removalShipmentItemList
        }
    }
}
