import Amazon_Selling_Partner_Seller_Wallet
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.SellerWallet Tests` {}

extension `Amazon.Selling Partner.SellerWallet Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("seller-wallet-api-model/sellerWallet_2024-03-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/accounts/{accountId}/balance"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/wallet/2024-03-01/accounts/{accountId}/balance 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.BalanceListing.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/accounts"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/wallet/2024-03-01/accounts 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.BankAccountListing.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/accounts/{accountId}"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/wallet/2024-03-01/accounts/{accountId} 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.BankAccount.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/transferPreview"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/wallet/2024-03-01/transferPreview 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.TransferRatePreview.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/transactions"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/wallet/2024-03-01/transactions 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.TransactionListing.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/transactions"]["post"]["responses"]["200"],
                at: "POST /finances/transfers/wallet/2024-03-01/transactions 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.CreateTransactionResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/finances/transfers/wallet/2024-03-01/transactions"]["post"]["responses"]["200"],
                at: "POST /finances/transfers/wallet/2024-03-01/transactions 200"
            ),
            as: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/transactions/{transactionId}"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/wallet/2024-03-01/transactions/{transactionId} 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.Transaction.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/transferSchedules"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/wallet/2024-03-01/transferSchedules 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.TransferScheduleListing.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/transferSchedules"]["post"]["responses"]["200"],
                at: "POST /finances/transfers/wallet/2024-03-01/transferSchedules 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.TransferSchedule.self
        )
        count += Example.holds(
            Example.requests(
                paths["/finances/transfers/wallet/2024-03-01/transferSchedules"]["post"]["responses"]["200"],
                at: "POST /finances/transfers/wallet/2024-03-01/transferSchedules 200"
            ),
            as: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/transferSchedules"]["put"]["responses"]["200"],
                at: "PUT /finances/transfers/wallet/2024-03-01/transferSchedules 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.TransferSchedule.self
        )
        count += Example.holds(
            Example.requests(
                paths["/finances/transfers/wallet/2024-03-01/transferSchedules"]["put"]["responses"]["200"],
                at: "PUT /finances/transfers/wallet/2024-03-01/transferSchedules 200"
            ),
            as: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/transferSchedules/{transferScheduleId}"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/wallet/2024-03-01/transferSchedules/{transferScheduleId} 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.TransferSchedule.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/wallet/2024-03-01/transferSchedules/{transferScheduleId}"]["delete"]["responses"]["200"],
                at: "DELETE /finances/transfers/wallet/2024-03-01/transferSchedules/{transferScheduleId} 200"
            ),
            as: Amazon.`Selling Partner`.SellerWallet.DeleteTransferSchedule.self
        )
        #expect(count == 15)
    }
}
