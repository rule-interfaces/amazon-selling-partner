public import Amazon_Selling_Partner_Seller_Wallet_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.SellerWallet.Path {
    public struct TransferSchedules: Sendable {
        package let contract: AmazonSellingPartnerSellerWalletContracts.API
    }
}

extension Amazon.SellingPartner.SellerWallet.Path {
    public var transferSchedules: Amazon.SellingPartner.SellerWallet.Path.TransferSchedules { .init(contract: contract) }
}

extension Amazon.SellingPartner.SellerWallet.Path.TransferSchedules {
    public func list(
        accountId: String,
        marketplaceId: String,
        nextPageToken: String? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.TransferScheduleListing {
        try await self.contract.transferSchedules.list(
            AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.ListQuery(accountId: accountId, marketplaceId: marketplaceId, nextPageToken: nextPageToken)
        ).body
    }

    public func create(
        marketplaceId: String,
        sourceAccountId: String,
        sourceCurrencyCode: String,
        destinationAccountId: String,
        destinationTransactionInstrument: Amazon.SellingPartner.SellerWallet.TransactionInstrumentDetails,
        transactionType: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransactionType,
        transferScheduleInformation: Amazon.SellingPartner.SellerWallet.TransferScheduleInformation,
        paymentPreference: Amazon.SellingPartner.SellerWallet.PaymentPreference,
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransferScheduleStatus? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.TransferSchedule {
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
        transactionDestinationAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount,
        transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransferScheduleStatus,
        transferScheduleInformation: Amazon.SellingPartner.SellerWallet.TransferScheduleInformation,
        transferScheduleFailures: [Amazon.SellingPartner.SellerWallet.TransferScheduleFailures],
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        transactionSourceAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount? = nil,
        paymentPreference: Amazon.SellingPartner.SellerWallet.PaymentPreference? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure) -> Amazon.SellingPartner.SellerWallet.TransferSchedule {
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
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.ListHeaders, Amazon.SellingPartner.SellerWallet.TransferScheduleListing>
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
        destinationTransactionInstrument: Amazon.SellingPartner.SellerWallet.TransactionInstrumentDetails,
        transactionType: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransactionType,
        transferScheduleInformation: Amazon.SellingPartner.SellerWallet.TransferScheduleInformation,
        paymentPreference: Amazon.SellingPartner.SellerWallet.PaymentPreference,
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransferScheduleStatus? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.CreateHeaders, Amazon.SellingPartner.SellerWallet.TransferSchedule>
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
        transactionDestinationAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount,
        transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransferScheduleStatus,
        transferScheduleInformation: Amazon.SellingPartner.SellerWallet.TransferScheduleInformation,
        transferScheduleFailures: [Amazon.SellingPartner.SellerWallet.TransferScheduleFailures],
        destAccountDigitalSignature: String,
        amountDigitalSignature: String,
        transactionSourceAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount? = nil,
        paymentPreference: Amazon.SellingPartner.SellerWallet.PaymentPreference? = nil
    ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.UpdateHeaders, Amazon.SellingPartner.SellerWallet.TransferSchedule>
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
