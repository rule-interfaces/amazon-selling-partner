import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardCompanyLogoModule: Hashable, Sendable, JSON.Coded {
        @Named("companyLogo")
        public var companyLogo: Amazon.SellingPartner.APlusContent.ImageComponent

        public init(companyLogo: Amazon.SellingPartner.APlusContent.ImageComponent) {
            self.companyLogo = companyLogo
        }
    }
}
