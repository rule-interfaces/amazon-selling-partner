import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndUserDataEndUserData: Hashable, Sendable, JSON.Coded {
        @Named("fullName")
        public var fullName: String
        @Named("mailingAddress")
        public var mailingAddress: Amazon.`Selling Partner`.ReportContents.EndUserDataEndUserData.MailingAddress
        @Named("primaryEmail")
        public var primaryEmail: String
        @Named("asinMetrics")
        public var asinMetrics: [Amazon.`Selling Partner`.ReportContents.EndUserDataAsinMetrics]

        public init(
            fullName: String,
            mailingAddress: Amazon.`Selling Partner`.ReportContents.EndUserDataEndUserData.MailingAddress,
            primaryEmail: String,
            asinMetrics: [Amazon.`Selling Partner`.ReportContents.EndUserDataAsinMetrics]
        ) {
            self.fullName = fullName
            self.mailingAddress = mailingAddress
            self.primaryEmail = primaryEmail
            self.asinMetrics = asinMetrics
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.EndUserDataEndUserData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailingAddress: Hashable, Sendable, JSON.Coded {
        @Named("addressLine1")
        public var addressLine1: String?
        @Named("addressLine2")
        public var addressLine2: String?
        @Named("addressLine3")
        public var addressLine3: String?
        public var city: String?
        @Named("stateOrRegion")
        public var stateOrRegion: String?
        @Named("districtOrCounty")
        public var districtOrCounty: String?
        @Named("postalCode")
        public var postalCode: String?
        @Named("countryCode")
        public var countryCode: String?

        public init(
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            city: String? = nil,
            stateOrRegion: String? = nil,
            districtOrCounty: String? = nil,
            postalCode: String? = nil,
            countryCode: String? = nil
        ) {
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.city = city
            self.stateOrRegion = stateOrRegion
            self.districtOrCounty = districtOrCounty
            self.postalCode = postalCode
            self.countryCode = countryCode
        }
    }
}
