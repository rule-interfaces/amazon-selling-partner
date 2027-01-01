public import Amazon_Selling_Partner_Seller_Wallet_Types
public import Coder
public import Decimal
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public struct TransferPreview: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
    }
}

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public var transferPreview: Amazon.`Selling Partner`.SellerWallet.Path.TransferPreview { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.SellerWallet.Path.TransferPreview {
    public func get(
        sourceCountryCode: String,
        sourceCurrencyCode: String,
        destinationCountryCode: String,
        destinationCurrencyCode: String,
        baseAmount: Coder::Coder.Text<Decimal::Decimal.Format128>,
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.TransferRatePreview {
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
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Reply.GetHeaders, Amazon.`Selling Partner`.SellerWallet.TransferRatePreview>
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
