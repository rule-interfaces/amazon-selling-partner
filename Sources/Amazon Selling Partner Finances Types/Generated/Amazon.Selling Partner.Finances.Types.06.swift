public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        @Named("partnerMetadata")
        public var partnerMetadata: Amazon.`Selling Partner`.Finances.PartnerMetadata?
        @Named("netProceeds")
        public var netProceeds: Amazon.`Selling Partner`.Finances.Currency?
        @Named("relatedIdentifiers")
        public var relatedIdentifiers: [Amazon.`Selling Partner`.Finances.RelatedIdentifier]?
        public var breakdowns: [Amazon.`Selling Partner`.Finances.Breakdown]?
        @Named("periodStart")
        public var periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("periodEnd")
        public var periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            partnerMetadata: Amazon.`Selling Partner`.Finances.PartnerMetadata? = nil,
            netProceeds: Amazon.`Selling Partner`.Finances.Currency? = nil,
            relatedIdentifiers: [Amazon.`Selling Partner`.Finances.RelatedIdentifier]? = nil,
            breakdowns: [Amazon.`Selling Partner`.Finances.Breakdown]? = nil,
            periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.partnerMetadata = partnerMetadata
            self.netProceeds = netProceeds
            self.relatedIdentifiers = relatedIdentifiers
            self.breakdowns = breakdowns
            self.periodStart = periodStart
            self.periodEnd = periodEnd
        }
    }
}
