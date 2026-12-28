public import Amazon_Selling_Partner_Seller_Wallet_Types
public import Coder
public import Decimal
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.SellerWallet.Path {
    public struct TransferPreview: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
    }
}

extension Amazon.SellingPartner.SellerWallet.Path {
    public var transferPreview: Amazon.SellingPartner.SellerWallet.Path.TransferPreview { .init(contract: contract) }
}

extension Amazon.SellingPartner.SellerWallet.Path.TransferPreview {
    public func get(
        sourceCountryCode: String,
        sourceCurrencyCode: String,
        destinationCountryCode: String,
        destinationCurrencyCode: String,
        baseAmount: Coder::Coder.Text<Decimal::Decimal.Format128>,
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.TransferRatePreview {
        try await self.contract.transferPreview.get(
            AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Request.GetQuery(
                sourceCountryCode: sourceCountryCode,
                sourceCurrencyCode: sourceCurrencyCode,
                destinationCountryCode: destinationCountryCode,
                destinationCurrencyCode: destinationCurrencyCode,
                baseAmount: baseAmount,
                marketplaceId: marketplaceId
            )
        ).body
    }

    public func getReply(
        sourceCountryCode: String,
        sourceCurrencyCode: String,
        destinationCountryCode: String,
        destinationCurrencyCode: String,
        baseAmount: Coder::Coder.Text<Decimal::Decimal.Format128>,
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Reply.GetHeaders, Amazon.SellingPartner.SellerWallet.TransferRatePreview>
    {
        try await self.contract.transferPreview.get(
            AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Request.GetQuery(
                sourceCountryCode: sourceCountryCode,
                sourceCurrencyCode: sourceCurrencyCode,
                destinationCountryCode: destinationCountryCode,
                destinationCurrencyCode: destinationCurrencyCode,
                baseAmount: baseAmount,
                marketplaceId: marketplaceId
            )
        )
    }
}
