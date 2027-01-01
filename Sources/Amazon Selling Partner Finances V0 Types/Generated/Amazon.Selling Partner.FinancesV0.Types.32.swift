public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxWithholdingEvent: Hashable, Sendable, JSON.Coded {
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("BaseAmount")
        public var baseAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("WithheldAmount")
        public var withheldAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("TaxWithholdingPeriod")
        public var taxWithholdingPeriod: Amazon.`Selling Partner`.FinancesV0.TaxWithholdingPeriod?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            baseAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            withheldAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            taxWithholdingPeriod: Amazon.`Selling Partner`.FinancesV0.TaxWithholdingPeriod? = nil
        ) {
            self.postedDate = postedDate
            self.baseAmount = baseAmount
            self.withheldAmount = withheldAmount
            self.taxWithholdingPeriod = taxWithholdingPeriod
        }
    }
}
