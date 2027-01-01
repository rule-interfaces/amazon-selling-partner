public import Amazon_Selling_Partner_Fulfillment_Inbound_V0_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_Decimal

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func get(
                shipmentId: String,
                _ query: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentInboundV0.GetLabelsResponse>
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fba/inbound/v0/shipments"
        \.shipmentId
        "labels"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInboundV0.GetLabelsResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInboundV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInboundV0.GetLabelsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInboundV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("PageType")
        public var pageType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.PageType
        @Named("LabelType")
        public var labelType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.LabelType
        @Named("NumberOfPackages")
        public var numberOfPackages: Int64?
        @Named("PackageLabelsToPrint")
        public var packageLabelsToPrint: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>?
        @Named("NumberOfPallets")
        public var numberOfPallets: Int64?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("PageStartIndex")
        public var pageStartIndex: Int64?

        public init(
            pageType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.PageType,
            labelType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.LabelType,
            numberOfPackages: Int64? = nil,
            packageLabelsToPrint: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil,
            numberOfPallets: Int64? = nil,
            pageSize: Int64? = nil,
            pageStartIndex: Int64? = nil
        ) {
            self.pageType = pageType
            self.labelType = labelType
            self.numberOfPackages = numberOfPackages
            self.packageLabelsToPrint = packageLabelsToPrint
            self.numberOfPallets = numberOfPallets
            self.pageSize = pageSize
            self.pageStartIndex = pageStartIndex
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.PageType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.LabelType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery {
    public enum PageType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case packageLabelLetter2 = "PackageLabel_Letter_2"
        case packageLabelLetter4 = "PackageLabel_Letter_4"
        case packageLabelLetter6 = "PackageLabel_Letter_6"
        case packageLabelLetter6CarrierLeft = "PackageLabel_Letter_6_CarrierLeft"
        case packageLabelA42 = "PackageLabel_A4_2"
        case packageLabelA44 = "PackageLabel_A4_4"
        case packageLabelPlainPaper = "PackageLabel_Plain_Paper"
        case packageLabelPlainPaperCarrierBottom = "PackageLabel_Plain_Paper_CarrierBottom"
        case packageLabelThermal = "PackageLabel_Thermal"
        case packageLabelThermalUnified = "PackageLabel_Thermal_Unified"
        case packageLabelThermalNonPcp = "PackageLabel_Thermal_NonPCP"
        case packageLabelThermalNoCarrierRotation = "PackageLabel_Thermal_No_Carrier_Rotation"
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery {
    public enum LabelType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case barcode2D = "BARCODE_2D"
        case unique = "UNIQUE"
        case pallet = "PALLET"
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
