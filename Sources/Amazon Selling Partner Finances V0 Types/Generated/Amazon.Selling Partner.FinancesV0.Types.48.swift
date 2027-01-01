import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovalShipmentItemAdjustment: Hashable, Sendable, JSON.Coded {
        @Named("RemovalShipmentItemId")
        public var removalShipmentItemId: String?
        @Named("TaxCollectionModel")
        public var taxCollectionModel: String?
        @Named("FulfillmentNetworkSKU")
        public var fulfillmentNetworkSku: String?
        @Named("AdjustedQuantity")
        public var adjustedQuantity: Int32?
        @Named("RevenueAdjustment")
        public var revenueAdjustment: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("TaxAmountAdjustment")
        public var taxAmountAdjustment: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("TaxWithheldAdjustment")
        public var taxWithheldAdjustment: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            removalShipmentItemId: String? = nil,
            taxCollectionModel: String? = nil,
            fulfillmentNetworkSku: String? = nil,
            adjustedQuantity: Int32? = nil,
            revenueAdjustment: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            taxAmountAdjustment: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            taxWithheldAdjustment: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.removalShipmentItemId = removalShipmentItemId
            self.taxCollectionModel = taxCollectionModel
            self.fulfillmentNetworkSku = fulfillmentNetworkSku
            self.adjustedQuantity = adjustedQuantity
            self.revenueAdjustment = revenueAdjustment
            self.taxAmountAdjustment = taxAmountAdjustment
            self.taxWithheldAdjustment = taxWithheldAdjustment
        }
    }
}
