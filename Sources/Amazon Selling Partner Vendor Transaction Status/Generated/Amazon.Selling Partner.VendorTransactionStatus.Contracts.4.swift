public import Amazon_Selling_Partner_Vendor_Transaction_Status_Types

extension Amazon.`Selling Partner`.VendorTransactionStatus.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerVendorTransactionStatusContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorTransactionStatus.Path {
    public var transactions: Amazon.`Selling Partner`.VendorTransactionStatus.Path.Transactions { .init(contract: contract) }
}
