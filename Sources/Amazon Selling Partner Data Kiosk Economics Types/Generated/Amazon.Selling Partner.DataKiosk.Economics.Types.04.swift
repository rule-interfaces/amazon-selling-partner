public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum Analytics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Analytics> {
    public func economics<Value>(
        aggregateBy: Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsAggregation? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        includeComponentsForFeeTypes: [Amazon.`Selling Partner`.DataKiosk.Economics.FeeType?]? = nil,
        marketplaceIds: [String],
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Economics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Economics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Analytics, [Value?]?> {
        .init(
            "economics",
            [
                .init("aggregateBy", .named("EconomicsAggregation"), aggregateBy),
                .init("endDate", .required(.named("Date")), endDate),
                .init("includeComponentsForFeeTypes", .list(.named("FeeType")), includeComponentsForFeeTypes),
                .init("marketplaceIds", .required(.list(.required(.named("String")))), marketplaceIds),
                .init("startDate", .required(.named("Date")), startDate),
            ],
            choosing: choose(.init())
        ) {
            $0.optional.list.optional
        }
    }

    public func economicsPreview<Value>(
        aggregateBy: Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsPreviewAggregation? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        feeTypes: [Amazon.`Selling Partner`.DataKiosk.Economics.PreviewFeeType],
        marketplaceIds: [String],
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Economics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Economics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Analytics, [Value?]?> {
        .init(
            "economicsPreview",
            [
                .init("aggregateBy", .named("EconomicsPreviewAggregation"), aggregateBy),
                .init("endDate", .required(.named("Date")), endDate),
                .init("feeTypes", .required(.list(.required(.named("PreviewFeeType")))), feeTypes),
                .init("marketplaceIds", .required(.list(.required(.named("String")))), marketplaceIds),
                .init("startDate", .required(.named("Date")), startDate),
            ],
            choosing: choose(.init())
        ) {
            $0.optional.list.optional
        }
    }

    public func economicsSimulation<Value>(
        actionTypes: [Amazon.`Selling Partner`.DataKiosk.Economics.ActionType],
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        marketplaceId: String,
        products: [Amazon.`Selling Partner`.DataKiosk.Economics.Product],
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Economics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Economics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Economics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Analytics, [Value?]?> {
        .init(
            "economicsSimulation",
            [
                .init("actionTypes", .required(.list(.required(.named("ActionType")))), actionTypes),
                .init("endDate", .required(.named("Date")), endDate),
                .init("marketplaceId", .required(.named("String")), marketplaceId),
                .init("products", .required(.list(.required(.named("Product")))), products),
                .init("startDate", .required(.named("Date")), startDate),
            ],
            choosing: choose(.init())
        ) {
            $0.optional.list.optional
        }
    }
}
