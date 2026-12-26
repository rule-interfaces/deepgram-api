public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageV1ResponseResolution: Hashable, Sendable, JSON.Coded {
        public var units: String?
        public var amount: Double?

        public init(units: String? = nil, amount: Double? = nil) {
            self.units = units
            self.amount = amount
        }
    }
}
