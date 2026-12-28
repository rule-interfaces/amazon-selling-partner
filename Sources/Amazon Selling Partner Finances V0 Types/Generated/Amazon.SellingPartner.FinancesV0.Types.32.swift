public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxWithholdingEvent: Hashable, Sendable, JSON.Coded {
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("BaseAmount")
        public var baseAmount: Amazon.SellingPartner.FinancesV0.Currency?
        @Named("WithheldAmount")
        public var withheldAmount: Amazon.SellingPartner.FinancesV0.Currency?
        @Named("TaxWithholdingPeriod")
        public var taxWithholdingPeriod: Amazon.SellingPartner.FinancesV0.TaxWithholdingPeriod?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            baseAmount: Amazon.SellingPartner.FinancesV0.Currency? = nil,
            withheldAmount: Amazon.SellingPartner.FinancesV0.Currency? = nil,
            taxWithholdingPeriod: Amazon.SellingPartner.FinancesV0.TaxWithholdingPeriod? = nil
        ) {
            self.postedDate = postedDate
            self.baseAmount = baseAmount
            self.withheldAmount = withheldAmount
            self.taxWithholdingPeriod = taxWithholdingPeriod
        }
    }
}
