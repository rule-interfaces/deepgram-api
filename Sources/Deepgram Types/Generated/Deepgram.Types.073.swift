public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageBreakdownV1ResponseResultsItems: Hashable, Sendable, JSON.Coded {
        public var hours: String
        public var totalHours: String
        public var agentHours: String
        public var tokensIn: Double
        public var tokensOut: Double
        public var ttsCharacters: Double
        public var requests: Double
        public var grouping: Deepgram.UsageBreakdownV1ResponseResultsItemsGrouping

        public init(
            hours: String,
            totalHours: String,
            agentHours: String,
            tokensIn: Double,
            tokensOut: Double,
            ttsCharacters: Double,
            requests: Double,
            grouping: Deepgram.UsageBreakdownV1ResponseResultsItemsGrouping
        ) {
            self.hours = hours
            self.totalHours = totalHours
            self.agentHours = agentHours
            self.tokensIn = tokensIn
            self.tokensOut = tokensOut
            self.ttsCharacters = ttsCharacters
            self.requests = requests
            self.grouping = grouping
        }
    }
}
