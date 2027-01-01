public import Amazon_Selling_Partner_Action_Plans_Types

extension Amazon.`Selling Partner`.ActionPlans {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerActionPlansContracts.API

        public init(_ api: AmazonSellingPartnerActionPlansContracts.API) { contract = api }
    }
}
