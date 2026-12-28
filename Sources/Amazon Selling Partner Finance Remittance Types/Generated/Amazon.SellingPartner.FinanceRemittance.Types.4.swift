public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemittanceItem: Hashable, Sendable, JSON.Coded {
        @Named("invoiceNumber")
        public var invoiceNumber: String?
        @Named("invoiceIssueDate")
        public var invoiceIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("withholdingAmount")
        public var withholdingAmount: Amazon.SellingPartner.FinanceRemittance.Currency?
        @Named("totalAmount")
        public var totalAmount: Amazon.SellingPartner.FinanceRemittance.Currency?
        @Named("totalAmountBreakdown")
        public var totalAmountBreakdown: [Amazon.SellingPartner.FinanceRemittance.Breakdown]?
        @Named("netAmountPaid")
        public var netAmountPaid: Amazon.SellingPartner.FinanceRemittance.Currency?
        @Named("netAmountPaidBreakdown")
        public var netAmountPaidBreakdown: [Amazon.SellingPartner.FinanceRemittance.Breakdown]?
        public var description: String?
        @Named("paymentTerms")
        public var paymentTerms: String?
        @Named("invoiceType")
        public var invoiceType: String?
        @Named("relatedItemIdentifiers")
        public var relatedItemIdentifiers: [Amazon.SellingPartner.FinanceRemittance.RelatedItemIdentifier]?

        public init(
            invoiceNumber: String? = nil,
            invoiceIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            withholdingAmount: Amazon.SellingPartner.FinanceRemittance.Currency? = nil,
            totalAmount: Amazon.SellingPartner.FinanceRemittance.Currency? = nil,
            totalAmountBreakdown: [Amazon.SellingPartner.FinanceRemittance.Breakdown]? = nil,
            netAmountPaid: Amazon.SellingPartner.FinanceRemittance.Currency? = nil,
            netAmountPaidBreakdown: [Amazon.SellingPartner.FinanceRemittance.Breakdown]? = nil,
            description: String? = nil,
            paymentTerms: String? = nil,
            invoiceType: String? = nil,
            relatedItemIdentifiers: [Amazon.SellingPartner.FinanceRemittance.RelatedItemIdentifier]? = nil
        ) {
            self.invoiceNumber = invoiceNumber
            self.invoiceIssueDate = invoiceIssueDate
            self.withholdingAmount = withholdingAmount
            self.totalAmount = totalAmount
            self.totalAmountBreakdown = totalAmountBreakdown
            self.netAmountPaid = netAmountPaid
            self.netAmountPaidBreakdown = netAmountPaidBreakdown
            self.description = description
            self.paymentTerms = paymentTerms
            self.invoiceType = invoiceType
            self.relatedItemIdentifiers = relatedItemIdentifiers
        }
    }
}
