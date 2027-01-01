import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScheduledPackagesResponse: Hashable, Sendable, JSON.Coded {
        @Named("scheduledPackages")
        public var scheduledPackages: [Amazon.`Selling Partner`.EasyShip.Package]?
        @Named("rejectedOrders")
        public var rejectedOrders: [Amazon.`Selling Partner`.EasyShip.RejectedOrder]?
        @Named("printableDocumentsUrl")
        public var printableDocumentsUrl: String?

        public init(
            scheduledPackages: [Amazon.`Selling Partner`.EasyShip.Package]? = nil,
            rejectedOrders: [Amazon.`Selling Partner`.EasyShip.RejectedOrder]? = nil,
            printableDocumentsUrl: String? = nil
        ) {
            self.scheduledPackages = scheduledPackages
            self.rejectedOrders = rejectedOrders
            self.printableDocumentsUrl = printableDocumentsUrl
        }
    }
}
