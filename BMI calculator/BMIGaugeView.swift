import SwiftUI

struct BMIGaugeView: View {
    let bmiValue: Double
    let category: String
    let categoryColor: Color
    
    // Computed property to handle the gauge value safely
    private var gaugeValue: Double {
        if bmiValue == 0.0 {
            return 0.0 // Show empty gauge when no data
        } else {
            return min(max(bmiValue, 16.0), 40.0) // Clamp between 16-40
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Gauge(value: max(bmiValue, 16.0), in: 16.0...40.0) {}
                currentValueLabel: {}
                    .gaugeStyle(.accessoryCircular)
                    .tint(Gradient(colors: [.green, .yellow, .orange, .red]))
                    .scaleEffect(3.0)
                    .padding(40)
                    .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4) // Added depth
                
                VStack(spacing: 8) {
                    Text("BMI")
                        .font(.system(size: 26, weight: .semibold))
                        .foregroundColor(.secondary)
                    
                    Text("\(bmiValue, specifier: "%.1f")")
                        .font(.system(size: 42, weight: .bold))
                        .foregroundColor(.primary)
                }
            }
            .frame(height: 240)
            .padding(25)
            
            Text(category)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(categoryColor)
                .multilineTextAlignment(.center)
                .padding(.top, -65)
        }
    }
}

#Preview {
    BMIGaugeView(
        bmiValue: 22.5,
        category: "Normal",
        categoryColor: .yellow
    )
}
