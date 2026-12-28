public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        @Named("sellingPartnerMetadata")
        public var sellingPartnerMetadata: Amazon.SellingPartner.Finances.SellingPartnerMetadata?
        @Named("relatedIdentifiers")
        public var relatedIdentifiers: [Amazon.SellingPartner.Finances.RelatedIdentifier]?
        @Named("transactionType")
        public var transactionType: String?
        @Named("transactionId")
        public var transactionId: String?
        @Named("transactionStatus")
        public var transactionStatus: String?
        public var description: String?
        @Named("postedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("totalAmount")
        public var totalAmount: Amazon.SellingPartner.Finances.Currency?
        @Named("marketplaceDetails")
        public var marketplaceDetails: Amazon.SellingPartner.Finances.MarketplaceDetails?
        public var items: [Amazon.SellingPartner.Finances.Item]?
        public var contexts: [Amazon.SellingPartner.Finances.Context]?
        public var breakdowns: [Amazon.SellingPartner.Finances.Breakdown]?

        public init(
            sellingPartnerMetadata: Amazon.SellingPartner.Finances.SellingPartnerMetadata? = nil,
            relatedIdentifiers: [Amazon.SellingPartner.Finances.RelatedIdentifier]? = nil,
            transactionType: String? = nil,
            transactionId: String? = nil,
            transactionStatus: String? = nil,
            description: String? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totalAmount: Amazon.SellingPartner.Finances.Currency? = nil,
            marketplaceDetails: Amazon.SellingPartner.Finances.MarketplaceDetails? = nil,
            items: [Amazon.SellingPartner.Finances.Item]? = nil,
            contexts: [Amazon.SellingPartner.Finances.Context]? = nil,
            breakdowns: [Amazon.SellingPartner.Finances.Breakdown]? = nil
        ) {
            self.sellingPartnerMetadata = sellingPartnerMetadata
            self.relatedIdentifiers = relatedIdentifiers
            self.transactionType = transactionType
            self.transactionId = transactionId
            self.transactionStatus = transactionStatus
            self.description = description
            self.postedDate = postedDate
            self.totalAmount = totalAmount
            self.marketplaceDetails = marketplaceDetails
            self.items = items
            self.contexts = contexts
            self.breakdowns = breakdowns
        }
    }
}
