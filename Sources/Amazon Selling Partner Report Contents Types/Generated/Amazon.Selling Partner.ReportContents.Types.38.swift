public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorForecastingForecastByAsin: Hashable, Sendable, JSON.Coded {
        @Named("forecastGenerationDate")
        public var forecastGenerationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var asin: String
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("meanForecastUnits")
        public var meanForecastUnits: JSON.Decimal
        @Named("p70ForecastUnits")
        public var p70ForecastUnits: JSON.Decimal
        @Named("p80ForecastUnits")
        public var p80ForecastUnits: JSON.Decimal
        @Named("p90ForecastUnits")
        public var p90ForecastUnits: JSON.Decimal

        public init(
            forecastGenerationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            asin: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            meanForecastUnits: JSON.Decimal,
            p70ForecastUnits: JSON.Decimal,
            p80ForecastUnits: JSON.Decimal,
            p90ForecastUnits: JSON.Decimal
        ) {
            self.forecastGenerationDate = forecastGenerationDate
            self.asin = asin
            self.startDate = startDate
            self.endDate = endDate
            self.meanForecastUnits = meanForecastUnits
            self.p70ForecastUnits = p70ForecastUnits
            self.p80ForecastUnits = p80ForecastUnits
            self.p90ForecastUnits = p90ForecastUnits
        }
    }
}
