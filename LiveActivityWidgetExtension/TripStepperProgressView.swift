import SwiftUI

/// A Vloo-style stepper progress with three completed checkmarks and a car as the last step.
struct TripStepperProgressView: View {
    /// 0...3 (index of the active step). Steps < currentStep are completed.
    let currentStep: Int
    
    private let totalSteps = 4
    private let lineHeight: CGFloat = 2
    
    var body: some View {
        HStack(spacing: 12) {
            ForEach(0..<totalSteps, id: \.self) { index in
                HStack(spacing: 12) {
                    stepCircle(for: index)
                        .frame(width: 28, height: 28)
                    
                    if index < totalSteps - 1 {
                        Rectangle()
                            .fill(index < currentStep ? activeColor : inactiveColor)
                            .frame(height: lineHeight)
                            .frame(maxWidth: .infinity)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
    
    // MARK: - Pieces
    
    @ViewBuilder
    private func stepCircle(for index: Int) -> some View {
        let completed = index < currentStep
        
        ZStack {
            if completed {
                // Completed step: filled circle with white checkmark
                Circle().fill(activeColor)
                Image(systemName: "checkmark")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.white)
            } else {
                // Incomplete step: white circle with teal stroke + custom icon
                Circle().fill(Color.white)
                Circle().strokeBorder(activeColor, lineWidth: 2)
                customIcon(for: index)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                    .foregroundColor(activeColor)
            }
        }
    }
    
    private func customIcon(for index: Int) -> Image {
        switch index {
        case 1: return Image("icon_carwash")
        case 2: return Image("icon_brush")
        case 3: return Image("icon_car")
        default: return Image(systemName: "checkmark") // not used (index 0 completed icon)
        }
    }
    
    // MARK: - Style
    private var activeColor: Color { Color(.sRGB, red: 0/255, green: 92/255, blue: 102/255, opacity: 1) } // teal-ish
    private var inactiveColor: Color { activeColor.opacity(0.25) }
}

#Preview("Stepper Demo") {
    VStack(spacing: 24) {
        TripStepperProgressView(currentStep: 1)
        TripStepperProgressView(currentStep: 2)
        TripStepperProgressView(currentStep: 3)
        TripStepperProgressView(currentStep: 4)
    }.padding()
}