public import Amazon_Selling_Partner_Data_Kiosk_Types

extension Amazon.SellingPartner.DataKiosk.Path {
    public struct Documents: Sendable {
        package let contract: AmazonSellingPartnerDataKioskContracts.API
    }
}

extension Amazon.SellingPartner.DataKiosk.Path {
    public var documents: Amazon.SellingPartner.DataKiosk.Path.Documents { .init(contract: contract) }
}
