walker SymptomChecker {
    has symptom: str;

    can start with `root entry;
    can provide_advice with symptom entry;
}

node symptom_node {
    has symptom: str;
}

impl SymptomChecker.start {
    print("Welcome to the AI Symptom Checker!");
    self.symptom = input("Enter your symptom (fever, cough, headache): ");
    visit [-->] provide_advice;
}

impl SymptomChecker.provide_advice(symptom: str) {
    if symptom == "fever" { print("Drink fluids, rest, and monitor temperature. See a doctor if it persists."); }
    elif symptom == "cough" { print("Stay hydrated and avoid irritants. Seek medical help if severe."); }
    elif symptom == "headache" { print("Rest in a quiet room. Consider over-the-counter pain relievers."); }
    else { print("Sorry, no advice for this symptom. Consult a doctor."); }

    disengage;  # stop the walker
}

with entry {
    root spawn SymptomChecker();
}
