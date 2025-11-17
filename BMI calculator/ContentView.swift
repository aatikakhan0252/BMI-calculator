import SwiftUI

struct ContentView: View {
    @State var age: String = ""
    @State var height: String = ""
    @State var weight: String = ""
    @State var isFemale: Bool = true
    @State var heightUnit: String = "cm"
    @State var weightUnit: String = "kg"
    @State private var animatedBMI: Double = 0.0
    @State private var isKeyboardVisible = false
    
    // Refresh function
    func refreshInputs() {
        age = ""
        height = ""
        weight = ""
        animatedBMI = 0.0
        hideKeyboard()
    }
    
    // Hide keyboard function
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
    
    // Computed property - calculates BMI automatically
    var bmi: Double {
        guard let heightValue = Double(height),
              let weightValue = Double(weight),
              heightValue > 0,
              weightValue > 0 else {
            return 0.0
        }
        
        // Convert height to meters
        var heightInMeters: Double
        if heightUnit == "cm" {
            heightInMeters = heightValue / 100
        } else {
            // ft to meters (1 foot = 0.3048 meters)
            heightInMeters = heightValue * 0.3048
        }
        
        // Convert weight to kg
        var weightInKg: Double
        if weightUnit == "kg" {
            weightInKg = weightValue
        } else {
            // lbs to kg
            weightInKg = weightValue * 0.453592
        }
        
        // Calculate BMI
        let calculatedBMI = weightInKg / (heightInMeters * heightInMeters)
        
        return calculatedBMI
    }
    
    // Computed property - determines category and color
    var bmiCategory: String {
        if animatedBMI == 0.0 {
            return "Enter your details"
        } else if animatedBMI < 16.0 {
            return "Very Severely Underweight"
        } else if animatedBMI < 17.0 {
            return "Severely Underweight"
        } else if animatedBMI < 18.5 {
            return "Underweight"
        } else if animatedBMI < 25.0 {
            return "Normal"
        } else if animatedBMI < 30.0 {
            return "Overweight"
        } else if animatedBMI < 35.0 {
            return "Obese Class I"
        } else if animatedBMI < 40.0 {
            return "Obese Class II"
        } else {
            return "Obese Class III"
        }
    }
    
    // Computed property - determines category color
    var bmiCategoryColor: Color {
        if animatedBMI == 0.0 {
            return .gray
        } else if animatedBMI < 18.5 {
            return .green
        } else if animatedBMI < 25.0 {
            return .yellow
        } else if animatedBMI < 30.0 {
            return .orange
        } else {
            return .red
        }
    }
    
    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    HStack {
                        Button(action: {}) {
                            Image(systemName: "gearshape.fill")
                                .font(.title2)
                        }
                        .padding()
                        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                        
                        Spacer()
                        
                        Text("BMI Calculator")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        // Replace the back button with refresh button
                        RefreshButtonView(action: refreshInputs)
                    }
                    .padding(.horizontal, 5)
                    
                    // Input Section
                    VStack(spacing: 15) {
                        HStack(spacing: 15) {
                            TextField("Age", text: $age)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.numberPad)
                                .shadow(color: .black.opacity(0.05), radius: 1, x: 0, y: 1)
                                .submitLabel(.done)
                            
                            HStack {
                                TextField("Height", text: $height)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.decimalPad)
                                    .shadow(color: .black.opacity(0.05), radius: 1, x: 0, y: 1)
                                    .submitLabel(.done)
                                
                                Menu {
                                    Button("cm") { heightUnit = "cm" }
                                    Button("ft") { heightUnit = "ft" }
                                } label: {
                                    HStack(spacing: 2) {
                                        Text(heightUnit)
                                            .foregroundColor(.blue)
                                        Image(systemName: "chevron.down")
                                            .font(.caption)
                                            .foregroundColor(.blue)
                                    }
                                }
                                .shadow(color: .black.opacity(0.1), radius: 1, x: 0, y: 1)
                            }
                        }
                        
                        HStack(spacing: 15) {
                            Picker("Gender", selection: $isFemale) {
                                Image(systemName: "figure.stand").tag(false)
                                Image(systemName: "figure.stand.dress").tag(true)
                            }
                            .pickerStyle(.segmented)
                            .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                            
                            HStack {
                                TextField("Weight", text: $weight)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.decimalPad)
                                    .shadow(color: .black.opacity(0.05), radius: 1, x: 0, y: 1)
                                    .submitLabel(.done)
                                
                                Menu {
                                    Button("kg") { weightUnit = "kg" }
                                    Button("lbs") { weightUnit = "lbs" }
                                } label: {
                                    HStack(spacing: 2) {
                                        Text(weightUnit)
                                            .foregroundColor(.blue)
                                        Image(systemName: "chevron.down")
                                            .font(.caption)
                                            .foregroundColor(.blue)
                                    }
                                }
                                .shadow(color: .black.opacity(0.1), radius: 1, x: 0, y: 1)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    
                    // Use the BMIGaugeView component
                    BMIGaugeView(
                        bmiValue: animatedBMI,
                        category: bmiCategory,
                        categoryColor: bmiCategoryColor
                    )
                    .id("gauge") // For scrolling to
                    
                    Spacer()
                    
                    // Information Sections
                    VStack(spacing: 15) {
                        // Healthy Weight Range - Conditionally shown with animation
                        if let heightValue = Double(height), heightValue > 0 {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Healthy Weight Range")
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.primary)
                                
                                let heightInMeters = heightUnit == "cm" ? heightValue / 100 : heightValue * 0.3048
                                let minWeight = 18.5 * (heightInMeters * heightInMeters)
                                let maxWeight = 24.9 * (heightInMeters * heightInMeters)
                                
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Minimum")
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                        
                                        if weightUnit == "kg" {
                                            Text("\(minWeight, specifier: "%.1f") kg")
                                                .font(.title3)
                                                .fontWeight(.bold)
                                                .foregroundColor(.green)
                                        } else {
                                            let minWeightLbs = minWeight * 2.20462
                                            Text("\(minWeightLbs, specifier: "%.1f") lbs")
                                                .font(.title3)
                                                .fontWeight(.bold)
                                                .foregroundColor(.green)
                                        }
                                    }
                                    
                                    Spacer()
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Maximum")
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                        
                                        if weightUnit == "kg" {
                                            Text("\(maxWeight, specifier: "%.1f") kg")
                                                .font(.title3)
                                                .fontWeight(.bold)
                                                .foregroundColor(.green)
                                        } else {
                                            let maxWeightLbs = maxWeight * 2.20462
                                            Text("\(maxWeightLbs, specifier: "%.1f") lbs")
                                                .font(.title3)
                                                .fontWeight(.bold)
                                                .foregroundColor(.green)
                                        }
                                    }
                                }
                            }
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.green.opacity(0.1))
                                    .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                            )
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                        }
                        
                        // BMI Categories
                        VStack(alignment: .leading, spacing: 12) {
                            Text("BMI Categories")
                                .font(.headline)
                                .fontWeight(.semibold)
                                .foregroundColor(.primary)
                            
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Circle().fill(Color.green).frame(width: 10, height: 10)
                                    Text("Underweight").fontWeight(.medium)
                                    Spacer()
                                    Text("< 18.5").foregroundColor(.secondary)
                                }
                                
                                HStack {
                                    Circle().fill(Color.yellow).frame(width: 10, height: 10)
                                    Text("Normal").fontWeight(.medium)
                                    Spacer()
                                    Text("18.5 - 24.9").foregroundColor(.secondary)
                                }
                                
                                HStack {
                                    Circle().fill(Color.orange).frame(width: 10, height: 10)
                                    Text("Overweight").fontWeight(.medium)
                                    Spacer()
                                    Text("25.0 - 29.9").foregroundColor(.secondary)
                                }
                                
                                HStack {
                                    Circle().fill(Color.red).frame(width: 10, height: 10)
                                    Text("Obese").fontWeight(.medium)
                                    Spacer()
                                    Text("≥ 30.0").foregroundColor(.secondary)
                                }
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.gray.opacity(0.1))
                                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                    .animation(.spring(response: 0.6, dampingFraction: 0.8), value: height)
                }
            }
            .scrollDismissesKeyboard(.immediately) // Auto-dismiss keyboard when scrolling
            .onTapGesture {
                hideKeyboard() // Hide keyboard when tapping outside
            }
        }
        .onChange(of: bmi) { oldValue, newValue in
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6)) {
                animatedBMI = newValue
            }
        }
    }
}

#Preview {
    ContentView()
}
