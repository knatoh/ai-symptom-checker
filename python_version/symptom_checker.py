"""AI Symptom Checker - Python Prototype"""

def get_advice(symptom):
    advice_map = {
        "fever": "Drink fluids, rest, and monitor temperature. See a doctor if it persists.",
        "cough": "Stay hydrated and try to avoid irritants. Seek medical help if severe.",
        "headache": "Rest in a quiet room. Consider over-the-counter pain relievers.",
    }
    return advice_map.get(symptom.lower(), "Sorry, no advice for this symptom. Consult a doctor.")

def main():
    print("Welcome to the AI Symptom Checker!")
    symptom = input("Enter your symptom (fever, cough, headache): ")
    advice = get_advice(symptom)
    print(f"Advice: {advice}")

if __name__ == "__main__":
    main()
