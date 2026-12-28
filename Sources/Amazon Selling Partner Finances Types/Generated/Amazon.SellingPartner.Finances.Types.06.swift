public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        @Named("partnerMetadata")
        public var partnerMetadata: Amazon.SellingPartner.Finances.PartnerMetadata?
        @Named("netProceeds")
        public var netProceeds: Amazon.SellingPartner.Finances.Currency?
        @Named("relatedIdentifiers")
        public var relatedIdentifiers: [Amazon.SellingPartner.Finances.RelatedIdentifier]?
        public var breakdowns: [Amazon.SellingPartner.Finances.Breakdown]?
        @Named("periodStart")
        public var periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("periodEnd")
        public var periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            partnerMetadata: Amazon.SellingPartner.Finances.PartnerMetadata? = nil,
            netProceeds: Amazon.SellingPartner.Finances.Currency? = nil,
            relatedIdentifiers: [Amazon.SellingPartner.Finances.RelatedIdentifier]? = nil,
            breakdowns: [Amazon.SellingPartner.Finances.Breakdown]? = nil,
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
