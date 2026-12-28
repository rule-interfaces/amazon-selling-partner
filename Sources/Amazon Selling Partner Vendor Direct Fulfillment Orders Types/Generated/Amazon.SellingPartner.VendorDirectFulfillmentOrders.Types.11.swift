import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxItemDetails: Hashable, Sendable, JSON.Coded {
        @Named("taxLineItem")
        public var taxLineItem: [Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxDetails]?

        public init(taxLineItem: [Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxDetails]? = nil) {
            self.taxLineItem = taxLineItem
        }
    }
}
