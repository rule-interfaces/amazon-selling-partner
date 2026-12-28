public import Amazon_Selling_Partner_Vendor_Transaction_Status_Types

extension Amazon.SellingPartner.VendorTransactionStatus.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerVendorTransactionStatusContracts.API
    }
}

extension Amazon.SellingPartner.VendorTransactionStatus.Path {
    public var transactions: Amazon.SellingPartner.VendorTransactionStatus.Path.Transactions { .init(contract: contract) }
}
