public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1WeeklyRecurrence: Hashable, Sendable, JSON.Coded {
        public var day: Google.Firestore.GoogleFirestoreAdminV1WeeklyRecurrence.Day?

        public init(day: Google.Firestore.GoogleFirestoreAdminV1WeeklyRecurrence.Day? = nil) {
            self.day = day
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1WeeklyRecurrence.Day {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY_OF_WEEK_UNSPECIFIED": .dayOfWeekUnspecified
            case "MONDAY": .monday
            case "TUESDAY": .tuesday
            case "WEDNESDAY": .wednesday
            case "THURSDAY": .thursday
            case "FRIDAY": .friday
            case "SATURDAY": .saturday
            case "SUNDAY": .sunday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dayOfWeekUnspecified: "DAY_OF_WEEK_UNSPECIFIED"
        case .monday: "MONDAY"
        case .tuesday: "TUESDAY"
        case .wednesday: "WEDNESDAY"
        case .thursday: "THURSDAY"
        case .friday: "FRIDAY"
        case .saturday: "SATURDAY"
        case .sunday: "SUNDAY"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1WeeklyRecurrence {
    public enum Day: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dayOfWeekUnspecified
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case sunday
        case other(String)
    }
}
