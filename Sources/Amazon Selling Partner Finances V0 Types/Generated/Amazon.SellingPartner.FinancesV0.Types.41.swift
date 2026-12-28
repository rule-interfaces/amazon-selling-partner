import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("SellerSKU")
        public var sellerSku: String?
        @Named("OrderItemId")
        public var orderItemId: String?
        @Named("OrderAdjustmentItemId")
        public var orderAdjustmentItemId: String?
        @Named("QuantityShipped")
        public var quantityShipped: Int32?
        @Named("ItemChargeList")
        public var itemChargeList: [Amazon.SellingPartner.FinancesV0.ChargeComponent]?
        @Named("ItemChargeAdjustmentList")
        public var itemChargeAdjustmentList: [Amazon.SellingPartner.FinancesV0.ChargeComponent]?
        @Named("ItemFeeList")
        public var itemFeeList: [Amazon.SellingPartner.FinancesV0.FeeComponent]?
        @Named("ItemFeeAdjustmentList")
        public var itemFeeAdjustmentList: [Amazon.SellingPartner.FinancesV0.FeeComponent]?
        @Named("ItemTaxWithheldList")
        public var itemTaxWithheldList: [Amazon.SellingPartner.FinancesV0.TaxWithheldComponent]?
        @Named("PromotionList")
        public var promotionList: [Amazon.SellingPartner.FinancesV0.Promotion]?
        @Named("PromotionAdjustmentList")
        public var promotionAdjustmentList: [Amazon.SellingPartner.FinancesV0.Promotion]?
        @Named("CostOfPointsGranted")
        public var costOfPointsGranted: Amazon.SellingPartner.FinancesV0.Currency?
        @Named("CostOfPointsReturned")
        public var costOfPointsReturned: Amazon.SellingPartner.FinancesV0.Currency?

        public init(
            sellerSku: String? = nil,
            orderItemId: String? = nil,
            orderAdjustmentItemId: String? = nil,
            quantityShipped: Int32? = nil,
            itemChargeList: [Amazon.SellingPartner.FinancesV0.ChargeComponent]? = nil,
            itemChargeAdjustmentList: [Amazon.SellingPartner.FinancesV0.ChargeComponent]? = nil,
            itemFeeList: [Amazon.SellingPartner.FinancesV0.FeeComponent]? = nil,
            itemFeeAdjustmentList: [Amazon.SellingPartner.FinancesV0.FeeComponent]? = nil,
            itemTaxWithheldList: [Amazon.SellingPartner.FinancesV0.TaxWithheldComponent]? = nil,
            promotionList: [Amazon.SellingPartner.FinancesV0.Promotion]? = nil,
            promotionAdjustmentList: [Amazon.SellingPartner.FinancesV0.Promotion]? = nil,
            costOfPointsGranted: Amazon.SellingPartner.FinancesV0.Currency? = nil,
            costOfPointsReturned: Amazon.SellingPartner.FinancesV0.Currency? = nil
        ) {
            self.sellerSku = sellerSku
            self.orderItemId = orderItemId
            self.orderAdjustmentItemId = orderAdjustmentItemId
            self.quantityShipped = quantityShipped
            self.itemChargeList = itemChargeList
            self.itemChargeAdjustmentList = itemChargeAdjustmentList
            self.itemFeeList = itemFeeList
            self.itemFeeAdjustmentList = itemFeeAdjustmentList
            self.itemTaxWithheldList = itemTaxWithheldList
            self.promotionList = promotionList
            self.promotionAdjustmentList = promotionAdjustmentList
            self.costOfPointsGranted = costOfPointsGranted
            self.costOfPointsReturned = costOfPointsReturned
        }
    }
}
