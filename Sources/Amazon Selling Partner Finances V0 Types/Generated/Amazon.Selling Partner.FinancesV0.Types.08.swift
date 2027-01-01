public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentEvent: Hashable, Sendable, JSON.Coded {
        @Named("AmazonOrderId")
        public var amazonOrderId: String?
        @Named("SellerOrderId")
        public var sellerOrderId: String?
        @Named("MarketplaceName")
        public var marketplaceName: String?
        @Named("StoreName")
        public var storeName: String?
        @Named("OrderChargeList")
        public var orderChargeList: [Amazon.`Selling Partner`.FinancesV0.ChargeComponent]?
        @Named("OrderChargeAdjustmentList")
        public var orderChargeAdjustmentList: [Amazon.`Selling Partner`.FinancesV0.ChargeComponent]?
        @Named("ShipmentFeeList")
        public var shipmentFeeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]?
        @Named("ShipmentFeeAdjustmentList")
        public var shipmentFeeAdjustmentList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]?
        @Named("OrderFeeList")
        public var orderFeeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]?
        @Named("OrderFeeAdjustmentList")
        public var orderFeeAdjustmentList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]?
        @Named("DirectPaymentList")
        public var directPaymentList: [Amazon.`Selling Partner`.FinancesV0.DirectPayment]?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ShipmentItemList")
        public var shipmentItemList: [Amazon.`Selling Partner`.FinancesV0.ShipmentItem]?
        @Named("ShipmentItemAdjustmentList")
        public var shipmentItemAdjustmentList: [Amazon.`Selling Partner`.FinancesV0.ShipmentItem]?

        public init(
            amazonOrderId: String? = nil,
            sellerOrderId: String? = nil,
            marketplaceName: String? = nil,
            storeName: String? = nil,
            orderChargeList: [Amazon.`Selling Partner`.FinancesV0.ChargeComponent]? = nil,
            orderChargeAdjustmentList: [Amazon.`Selling Partner`.FinancesV0.ChargeComponent]? = nil,
            shipmentFeeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]? = nil,
            shipmentFeeAdjustmentList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]? = nil,
            orderFeeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]? = nil,
            orderFeeAdjustmentList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]? = nil,
            directPaymentList: [Amazon.`Selling Partner`.FinancesV0.DirectPayment]? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentItemList: [Amazon.`Selling Partner`.FinancesV0.ShipmentItem]? = nil,
            shipmentItemAdjustmentList: [Amazon.`Selling Partner`.FinancesV0.ShipmentItem]? = nil
        ) {
            self.amazonOrderId = amazonOrderId
            self.sellerOrderId = sellerOrderId
            self.marketplaceName = marketplaceName
            self.storeName = storeName
            self.orderChargeList = orderChargeList
            self.orderChargeAdjustmentList = orderChargeAdjustmentList
            self.shipmentFeeList = shipmentFeeList
            self.shipmentFeeAdjustmentList = shipmentFeeAdjustmentList
            self.orderFeeList = orderFeeList
            self.orderFeeAdjustmentList = orderFeeAdjustmentList
            self.directPaymentList = directPaymentList
            self.postedDate = postedDate
            self.shipmentItemList = shipmentItemList
            self.shipmentItemAdjustmentList = shipmentItemAdjustmentList
        }
    }
}
