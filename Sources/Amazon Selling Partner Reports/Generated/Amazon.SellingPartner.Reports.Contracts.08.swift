public import Amazon_Selling_Partner_Reports_Types

extension Amazon.SellingPartner.Reports.Path {
    public struct Documents: Sendable {
        package let contract: AmazonSellingPartnerReportsContracts.API
    }
}

extension Amazon.SellingPartner.Reports.Path {
    public var documents: Amazon.SellingPartner.Reports.Path.Documents { .init(contract: contract) }
}
