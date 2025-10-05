import from byllm.llm { Model };

glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

def get_advice_ai(symptom: str) -> str by llm();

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
    self.symptom = input("Enter your symptom: ");
    visit [-->] provide_advice;
}

impl SymptomChecker.provide_advice(symptom: str) {
    advice = get_advice_ai(symptom);
    print(f"AI Advice: {advice}");
    disengage;
}

with entry {
    root spawn SymptomChecker();
}
