public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions_Types

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Path {
    public var transactions: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Path.Transactions { .init(contract: contract) }
}
