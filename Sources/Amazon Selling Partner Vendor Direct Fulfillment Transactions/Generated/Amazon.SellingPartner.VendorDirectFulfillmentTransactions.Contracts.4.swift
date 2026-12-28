public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions_Types

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Path {
    public var transactions: Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Path.Transactions { .init(contract: contract) }
}
