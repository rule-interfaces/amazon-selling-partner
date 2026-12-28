import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPrepInstructionsResult: Hashable, Sendable, JSON.Coded {
        @Named("SKUPrepInstructionsList")
        public var skuPrepInstructionsList: [Amazon.SellingPartner.FulfillmentInboundV0.SKUPrepInstructions]?
        @Named("InvalidSKUList")
        public var invalidSkuList: [Amazon.SellingPartner.FulfillmentInboundV0.InvalidSKU]?
        @Named("ASINPrepInstructionsList")
        public var asinPrepInstructionsList: [Amazon.SellingPartner.FulfillmentInboundV0.ASINPrepInstructions]?
        @Named("InvalidASINList")
        public var invalidAsinList: [Amazon.SellingPartner.FulfillmentInboundV0.InvalidASIN]?

        public init(
            skuPrepInstructionsList: [Amazon.SellingPartner.FulfillmentInboundV0.SKUPrepInstructions]? = nil,
            invalidSkuList: [Amazon.SellingPartner.FulfillmentInboundV0.InvalidSKU]? = nil,
            asinPrepInstructionsList: [Amazon.SellingPartner.FulfillmentInboundV0.ASINPrepInstructions]? = nil,
            invalidAsinList: [Amazon.SellingPartner.FulfillmentInboundV0.InvalidASIN]? = nil
        ) {
            self.skuPrepInstructionsList = skuPrepInstructionsList
            self.invalidSkuList = invalidSkuList
            self.asinPrepInstructionsList = asinPrepInstructionsList
            self.invalidAsinList = invalidAsinList
        }
    }
}
