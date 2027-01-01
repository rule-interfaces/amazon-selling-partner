public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions_V1_Types

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactionsV1.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentTransactionsV1Contracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactionsV1.Path {
    public var transactions: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactionsV1.Path.Transactions { .init(contract: contract) }
}
