public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        @Named("sellingPartnerMetadata")
        public var sellingPartnerMetadata: Amazon.`Selling Partner`.Finances.SellingPartnerMetadata?
        @Named("relatedIdentifiers")
        public var relatedIdentifiers: [Amazon.`Selling Partner`.Finances.RelatedIdentifier]?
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
        public var totalAmount: Amazon.`Selling Partner`.Finances.Currency?
        @Named("marketplaceDetails")
        public var marketplaceDetails: Amazon.`Selling Partner`.Finances.MarketplaceDetails?
        public var items: [Amazon.`Selling Partner`.Finances.Item]?
        public var contexts: [Amazon.`Selling Partner`.Finances.Context]?
        public var breakdowns: [Amazon.`Selling Partner`.Finances.Breakdown]?

        public init(
            sellingPartnerMetadata: Amazon.`Selling Partner`.Finances.SellingPartnerMetadata? = nil,
            relatedIdentifiers: [Amazon.`Selling Partner`.Finances.RelatedIdentifier]? = nil,
            transactionType: String? = nil,
            transactionId: String? = nil,
            transactionStatus: String? = nil,
            description: String? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totalAmount: Amazon.`Selling Partner`.Finances.Currency? = nil,
            marketplaceDetails: Amazon.`Selling Partner`.Finances.MarketplaceDetails? = nil,
            items: [Amazon.`Selling Partner`.Finances.Item]? = nil,
            contexts: [Amazon.`Selling Partner`.Finances.Context]? = nil,
            breakdowns: [Amazon.`Selling Partner`.Finances.Breakdown]? = nil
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
