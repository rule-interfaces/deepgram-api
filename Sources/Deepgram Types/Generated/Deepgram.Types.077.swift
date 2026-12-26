public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBreakdownV1ResponseResultsItems: Hashable, Sendable, JSON.Coded {
        public var dollars: String
        public var grouping: Deepgram.BillingBreakdownV1ResponseResultsItemsGrouping

        public init(dollars: String, grouping: Deepgram.BillingBreakdownV1ResponseResultsItemsGrouping) {
            self.dollars = dollars
            self.grouping = grouping
        }
    }
}
