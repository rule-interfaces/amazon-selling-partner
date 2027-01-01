public import Amazon_Selling_Partner_Seller_Wallet_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
    }
}

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public var transactions: Amazon.`Selling Partner`.SellerWallet.Path.Transactions { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.SellerWallet.Path.Transactions {
    public func list(
        accountId: String,
        marketplaceId: String,
        nextPageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.TransactionListing {
        try await self.contract.transactions.list(
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        ).body
    }

    public func create(
        marketplaceId: String,
        sourceAccountId: String,
        destinationTransactionInstrument: Amazon.`Selling Partner`.SellerWallet.TransactionInstrumentDetails,
        sourceAmount: Amazon.`Selling Partner`.SellerWallet.Currency,
        requestTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        destinationAccountId: String? = nil,
        transactionDescription: String? = nil,
        customerPaymentReference: String? = nil,
        payeeContactInformation: Amazon.`Selling Partner`.SellerWallet.PayeeContactInformation? = nil,
        transferRateDetails: Amazon.`Selling Partner`.SellerWallet.TransferRatePreview? = nil
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.CreateTransactionResponse {
        try await self.contract.transactions.create(
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateHeaders(destAccountDigitalSignature: destAccountDigitalSignature, amountDigitalSignature: amountDigitalSignature),
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.Create(
                sourceAccountId: sourceAccountId,
                destinationTransactionInstrument: destinationTransactionInstrument,
                sourceAmount: sourceAmount,
                requestTime: requestTime,
                destinationAccountId: destinationAccountId,
                transactionDescription: transactionDescription,
                customerPaymentReference: customerPaymentReference,
                payeeContactInformation: payeeContactInformation,
                transferRateDetails: transferRateDetails
            )
        ).body
    }

    public func listReply(
        accountId: String,
        marketplaceId: String,
        nextPageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.ListHeaders, Amazon.`Selling Partner`.SellerWallet.TransactionListing>
    {
        try await self.contract.transactions.list(
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        )
    }

    public func createReply(
        marketplaceId: String,
        sourceAccountId: String,
        destinationTransactionInstrument: Amazon.`Selling Partner`.SellerWallet.TransactionInstrumentDetails,
        sourceAmount: Amazon.`Selling Partner`.SellerWallet.Currency,
        requestTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        destinationAccountId: String? = nil,
        transactionDescription: String? = nil,
        customerPaymentReference: String? = nil,
        payeeContactInformation: Amazon.`Selling Partner`.SellerWallet.PayeeContactInformation? = nil,
        transferRateDetails: Amazon.`Selling Partner`.SellerWallet.TransferRatePreview? = nil
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.CreateHeaders, Amazon.`Selling Partner`.SellerWallet.CreateTransactionResponse>
    {
        try await self.contract.transactions.create(
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateHeaders(destAccountDigitalSignature: destAccountDigitalSignature, amountDigitalSignature: amountDigitalSignature),
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.Create(
                sourceAccountId: sourceAccountId,
                destinationTransactionInstrument: destinationTransactionInstrument,
                sourceAmount: sourceAmount,
                requestTime: requestTime,
                destinationAccountId: destinationAccountId,
                transactionDescription: transactionDescription,
                customerPaymentReference: customerPaymentReference,
                payeeContactInformation: payeeContactInformation,
                transferRateDetails: transferRateDetails
            )
        )
    }
}
