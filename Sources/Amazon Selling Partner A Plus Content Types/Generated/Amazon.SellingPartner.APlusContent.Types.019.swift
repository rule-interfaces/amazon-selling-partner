import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentModule: Hashable, Sendable, JSON.Coded {
        @Named("contentModuleType")
        public var contentModuleType: Amazon.SellingPartner.APlusContent.ContentModule.ContentModuleType
        @Named("standardCompanyLogo")
        public var standardCompanyLogo: Amazon.SellingPartner.APlusContent.StandardCompanyLogoModule?
        @Named("standardComparisonTable")
        public var standardComparisonTable: Amazon.SellingPartner.APlusContent.StandardComparisonTableModule?
        @Named("standardFourImageText")
        public var standardFourImageText: Amazon.SellingPartner.APlusContent.StandardFourImageTextModule?
        @Named("standardFourImageTextQuadrant")
        public var standardFourImageTextQuadrant: Amazon.SellingPartner.APlusContent.StandardFourImageTextQuadrantModule?
        @Named("standardHeaderImageText")
        public var standardHeaderImageText: Amazon.SellingPartner.APlusContent.StandardHeaderImageTextModule?
        @Named("standardImageSidebar")
        public var standardImageSidebar: Amazon.SellingPartner.APlusContent.StandardImageSidebarModule?
        @Named("standardImageTextOverlay")
        public var standardImageTextOverlay: Amazon.SellingPartner.APlusContent.StandardImageTextOverlayModule?
        @Named("standardMultipleImageText")
        public var standardMultipleImageText: Amazon.SellingPartner.APlusContent.StandardMultipleImageTextModule?
        @Named("standardProductDescription")
        public var standardProductDescription: Amazon.SellingPartner.APlusContent.StandardProductDescriptionModule?
        @Named("standardSingleImageHighlights")
        public var standardSingleImageHighlights: Amazon.SellingPartner.APlusContent.StandardSingleImageHighlightsModule?
        @Named("standardSingleImageSpecsDetail")
        public var standardSingleImageSpecsDetail: Amazon.SellingPartner.APlusContent.StandardSingleImageSpecsDetailModule?
        @Named("standardSingleSideImage")
        public var standardSingleSideImage: Amazon.SellingPartner.APlusContent.StandardSingleSideImageModule?
        @Named("standardTechSpecs")
        public var standardTechSpecs: Amazon.SellingPartner.APlusContent.StandardTechSpecsModule?
        @Named("standardText")
        public var standardText: Amazon.SellingPartner.APlusContent.StandardTextModule?
        @Named("standardThreeImageText")
        public var standardThreeImageText: Amazon.SellingPartner.APlusContent.StandardThreeImageTextModule?
        @Named("premiumImageText")
        public var premiumImageText: Amazon.SellingPartner.APlusContent.PremiumImageTextModule?
        @Named("premiumText")
        public var premiumText: Amazon.SellingPartner.APlusContent.PremiumTextModule?
        @Named("premiumFullBackgroundText")
        public var premiumFullBackgroundText: Amazon.SellingPartner.APlusContent.PremiumFullBackgroundTextModule?
        @Named("premiumFullBackgroundImage")
        public var premiumFullBackgroundImage: Amazon.SellingPartner.APlusContent.PremiumFullBackgroundImageModule?
        @Named("premiumFourColumnImages")
        public var premiumFourColumnImages: Amazon.SellingPartner.APlusContent.PremiumFourColumnImagesModule?
        @Named("premiumDualImageText")
        public var premiumDualImageText: Amazon.SellingPartner.APlusContent.PremiumDualImageTextModule?
        @Named("premiumImageCarousel")
        public var premiumImageCarousel: Amazon.SellingPartner.APlusContent.PremiumImageCarouselModule?
        @Named("premiumNavigationCarousel")
        public var premiumNavigationCarousel: Amazon.SellingPartner.APlusContent.PremiumNavigationCarouselModule?
        @Named("premiumRegimenCarousel")
        public var premiumRegimenCarousel: Amazon.SellingPartner.APlusContent.PremiumRegimenCarouselModule?
        @Named("premiumThreeColumnComparison")
        public var premiumThreeColumnComparison: Amazon.SellingPartner.APlusContent.PremiumThreeColumnComparisonModule?
        @Named("premiumComparisonCarousel")
        public var premiumComparisonCarousel: Amazon.SellingPartner.APlusContent.PremiumComparisonCarouselModule?
        @Named("premiumComparisonScroller")
        public var premiumComparisonScroller: Amazon.SellingPartner.APlusContent.PremiumComparisonScrollerModule?
        @Named("premiumHotspotImage")
        public var premiumHotspotImage: Amazon.SellingPartner.APlusContent.PremiumHotspotImageModule?
        @Named("premiumHotspotImageText")
        public var premiumHotspotImageText: Amazon.SellingPartner.APlusContent.PremiumHotspotImageTextModule?
        @Named("premiumFaq")
        public var premiumFaq: Amazon.SellingPartner.APlusContent.PremiumFaqModule?
        @Named("premiumTechSpecs")
        public var premiumTechSpecs: Amazon.SellingPartner.APlusContent.PremiumTechSpecsModule?
        @Named("premiumVideoText")
        public var premiumVideoText: Amazon.SellingPartner.APlusContent.PremiumVideoTextModule?
        @Named("premiumHeroVideo")
        public var premiumHeroVideo: Amazon.SellingPartner.APlusContent.PremiumHeroVideoModule?
        @Named("premiumVideoImageCarousel")
        public var premiumVideoImageCarousel: Amazon.SellingPartner.APlusContent.PremiumVideoImageCarouselModule?
        @Named("brandStoryImageWithLogo")
        public var brandStoryImageWithLogo: Amazon.SellingPartner.APlusContent.BrandStoryImageWithLogoModule?
        @Named("brandStoryFourAsin")
        public var brandStoryFourAsin: Amazon.SellingPartner.APlusContent.BrandStoryFourAsinModule?
        @Named("brandStoryMediaAsset")
        public var brandStoryMediaAsset: Amazon.SellingPartner.APlusContent.BrandStoryMediaAssetModule?
        @Named("brandStoryAbout")
        public var brandStoryAbout: Amazon.SellingPartner.APlusContent.BrandStoryAboutModule?
        @Named("brandStoryQuestions")
        public var brandStoryQuestions: Amazon.SellingPartner.APlusContent.BrandStoryQuestionsModule?

        @inline(never)
        public init(
            contentModuleType: Amazon.SellingPartner.APlusContent.ContentModule.ContentModuleType,
            standardCompanyLogo: Amazon.SellingPartner.APlusContent.StandardCompanyLogoModule? = nil,
            standardComparisonTable: Amazon.SellingPartner.APlusContent.StandardComparisonTableModule? = nil,
            standardFourImageText: Amazon.SellingPartner.APlusContent.StandardFourImageTextModule? = nil,
            standardFourImageTextQuadrant: Amazon.SellingPartner.APlusContent.StandardFourImageTextQuadrantModule? = nil,
            standardHeaderImageText: Amazon.SellingPartner.APlusContent.StandardHeaderImageTextModule? = nil,
            standardImageSidebar: Amazon.SellingPartner.APlusContent.StandardImageSidebarModule? = nil,
            standardImageTextOverlay: Amazon.SellingPartner.APlusContent.StandardImageTextOverlayModule? = nil,
            standardMultipleImageText: Amazon.SellingPartner.APlusContent.StandardMultipleImageTextModule? = nil,
            standardProductDescription: Amazon.SellingPartner.APlusContent.StandardProductDescriptionModule? = nil,
            standardSingleImageHighlights: Amazon.SellingPartner.APlusContent.StandardSingleImageHighlightsModule? = nil,
            standardSingleImageSpecsDetail: Amazon.SellingPartner.APlusContent.StandardSingleImageSpecsDetailModule? = nil,
            standardSingleSideImage: Amazon.SellingPartner.APlusContent.StandardSingleSideImageModule? = nil,
            standardTechSpecs: Amazon.SellingPartner.APlusContent.StandardTechSpecsModule? = nil,
            standardText: Amazon.SellingPartner.APlusContent.StandardTextModule? = nil,
            standardThreeImageText: Amazon.SellingPartner.APlusContent.StandardThreeImageTextModule? = nil,
            premiumImageText: Amazon.SellingPartner.APlusContent.PremiumImageTextModule? = nil,
            premiumText: Amazon.SellingPartner.APlusContent.PremiumTextModule? = nil,
            premiumFullBackgroundText: Amazon.SellingPartner.APlusContent.PremiumFullBackgroundTextModule? = nil,
            premiumFullBackgroundImage: Amazon.SellingPartner.APlusContent.PremiumFullBackgroundImageModule? = nil,
            premiumFourColumnImages: Amazon.SellingPartner.APlusContent.PremiumFourColumnImagesModule? = nil,
            premiumDualImageText: Amazon.SellingPartner.APlusContent.PremiumDualImageTextModule? = nil,
            premiumImageCarousel: Amazon.SellingPartner.APlusContent.PremiumImageCarouselModule? = nil,
            premiumNavigationCarousel: Amazon.SellingPartner.APlusContent.PremiumNavigationCarouselModule? = nil,
            premiumRegimenCarousel: Amazon.SellingPartner.APlusContent.PremiumRegimenCarouselModule? = nil,
            premiumThreeColumnComparison: Amazon.SellingPartner.APlusContent.PremiumThreeColumnComparisonModule? = nil,
            premiumComparisonCarousel: Amazon.SellingPartner.APlusContent.PremiumComparisonCarouselModule? = nil,
            premiumComparisonScroller: Amazon.SellingPartner.APlusContent.PremiumComparisonScrollerModule? = nil,
            premiumHotspotImage: Amazon.SellingPartner.APlusContent.PremiumHotspotImageModule? = nil,
            premiumHotspotImageText: Amazon.SellingPartner.APlusContent.PremiumHotspotImageTextModule? = nil,
            premiumFaq: Amazon.SellingPartner.APlusContent.PremiumFaqModule? = nil,
            premiumTechSpecs: Amazon.SellingPartner.APlusContent.PremiumTechSpecsModule? = nil,
            premiumVideoText: Amazon.SellingPartner.APlusContent.PremiumVideoTextModule? = nil,
            premiumHeroVideo: Amazon.SellingPartner.APlusContent.PremiumHeroVideoModule? = nil,
            premiumVideoImageCarousel: Amazon.SellingPartner.APlusContent.PremiumVideoImageCarouselModule? = nil,
            brandStoryImageWithLogo: Amazon.SellingPartner.APlusContent.BrandStoryImageWithLogoModule? = nil,
            brandStoryFourAsin: Amazon.SellingPartner.APlusContent.BrandStoryFourAsinModule? = nil,
            brandStoryMediaAsset: Amazon.SellingPartner.APlusContent.BrandStoryMediaAssetModule? = nil,
            brandStoryAbout: Amazon.SellingPartner.APlusContent.BrandStoryAboutModule? = nil,
            brandStoryQuestions: Amazon.SellingPartner.APlusContent.BrandStoryQuestionsModule? = nil
        ) {
            self.contentModuleType = contentModuleType
            self.standardCompanyLogo = standardCompanyLogo
            self.standardComparisonTable = standardComparisonTable
            self.standardFourImageText = standardFourImageText
            self.standardFourImageTextQuadrant = standardFourImageTextQuadrant
            self.standardHeaderImageText = standardHeaderImageText
            self.standardImageSidebar = standardImageSidebar
            self.standardImageTextOverlay = standardImageTextOverlay
            self.standardMultipleImageText = standardMultipleImageText
            self.standardProductDescription = standardProductDescription
            self.standardSingleImageHighlights = standardSingleImageHighlights
            self.standardSingleImageSpecsDetail = standardSingleImageSpecsDetail
            self.standardSingleSideImage = standardSingleSideImage
            self.standardTechSpecs = standardTechSpecs
            self.standardText = standardText
            self.standardThreeImageText = standardThreeImageText
            self.premiumImageText = premiumImageText
            self.premiumText = premiumText
            self.premiumFullBackgroundText = premiumFullBackgroundText
            self.premiumFullBackgroundImage = premiumFullBackgroundImage
            self.premiumFourColumnImages = premiumFourColumnImages
            self.premiumDualImageText = premiumDualImageText
            self.premiumImageCarousel = premiumImageCarousel
            self.premiumNavigationCarousel = premiumNavigationCarousel
            self.premiumRegimenCarousel = premiumRegimenCarousel
            self.premiumThreeColumnComparison = premiumThreeColumnComparison
            self.premiumComparisonCarousel = premiumComparisonCarousel
            self.premiumComparisonScroller = premiumComparisonScroller
            self.premiumHotspotImage = premiumHotspotImage
            self.premiumHotspotImageText = premiumHotspotImageText
            self.premiumFaq = premiumFaq
            self.premiumTechSpecs = premiumTechSpecs
            self.premiumVideoText = premiumVideoText
            self.premiumHeroVideo = premiumHeroVideo
            self.premiumVideoImageCarousel = premiumVideoImageCarousel
            self.brandStoryImageWithLogo = brandStoryImageWithLogo
            self.brandStoryFourAsin = brandStoryFourAsin
            self.brandStoryMediaAsset = brandStoryMediaAsset
            self.brandStoryAbout = brandStoryAbout
            self.brandStoryQuestions = brandStoryQuestions
        }
    }
}

extension Amazon.SellingPartner.APlusContent.ContentModule.ContentModuleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD_COMPANY_LOGO": .standardCompanyLogo
            case "STANDARD_COMPARISON_TABLE": .standardComparisonTable
            case "STANDARD_FOUR_IMAGE_TEXT": .standardFourImageText
            case "STANDARD_FOUR_IMAGE_TEXT_QUADRANT": .standardFourImageTextQuadrant
            case "STANDARD_HEADER_IMAGE_TEXT": .standardHeaderImageText
            case "STANDARD_IMAGE_SIDEBAR": .standardImageSidebar
            case "STANDARD_IMAGE_TEXT_OVERLAY": .standardImageTextOverlay
            case "STANDARD_MULTIPLE_IMAGE_TEXT": .standardMultipleImageText
            case "STANDARD_PRODUCT_DESCRIPTION": .standardProductDescription
            case "STANDARD_SINGLE_IMAGE_HIGHLIGHTS": .standardSingleImageHighlights
            case "STANDARD_SINGLE_IMAGE_SPECS_DETAIL": .standardSingleImageSpecsDetail
            case "STANDARD_SINGLE_SIDE_IMAGE": .standardSingleSideImage
            case "STANDARD_TECH_SPECS": .standardTechSpecs
            case "STANDARD_TEXT": .standardText
            case "STANDARD_THREE_IMAGE_TEXT": .standardThreeImageText
            case "PREMIUM_IMAGE_TEXT": .premiumImageText
            case "PREMIUM_TEXT": .premiumText
            case "PREMIUM_FULL_BACKGROUND_TEXT": .premiumFullBackgroundText
            case "PREMIUM_FULL_BACKGROUND_IMAGE": .premiumFullBackgroundImage
            case "PREMIUM_FOUR_COLUMN_IMAGES": .premiumFourColumnImages
            case "PREMIUM_DUAL_IMAGE_TEXT": .premiumDualImageText
            case "PREMIUM_IMAGE_CAROUSEL": .premiumImageCarousel
            case "PREMIUM_NAVIGATION_CAROUSEL": .premiumNavigationCarousel
            case "PREMIUM_REGIMEN_CAROUSEL": .premiumRegimenCarousel
            case "PREMIUM_THREE_COLUMN_COMPARISON": .premiumThreeColumnComparison
            case "PREMIUM_COMPARISON_CAROUSEL": .premiumComparisonCarousel
            case "PREMIUM_COMPARISON_SCROLLER": .premiumComparisonScroller
            case "PREMIUM_HOTSPOT_IMAGE": .premiumHotspotImage
            case "PREMIUM_HOTSPOT_IMAGE_TEXT": .premiumHotspotImageText
            case "PREMIUM_FAQ": .premiumFaq
            case "PREMIUM_TECH_SPECS": .premiumTechSpecs
            case "PREMIUM_VIDEO_TEXT": .premiumVideoText
            case "PREMIUM_HERO_VIDEO": .premiumHeroVideo
            case "PREMIUM_VIDEO_IMAGE_CAROUSEL": .premiumVideoImageCarousel
            case "BRAND_STORY_IMAGE_WITH_LOGO": .brandStoryImageWithLogo
            case "BRAND_STORY_FOUR_ASIN": .brandStoryFourAsin
            case "BRAND_STORY_MEDIA_ASSET": .brandStoryMediaAsset
            case "BRAND_STORY_ABOUT": .brandStoryAbout
            case "BRAND_STORY_QUESTIONS": .brandStoryQuestions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standardCompanyLogo: "STANDARD_COMPANY_LOGO"
        case .standardComparisonTable: "STANDARD_COMPARISON_TABLE"
        case .standardFourImageText: "STANDARD_FOUR_IMAGE_TEXT"
        case .standardFourImageTextQuadrant: "STANDARD_FOUR_IMAGE_TEXT_QUADRANT"
        case .standardHeaderImageText: "STANDARD_HEADER_IMAGE_TEXT"
        case .standardImageSidebar: "STANDARD_IMAGE_SIDEBAR"
        case .standardImageTextOverlay: "STANDARD_IMAGE_TEXT_OVERLAY"
        case .standardMultipleImageText: "STANDARD_MULTIPLE_IMAGE_TEXT"
        case .standardProductDescription: "STANDARD_PRODUCT_DESCRIPTION"
        case .standardSingleImageHighlights: "STANDARD_SINGLE_IMAGE_HIGHLIGHTS"
        case .standardSingleImageSpecsDetail: "STANDARD_SINGLE_IMAGE_SPECS_DETAIL"
        case .standardSingleSideImage: "STANDARD_SINGLE_SIDE_IMAGE"
        case .standardTechSpecs: "STANDARD_TECH_SPECS"
        case .standardText: "STANDARD_TEXT"
        case .standardThreeImageText: "STANDARD_THREE_IMAGE_TEXT"
        case .premiumImageText: "PREMIUM_IMAGE_TEXT"
        case .premiumText: "PREMIUM_TEXT"
        case .premiumFullBackgroundText: "PREMIUM_FULL_BACKGROUND_TEXT"
        case .premiumFullBackgroundImage: "PREMIUM_FULL_BACKGROUND_IMAGE"
        case .premiumFourColumnImages: "PREMIUM_FOUR_COLUMN_IMAGES"
        case .premiumDualImageText: "PREMIUM_DUAL_IMAGE_TEXT"
        case .premiumImageCarousel: "PREMIUM_IMAGE_CAROUSEL"
        case .premiumNavigationCarousel: "PREMIUM_NAVIGATION_CAROUSEL"
        case .premiumRegimenCarousel: "PREMIUM_REGIMEN_CAROUSEL"
        case .premiumThreeColumnComparison: "PREMIUM_THREE_COLUMN_COMPARISON"
        case .premiumComparisonCarousel: "PREMIUM_COMPARISON_CAROUSEL"
        case .premiumComparisonScroller: "PREMIUM_COMPARISON_SCROLLER"
        case .premiumHotspotImage: "PREMIUM_HOTSPOT_IMAGE"
        case .premiumHotspotImageText: "PREMIUM_HOTSPOT_IMAGE_TEXT"
        case .premiumFaq: "PREMIUM_FAQ"
        case .premiumTechSpecs: "PREMIUM_TECH_SPECS"
        case .premiumVideoText: "PREMIUM_VIDEO_TEXT"
        case .premiumHeroVideo: "PREMIUM_HERO_VIDEO"
        case .premiumVideoImageCarousel: "PREMIUM_VIDEO_IMAGE_CAROUSEL"
        case .brandStoryImageWithLogo: "BRAND_STORY_IMAGE_WITH_LOGO"
        case .brandStoryFourAsin: "BRAND_STORY_FOUR_ASIN"
        case .brandStoryMediaAsset: "BRAND_STORY_MEDIA_ASSET"
        case .brandStoryAbout: "BRAND_STORY_ABOUT"
        case .brandStoryQuestions: "BRAND_STORY_QUESTIONS"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.APlusContent.ContentModule {
    public enum ContentModuleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standardCompanyLogo
        case standardComparisonTable
        case standardFourImageText
        case standardFourImageTextQuadrant
        case standardHeaderImageText
        case standardImageSidebar
        case standardImageTextOverlay
        case standardMultipleImageText
        case standardProductDescription
        case standardSingleImageHighlights
        case standardSingleImageSpecsDetail
        case standardSingleSideImage
        case standardTechSpecs
        case standardText
        case standardThreeImageText
        case premiumImageText
        case premiumText
        case premiumFullBackgroundText
        case premiumFullBackgroundImage
        case premiumFourColumnImages
        case premiumDualImageText
        case premiumImageCarousel
        case premiumNavigationCarousel
        case premiumRegimenCarousel
        case premiumThreeColumnComparison
        case premiumComparisonCarousel
        case premiumComparisonScroller
        case premiumHotspotImage
        case premiumHotspotImageText
        case premiumFaq
        case premiumTechSpecs
        case premiumVideoText
        case premiumHeroVideo
        case premiumVideoImageCarousel
        case brandStoryImageWithLogo
        case brandStoryFourAsin
        case brandStoryMediaAsset
        case brandStoryAbout
        case brandStoryQuestions
        case other(String)
    }
}
