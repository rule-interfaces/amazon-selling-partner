public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public struct TransferSchedules: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
    }
}

extension Amazon.`Selling Partner`.SellerWallet.Path {
    public var transferSchedules: Amazon.`Selling Partner`.SellerWallet.Path.TransferSchedules { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.SellerWallet.Path.TransferSchedules {
    public func list(
        accountId: String,
        marketplaceId: String,
        nextPageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.TransferScheduleListing {
        try await self.contract.transferSchedules.list(
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        ).body
    }

    public func create(
        marketplaceId: String,
        sourceAccountId: String,
        sourceCurrencyCode: String,
        destinationAccountId: String,
        destinationTransactionInstrument: Amazon.`Selling Partner`.SellerWallet.TransactionInstrumentDetails,
        transactionType: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransactionType,
        transferScheduleInformation: Amazon.`Selling Partner`.SellerWallet.TransferScheduleInformation,
        paymentPreference: Amazon.`Selling Partner`.SellerWallet.PaymentPreference,
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransferScheduleStatus? = nil
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.TransferSchedule {
        try await self.contract.transferSchedules.create(
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateHeaders(
                destAccountDigitalSignature: destAccountDigitalSignature,
                amountDigitalSignature: amountDigitalSignature
            ),
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create(
                sourceAccountId: sourceAccountId,
                sourceCurrencyCode: sourceCurrencyCode,
                destinationAccountId: destinationAccountId,
                destinationTransactionInstrument: destinationTransactionInstrument,
                transactionType: transactionType,
                transferScheduleInformation: transferScheduleInformation,
                paymentPreference: paymentPreference,
                transferScheduleStatus: transferScheduleStatus
            )
        ).body
    }

    public func update(
        marketplaceId: String,
        transferScheduleId: String,
        transactionType: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransactionType,
        transactionDestinationAccount: Amazon.`Selling Partner`.SellerWallet.TransactionAccount,
        transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransferScheduleStatus,
        transferScheduleInformation: Amazon.`Selling Partner`.SellerWallet.TransferScheduleInformation,
        transferScheduleFailures: [Amazon.`Selling Partner`.SellerWallet.TransferScheduleFailures],
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        transactionSourceAccount: Amazon.`Selling Partner`.SellerWallet.TransactionAccount? = nil,
        paymentPreference: Amazon.`Selling Partner`.SellerWallet.PaymentPreference? = nil
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure) -> Amazon.`Selling Partner`.SellerWallet.TransferSchedule {
        try await self.contract.transferSchedules.update(
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateHeaders(
                destAccountDigitalSignature: destAccountDigitalSignature,
                amountDigitalSignature: amountDigitalSignature
            ),
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update(
                transferScheduleId: transferScheduleId,
                transactionType: transactionType,
                transactionDestinationAccount: transactionDestinationAccount,
                transferScheduleStatus: transferScheduleStatus,
                transferScheduleInformation: transferScheduleInformation,
                transferScheduleFailures: transferScheduleFailures,
                transactionSourceAccount: transactionSourceAccount,
                paymentPreference: paymentPreference
            )
        ).body
    }

    public func listReply(
        accountId: String,
        marketplaceId: String,
        nextPageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.ListHeaders, Amazon.`Selling Partner`.SellerWallet.TransferScheduleListing>
    {
        try await self.contract.transferSchedules.list(
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        )
    }

    public func createReply(
        marketplaceId: String,
        sourceAccountId: String,
        sourceCurrencyCode: String,
        destinationAccountId: String,
        destinationTransactionInstrument: Amazon.`Selling Partner`.SellerWallet.TransactionInstrumentDetails,
        transactionType: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransactionType,
        transferScheduleInformation: Amazon.`Selling Partner`.SellerWallet.TransferScheduleInformation,
        paymentPreference: Amazon.`Selling Partner`.SellerWallet.PaymentPreference,
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransferScheduleStatus? = nil
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.CreateHeaders, Amazon.`Selling Partner`.SellerWallet.TransferSchedule>
    {
        try await self.contract.transferSchedules.create(
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateHeaders(
                destAccountDigitalSignature: destAccountDigitalSignature,
                amountDigitalSignature: amountDigitalSignature
            ),
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create(
                sourceAccountId: sourceAccountId,
                sourceCurrencyCode: sourceCurrencyCode,
                destinationAccountId: destinationAccountId,
                destinationTransactionInstrument: destinationTransactionInstrument,
                transactionType: transactionType,
                transferScheduleInformation: transferScheduleInformation,
                paymentPreference: paymentPreference,
                transferScheduleStatus: transferScheduleStatus
            )
        )
    }

    public func updateReply(
        marketplaceId: String,
        transferScheduleId: String,
        transactionType: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransactionType,
        transactionDestinationAccount: Amazon.`Selling Partner`.SellerWallet.TransactionAccount,
        transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransferScheduleStatus,
        transferScheduleInformation: Amazon.`Selling Partner`.SellerWallet.TransferScheduleInformation,
        transferScheduleFailures: [Amazon.`Selling Partner`.SellerWallet.TransferScheduleFailures],
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        transactionSourceAccount: Amazon.`Selling Partner`.SellerWallet.TransactionAccount? = nil,
        paymentPreference: Amazon.`Selling Partner`.SellerWallet.PaymentPreference? = nil
    ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.UpdateHeaders, Amazon.`Selling Partner`.SellerWallet.TransferSchedule>
    {
        try await self.contract.transferSchedules.update(
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateHeaders(
                destAccountDigitalSignature: destAccountDigitalSignature,
                amountDigitalSignature: amountDigitalSignature
            ),
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update(
                transferScheduleId: transferScheduleId,
                transactionType: transactionType,
                transactionDestinationAccount: transactionDestinationAccount,
                transferScheduleStatus: transferScheduleStatus,
                transferScheduleInformation: transferScheduleInformation,
                transferScheduleFailures: transferScheduleFailures,
                transactionSourceAccount: transactionSourceAccount,
                paymentPreference: paymentPreference
            )
        )
    }
}
