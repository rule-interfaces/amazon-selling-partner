public import Amazon_Selling_Partner_Seller_Wallet_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.SellerWallet.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
    }
}

extension Amazon.SellingPartner.SellerWallet.Path {
    public var transactions: Amazon.SellingPartner.SellerWallet.Path.Transactions { .init(contract: contract) }
}

extension Amazon.SellingPartner.SellerWallet.Path.Transactions {
    public func list(
        accountId: String,
        marketplaceId: String,
        nextPageToken: String? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.TransactionListing {
        try await self.contract.transactions.list(
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        ).body
    }

    public func create(
        marketplaceId: String,
        sourceAccountId: String,
        destinationTransactionInstrument: Amazon.SellingPartner.SellerWallet.TransactionInstrumentDetails,
        sourceAmount: Amazon.SellingPartner.SellerWallet.Currency,
        requestTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        destinationAccountId: String? = nil,
        transactionDescription: String? = nil,
        customerPaymentReference: String? = nil,
        payeeContactInformation: Amazon.SellingPartner.SellerWallet.PayeeContactInformation? = nil,
        transferRateDetails: Amazon.SellingPartner.SellerWallet.TransferRatePreview? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.CreateTransactionResponse {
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
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.ListHeaders, Amazon.SellingPartner.SellerWallet.TransactionListing>
    {
        try await self.contract.transactions.list(
            AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        )
    }

    public func createReply(
        marketplaceId: String,
        sourceAccountId: String,
        destinationTransactionInstrument: Amazon.SellingPartner.SellerWallet.TransactionInstrumentDetails,
        sourceAmount: Amazon.SellingPartner.SellerWallet.Currency,
        requestTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        destinationAccountId: String? = nil,
        transactionDescription: String? = nil,
        customerPaymentReference: String? = nil,
        payeeContactInformation: Amazon.SellingPartner.SellerWallet.PayeeContactInformation? = nil,
        transferRateDetails: Amazon.SellingPartner.SellerWallet.TransferRatePreview? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.CreateHeaders, Amazon.SellingPartner.SellerWallet.CreateTransactionResponse>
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
