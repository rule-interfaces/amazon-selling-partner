import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceItem: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("invoicedQuantity")
        public var invoicedQuantity: Amazon.SellingPartner.VendorDirectFulfillmentPayments.ItemQuantity
        @Named("netCost")
        public var netCost: Amazon.SellingPartner.VendorDirectFulfillmentPayments.Money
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
        public var taxDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.TaxDetail]?
        @Named("additionalDetails")
        public var additionalDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.AdditionalDetails]?
        @Named("chargeDetails")
        public var chargeDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.ChargeDetails]?
        @Named("allowanceDetails")
        public var allowanceDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.AllowanceDetails]?

        public init(
            itemSequenceNumber: String,
            invoicedQuantity: Amazon.SellingPartner.VendorDirectFulfillmentPayments.ItemQuantity,
            netCost: Amazon.SellingPartner.VendorDirectFulfillmentPayments.Money,
            purchaseOrderNumber: String,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            itemDescription: String? = nil,
            vendorOrderNumber: String? = nil,
            hsnCode: String? = nil,
            taxDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.TaxDetail]? = nil,
            additionalDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.AdditionalDetails]? = nil,
            chargeDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.ChargeDetails]? = nil,
            allowanceDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.AllowanceDetails]? = nil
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
