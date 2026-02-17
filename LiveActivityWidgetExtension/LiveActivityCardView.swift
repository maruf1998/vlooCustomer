import SwiftUI

/// The main card used for the Lock Screen and Expanded Dynamic Island.
struct LiveActivityCardView: View {
    let state: OrderAttributes.ContentState
    var isDynamicIsland: Bool = false
    
    private var percentage: Int {
        switch state.tripStatus {
        case .rideBooked: return 25
        case .aboutToPickup: return 50
        case .tripOnTheWay: return 75
        case .tripEnded: return 100
        }
    }
    
    private var currentStep: Int {
        switch state.tripStatus {
        case .rideBooked: return 1
        case .aboutToPickup: return 2
        case .tripOnTheWay: return 3
        case .tripEnded: return 4
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Title row
            HStack(alignment: .firstTextBaseline) {
                //                Text("vloo")
                //                    .font(.system(size: isDynamicIsland ? 15 : 18, weight: .bold, design: .rounded))
                if isDynamicIsland {
                    Image("vloo_logo")   // add a smaller or simplified logo asset for Dynamic Island
                        .resizable()
                        .scaledToFit()
                        .frame(height: 16)       // smaller height for island
                        .alignmentGuide(.firstTextBaseline) { d in d[.bottom] }
                } else {
                    Image("vloo_logo_Light")      // your full-size logo for Lock Screen
                        .resizable()
                        .scaledToFit()
                        .frame(height: 22)       // larger height for lock screen
                        .alignmentGuide(.firstTextBaseline) { d in d[.bottom] }
                }
                Spacer(minLength: 8)
                Text("• Premium Car Wash")
                    .font(.system(size: isDynamicIsland ? 15 : 18, weight: .semibold))
                Spacer(minLength: 8)
                Text("\(percentage)%")
                    .font(.system(size: isDynamicIsland ? 15 : 18, weight: .semibold))
            }
            
            TripStepperProgressView(currentStep: currentStep)
            
            Text(state.tripStatus.description)
                .font(.system(size: isDynamicIsland ? 12 : 14))
                .foregroundStyle(.secondary)
        }
        .padding(isDynamicIsland ? 10 : 16)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(.background)
                .shadow(color: .black.opacity(0.1), radius: isDynamicIsland ? 4 : 8, x: 0, y: 2)
        )
    }
}

#Preview("Card Light") {
    LiveActivityCardView(state: .init(tripStatus: .tripOnTheWay, currentTripNumber: 1))
    .padding()
}

#Preview("Card Island") {
    LiveActivityCardView(state: .init(tripStatus: .tripOnTheWay, currentTripNumber: 1), isDynamicIsland: true)
    .padding()
    .background(.black)
}
