import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var asin: String
        public var fnsku: String
        @Named("labelOwner")
        public var labelOwner: String
        public var msku: String
        @Named("prepInstructions")
        public var prepInstructions: [Amazon.`Selling Partner`.FulfillmentInbound.PrepInstruction]
        public var quantity: Int64
        public var expiration: String?
        @Named("manufacturingLotCode")
        public var manufacturingLotCode: String?

        public init(
            asin: String,
            fnsku: String,
            labelOwner: String,
            msku: String,
            prepInstructions: [Amazon.`Selling Partner`.FulfillmentInbound.PrepInstruction],
            quantity: Int64,
            expiration: String? = nil,
            manufacturingLotCode: String? = nil
        ) {
            self.asin = asin
            self.fnsku = fnsku
            self.labelOwner = labelOwner
            self.msku = msku
            self.prepInstructions = prepInstructions
            self.quantity = quantity
            self.expiration = expiration
            self.manufacturingLotCode = manufacturingLotCode
        }
    }
}
