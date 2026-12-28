import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedMediaInput: Hashable, Sendable, JSON.Coded {
        @Named("associationType")
        public var associationType: String
        public var title: String
        public var media: Amazon.SellingPartner.APlusContent.MediaInput

        public init(associationType: String, title: String, media: Amazon.SellingPartner.APlusContent.MediaInput) {
            self.associationType = associationType
            self.title = title
            self.media = media
        }
    }
}
