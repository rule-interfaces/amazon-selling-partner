import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovalShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("RemovalShipmentItemId")
        public var removalShipmentItemId: String?
        @Named("TaxCollectionModel")
        public var taxCollectionModel: String?
        @Named("FulfillmentNetworkSKU")
        public var fulfillmentNetworkSku: String?
        @Named("Quantity")
        public var quantity: Int32?
        @Named("Revenue")
        public var revenue: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("FeeAmount")
        public var feeAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("TaxAmount")
        public var taxAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("TaxWithheld")
        public var taxWithheld: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            removalShipmentItemId: String? = nil,
            taxCollectionModel: String? = nil,
            fulfillmentNetworkSku: String? = nil,
            quantity: Int32? = nil,
            revenue: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            feeAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            taxAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            taxWithheld: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.removalShipmentItemId = removalShipmentItemId
            self.taxCollectionModel = taxCollectionModel
            self.fulfillmentNetworkSku = fulfillmentNetworkSku
            self.quantity = quantity
            self.revenue = revenue
            self.feeAmount = feeAmount
            self.taxAmount = taxAmount
            self.taxWithheld = taxWithheld
        }
    }
}
