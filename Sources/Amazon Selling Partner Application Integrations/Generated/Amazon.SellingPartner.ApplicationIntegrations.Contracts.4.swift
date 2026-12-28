public import Amazon_Selling_Partner_Application_Integrations_Types

extension Amazon.SellingPartner.ApplicationIntegrations {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerApplicationIntegrationsContracts.API

        public init(_ api: AmazonSellingPartnerApplicationIntegrationsContracts.API) { contract = api }
    }
}
