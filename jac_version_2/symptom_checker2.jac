obj SymptomChecker {
    has symptom: str;

    def start;
    def get_advice(symptom: str) -> str;
}

# Implementation
impl SymptomChecker.start {
    print("Welcome to the AI Symptom Checker!");
    self.symptom = input("Enter your symptom (fever, cough, headache): ");
    print(f"Advice: {self.get_advice(self.symptom)}");
}

impl SymptomChecker.get_advice(symptom: str) -> str {
    if symptom == "fever" { return "Drink fluids, rest, and monitor temperature. See a doctor if it persists."; }
    elif symptom == "cough" { return "Stay hydrated and avoid irritants. Seek medical help if severe."; }
    elif symptom == "headache" { return "Rest in a quiet room. Consider over-the-counter pain relievers."; }
    else { return "Sorry, no advice for this symptom. Consult a doctor."; }
}

with entry {
    checker = SymptomChecker();
    checker.start();
}
