public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceDetail: Hashable, Sendable, JSON.Coded {
        @Named("invoiceNumber")
        public var invoiceNumber: String
        @Named("invoiceDate")
        public var invoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("remitToParty")
        public var remitToParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification
        @Named("invoiceTotal")
        public var invoiceTotal: Amazon.SellingPartner.VendorDirectFulfillmentPayments.Money
        public var items: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.InvoiceItem]
        @Named("taxPointDate")
        public var taxPointDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deliveryDate")
        public var deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("referenceNumber")
        public var referenceNumber: String?
        @Named("billToParty")
        public var billToParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification?
        @Named("billFromParty")
        public var billFromParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification?
        @Named("vatGroupParty")
        public var vatGroupParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification?
        @Named("taxRepresentativeParty")
        public var taxRepresentativeParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification?
        @Named("shipToParty")
        public var shipToParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification?
        @Named("shipToCountryCode")
        public var shipToCountryCode: String?
        @Named("paymentTermsCode")
        public var paymentTermsCode: String?
        @Named("invoiceBaseAmount")
        public var invoiceBaseAmount: Amazon.SellingPartner.VendorDirectFulfillmentPayments.Money?
        @Named("exchangeRate")
        public var exchangeRate: String?
        @Named("taxTotals")
        public var taxTotals: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.TaxDetail]?
        @Named("additionalDetails")
        public var additionalDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.AdditionalDetails]?
        @Named("chargeDetails")
        public var chargeDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.ChargeDetails]?
        @Named("allowanceDetails")
        public var allowanceDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.AllowanceDetails]?

        @inline(never)
        public init(
            invoiceNumber: String,
            invoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            remitToParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification,
            invoiceTotal: Amazon.SellingPartner.VendorDirectFulfillmentPayments.Money,
            items: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.InvoiceItem],
            taxPointDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            referenceNumber: String? = nil,
            billToParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification? = nil,
            billFromParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification? = nil,
            vatGroupParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification? = nil,
            taxRepresentativeParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification? = nil,
            shipToParty: Amazon.SellingPartner.VendorDirectFulfillmentPayments.PartyIdentification? = nil,
            shipToCountryCode: String? = nil,
            paymentTermsCode: String? = nil,
            invoiceBaseAmount: Amazon.SellingPartner.VendorDirectFulfillmentPayments.Money? = nil,
            exchangeRate: String? = nil,
            taxTotals: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.TaxDetail]? = nil,
            additionalDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.AdditionalDetails]? = nil,
            chargeDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.ChargeDetails]? = nil,
            allowanceDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.AllowanceDetails]? = nil
        ) {
            self.invoiceNumber = invoiceNumber
            self.invoiceDate = invoiceDate
            self.remitToParty = remitToParty
            self.shipFromParty = shipFromParty
            self.invoiceTotal = invoiceTotal
            self.items = items
            self.taxPointDate = taxPointDate
            self.deliveryDate = deliveryDate
            self.referenceNumber = referenceNumber
            self.billToParty = billToParty
            self.billFromParty = billFromParty
            self.vatGroupParty = vatGroupParty
            self.taxRepresentativeParty = taxRepresentativeParty
            self.shipToParty = shipToParty
            self.shipToCountryCode = shipToCountryCode
            self.paymentTermsCode = paymentTermsCode
            self.invoiceBaseAmount = invoiceBaseAmount
            self.exchangeRate = exchangeRate
            self.taxTotals = taxTotals
            self.additionalDetails = additionalDetails
            self.chargeDetails = chargeDetails
            self.allowanceDetails = allowanceDetails
        }
    }
}
