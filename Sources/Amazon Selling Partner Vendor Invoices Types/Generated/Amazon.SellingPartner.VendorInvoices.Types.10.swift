import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceItem: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: Int64
        @Named("invoicedQuantity")
        public var invoicedQuantity: Amazon.SellingPartner.VendorInvoices.ItemQuantity
        @Named("netCost")
        public var netCost: Amazon.SellingPartner.VendorInvoices.Money
        @Named("amazonProductIdentifier")
        public var amazonProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("netCostUnitOfMeasure")
        public var netCostUnitOfMeasure: Amazon.SellingPartner.VendorInvoices.InvoiceItem.NetCostUnitOfMeasure?
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        @Named("hsnCode")
        public var hsnCode: String?
        @Named("itemDescription")
        public var itemDescription: String?
        @Named("additionalDetails")
        public var additionalDetails: [Amazon.SellingPartner.VendorInvoices.AdditionalDetails]?
        @Named("creditNoteDetails")
        public var creditNoteDetails: Amazon.SellingPartner.VendorInvoices.CreditNoteDetails?
        @Named("taxDetails")
        public var taxDetails: [Amazon.SellingPartner.VendorInvoices.TaxDetails]?
        @Named("chargeDetails")
        public var chargeDetails: [Amazon.SellingPartner.VendorInvoices.ChargeDetails]?
        @Named("allowanceDetails")
        public var allowanceDetails: [Amazon.SellingPartner.VendorInvoices.AllowanceDetails]?

        public init(
            itemSequenceNumber: Int64,
            invoicedQuantity: Amazon.SellingPartner.VendorInvoices.ItemQuantity,
            netCost: Amazon.SellingPartner.VendorInvoices.Money,
            amazonProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            netCostUnitOfMeasure: Amazon.SellingPartner.VendorInvoices.InvoiceItem.NetCostUnitOfMeasure? = nil,
            purchaseOrderNumber: String? = nil,
            hsnCode: String? = nil,
            itemDescription: String? = nil,
            additionalDetails: [Amazon.SellingPartner.VendorInvoices.AdditionalDetails]? = nil,
            creditNoteDetails: Amazon.SellingPartner.VendorInvoices.CreditNoteDetails? = nil,
            taxDetails: [Amazon.SellingPartner.VendorInvoices.TaxDetails]? = nil,
            chargeDetails: [Amazon.SellingPartner.VendorInvoices.ChargeDetails]? = nil,
            allowanceDetails: [Amazon.SellingPartner.VendorInvoices.AllowanceDetails]? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.invoicedQuantity = invoicedQuantity
            self.netCost = netCost
            self.amazonProductIdentifier = amazonProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.netCostUnitOfMeasure = netCostUnitOfMeasure
            self.purchaseOrderNumber = purchaseOrderNumber
            self.hsnCode = hsnCode
            self.itemDescription = itemDescription
            self.additionalDetails = additionalDetails
            self.creditNoteDetails = creditNoteDetails
            self.taxDetails = taxDetails
            self.chargeDetails = chargeDetails
            self.allowanceDetails = allowanceDetails
        }
    }
}

extension Amazon.SellingPartner.VendorInvoices.InvoiceItem.NetCostUnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POUNDS": .pounds
            case "OUNCES": .ounces
            case "GRAMS": .grams
            case "KILOGRAMS": .kilograms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pounds: "POUNDS"
        case .ounces: "OUNCES"
        case .grams: "GRAMS"
        case .kilograms: "KILOGRAMS"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorInvoices.InvoiceItem {
    public enum NetCostUnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pounds
        case ounces
        case grams
        case kilograms
        case other(String)
    }
}
