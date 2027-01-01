import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxItemDetails: Hashable, Sendable, JSON.Coded {
        @Named("taxLineItem")
        public var taxLineItem: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.TaxDetails]?

        public init(taxLineItem: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.TaxDetails]? = nil) {
            self.taxLineItem = taxLineItem
        }
    }
}
