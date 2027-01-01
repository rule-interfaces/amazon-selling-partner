public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialEventGroup: Hashable, Sendable, JSON.Coded {
        @Named("FinancialEventGroupId")
        public var financialEventGroupId: String?
        @Named("ProcessingStatus")
        public var processingStatus: String?
        @Named("FundTransferStatus")
        public var fundTransferStatus: String?
        @Named("OriginalTotal")
        public var originalTotal: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("ConvertedTotal")
        public var convertedTotal: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("FundTransferDate")
        public var fundTransferDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("TraceId")
        public var traceId: String?
        @Named("AccountTail")
        public var accountTail: String?
        @Named("BeginningBalance")
        public var beginningBalance: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("FinancialEventGroupStart")
        public var financialEventGroupStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("FinancialEventGroupEnd")
        public var financialEventGroupEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            financialEventGroupId: String? = nil,
            processingStatus: String? = nil,
            fundTransferStatus: String? = nil,
            originalTotal: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            convertedTotal: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            fundTransferDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            traceId: String? = nil,
            accountTail: String? = nil,
            beginningBalance: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            financialEventGroupStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            financialEventGroupEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.financialEventGroupId = financialEventGroupId
            self.processingStatus = processingStatus
            self.fundTransferStatus = fundTransferStatus
            self.originalTotal = originalTotal
            self.convertedTotal = convertedTotal
            self.fundTransferDate = fundTransferDate
            self.traceId = traceId
            self.accountTail = accountTail
            self.beginningBalance = beginningBalance
            self.financialEventGroupStart = financialEventGroupStart
            self.financialEventGroupEnd = financialEventGroupEnd
        }
    }
}
