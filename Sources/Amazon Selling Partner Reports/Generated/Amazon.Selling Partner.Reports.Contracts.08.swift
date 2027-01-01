public import Amazon_Selling_Partner_Reports_Types

extension Amazon.`Selling Partner`.Reports.Path {
    public struct Documents: Sendable {
        package let contract: AmazonSellingPartnerReportsContracts.API
    }
}

extension Amazon.`Selling Partner`.Reports.Path {
    public var documents: Amazon.`Selling Partner`.Reports.Path.Documents { .init(contract: contract) }
}
