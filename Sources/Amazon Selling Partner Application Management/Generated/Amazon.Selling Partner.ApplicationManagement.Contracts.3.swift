public import Amazon_Selling_Partner_Application_Management_Types

extension Amazon.`Selling Partner`.ApplicationManagement {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerApplicationManagementContracts.API

        public init(_ api: AmazonSellingPartnerApplicationManagementContracts.API) { contract = api }
    }
}
