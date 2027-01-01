public import Amazon_Selling_Partner_Data_Kiosk_Types

extension Amazon.`Selling Partner`.DataKiosk.Path {
    public struct Documents: Sendable {
        package let contract: AmazonSellingPartnerDataKioskContracts.API
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Path {
    public var documents: Amazon.`Selling Partner`.DataKiosk.Path.Documents { .init(contract: contract) }
}
