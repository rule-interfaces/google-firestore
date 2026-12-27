import JSON
import JSON_Macros

extension Google.Firestore.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.Firestore.Failure.Explanation
    }
}
