import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2bProductOpportunitiesNotYetOnAmazon: Hashable, Sendable, JSON.Coded {
        public var recommendations: [Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesNotYetOnAmazon.Recommendations]

        public init(recommendations: [Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesNotYetOnAmazon.Recommendations]) {
            self.recommendations = recommendations
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesNotYetOnAmazon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommendations: Hashable, Sendable, JSON.Coded {
        @Named("itemName")
        public var itemName: String?
        public var brand: String?
        public var category: String?
        @Named("initialB2bBuyerIndustry")
        public var initialB2bBuyerIndustry: String?
        @Named("partNumber")
        public var partNumber: String?
        public var ean: String?
        public var upc: String?
        @Named("modelNumber")
        public var modelNumber: String?
        public var isbn: String?
        @Named("initialB2bBuyerRequestedDate")
        public var initialB2bBuyerRequestedDate: String?

        public init(
            itemName: String? = nil,
            brand: String? = nil,
            category: String? = nil,
            initialB2bBuyerIndustry: String? = nil,
            partNumber: String? = nil,
            ean: String? = nil,
            upc: String? = nil,
            modelNumber: String? = nil,
            isbn: String? = nil,
            initialB2bBuyerRequestedDate: String? = nil
        ) {
            self.itemName = itemName
            self.brand = brand
            self.category = category
            self.initialB2bBuyerIndustry = initialB2bBuyerIndustry
            self.partNumber = partNumber
            self.ean = ean
            self.upc = upc
            self.modelNumber = modelNumber
            self.isbn = isbn
            self.initialB2bBuyerRequestedDate = initialB2bBuyerRequestedDate
        }
    }
}
