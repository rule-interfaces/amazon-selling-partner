public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemittanceItem: Hashable, Sendable, JSON.Coded {
        @Named("invoiceNumber")
        public var invoiceNumber: String?
        @Named("invoiceIssueDate")
        public var invoiceIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("withholdingAmount")
        public var withholdingAmount: Amazon.`Selling Partner`.FinanceRemittance.Currency?
        @Named("totalAmount")
        public var totalAmount: Amazon.`Selling Partner`.FinanceRemittance.Currency?
        @Named("totalAmountBreakdown")
        public var totalAmountBreakdown: [Amazon.`Selling Partner`.FinanceRemittance.Breakdown]?
        @Named("netAmountPaid")
        public var netAmountPaid: Amazon.`Selling Partner`.FinanceRemittance.Currency?
        @Named("netAmountPaidBreakdown")
        public var netAmountPaidBreakdown: [Amazon.`Selling Partner`.FinanceRemittance.Breakdown]?
        public var description: String?
        @Named("paymentTerms")
        public var paymentTerms: String?
        @Named("invoiceType")
        public var invoiceType: String?
        @Named("relatedItemIdentifiers")
        public var relatedItemIdentifiers: [Amazon.`Selling Partner`.FinanceRemittance.RelatedItemIdentifier]?

        public init(
            invoiceNumber: String? = nil,
            invoiceIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            withholdingAmount: Amazon.`Selling Partner`.FinanceRemittance.Currency? = nil,
            totalAmount: Amazon.`Selling Partner`.FinanceRemittance.Currency? = nil,
            totalAmountBreakdown: [Amazon.`Selling Partner`.FinanceRemittance.Breakdown]? = nil,
            netAmountPaid: Amazon.`Selling Partner`.FinanceRemittance.Currency? = nil,
            netAmountPaidBreakdown: [Amazon.`Selling Partner`.FinanceRemittance.Breakdown]? = nil,
            description: String? = nil,
            paymentTerms: String? = nil,
            invoiceType: String? = nil,
            relatedItemIdentifiers: [Amazon.`Selling Partner`.FinanceRemittance.RelatedItemIdentifier]? = nil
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
