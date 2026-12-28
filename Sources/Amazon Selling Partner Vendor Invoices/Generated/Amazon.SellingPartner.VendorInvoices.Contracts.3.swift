public import Amazon_Selling_Partner_Vendor_Invoices_Types

extension Amazon.SellingPartner.VendorInvoices {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerVendorInvoicesContracts.API

        public init(_ api: AmazonSellingPartnerVendorInvoicesContracts.API) { contract = api }
    }
}
