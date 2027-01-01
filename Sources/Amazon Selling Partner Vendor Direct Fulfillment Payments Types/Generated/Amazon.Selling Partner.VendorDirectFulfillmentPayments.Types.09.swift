import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceItem: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("invoicedQuantity")
        public var invoicedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.ItemQuantity
        @Named("netCost")
        public var netCost: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("itemDescription")
        public var itemDescription: String?
        @Named("vendorOrderNumber")
        public var vendorOrderNumber: String?
        @Named("hsnCode")
        public var hsnCode: String?
        @Named("taxDetails")
        public var taxDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxDetail]?
        @Named("additionalDetails")
        public var additionalDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AdditionalDetails]?
        @Named("chargeDetails")
        public var chargeDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.ChargeDetails]?
        @Named("allowanceDetails")
        public var allowanceDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AllowanceDetails]?

        public init(
            itemSequenceNumber: String,
            invoicedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.ItemQuantity,
            netCost: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money,
            purchaseOrderNumber: String,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            itemDescription: String? = nil,
            vendorOrderNumber: String? = nil,
            hsnCode: String? = nil,
            taxDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxDetail]? = nil,
            additionalDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AdditionalDetails]? = nil,
            chargeDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.ChargeDetails]? = nil,
            allowanceDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AllowanceDetails]? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.invoicedQuantity = invoicedQuantity
            self.netCost = netCost
            self.purchaseOrderNumber = purchaseOrderNumber
            self.buyerProductIdentifier = buyerProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.itemDescription = itemDescription
            self.vendorOrderNumber = vendorOrderNumber
            self.hsnCode = hsnCode
            self.taxDetails = taxDetails
            self.additionalDetails = additionalDetails
            self.chargeDetails = chargeDetails
            self.allowanceDetails = allowanceDetails
        }
    }
}
