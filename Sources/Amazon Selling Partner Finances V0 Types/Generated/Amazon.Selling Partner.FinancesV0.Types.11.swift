public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolutionProviderCreditEvent: Hashable, Sendable, JSON.Coded {
        @Named("ProviderTransactionType")
        public var providerTransactionType: String?
        @Named("SellerOrderId")
        public var sellerOrderId: String?
        @Named("MarketplaceId")
        public var marketplaceId: String?
        @Named("MarketplaceCountryCode")
        public var marketplaceCountryCode: String?
        @Named("SellerId")
        public var sellerId: String?
        @Named("SellerStoreName")
        public var sellerStoreName: String?
        @Named("ProviderId")
        public var providerId: String?
        @Named("ProviderStoreName")
        public var providerStoreName: String?
        @Named("TransactionAmount")
        public var transactionAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("TransactionCreationDate")
        public var transactionCreationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            providerTransactionType: String? = nil,
            sellerOrderId: String? = nil,
            marketplaceId: String? = nil,
            marketplaceCountryCode: String? = nil,
            sellerId: String? = nil,
            sellerStoreName: String? = nil,
            providerId: String? = nil,
            providerStoreName: String? = nil,
            transactionAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            transactionCreationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.providerTransactionType = providerTransactionType
            self.sellerOrderId = sellerOrderId
            self.marketplaceId = marketplaceId
            self.marketplaceCountryCode = marketplaceCountryCode
            self.sellerId = sellerId
            self.sellerStoreName = sellerStoreName
            self.providerId = providerId
            self.providerStoreName = providerStoreName
            self.transactionAmount = transactionAmount
            self.transactionCreationDate = transactionCreationDate
        }
    }
}
