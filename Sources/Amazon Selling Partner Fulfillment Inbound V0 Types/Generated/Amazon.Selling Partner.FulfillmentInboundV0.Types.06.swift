import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPrepInstructionsResult: Hashable, Sendable, JSON.Coded {
        @Named("SKUPrepInstructionsList")
        public var skuPrepInstructionsList: [Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions]?
        @Named("InvalidSKUList")
        public var invalidSkuList: [Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidSKU]?
        @Named("ASINPrepInstructionsList")
        public var asinPrepInstructionsList: [Amazon.`Selling Partner`.FulfillmentInboundV0.ASINPrepInstructions]?
        @Named("InvalidASINList")
        public var invalidAsinList: [Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidASIN]?

        public init(
            skuPrepInstructionsList: [Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions]? = nil,
            invalidSkuList: [Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidSKU]? = nil,
            asinPrepInstructionsList: [Amazon.`Selling Partner`.FulfillmentInboundV0.ASINPrepInstructions]? = nil,
            invalidAsinList: [Amazon.`Selling Partner`.FulfillmentInboundV0.InvalidASIN]? = nil
        ) {
            self.skuPrepInstructionsList = skuPrepInstructionsList
            self.invalidSkuList = invalidSkuList
            self.asinPrepInstructionsList = asinPrepInstructionsList
            self.invalidAsinList = invalidAsinList
        }
    }
}
