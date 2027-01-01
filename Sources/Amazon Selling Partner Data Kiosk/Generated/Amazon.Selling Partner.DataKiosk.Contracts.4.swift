public import Amazon_Selling_Partner_Data_Kiosk_Types

extension Amazon.`Selling Partner`.DataKiosk {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerDataKioskContracts.API

        public init(_ api: AmazonSellingPartnerDataKioskContracts.API) { contract = api }
    }
}
