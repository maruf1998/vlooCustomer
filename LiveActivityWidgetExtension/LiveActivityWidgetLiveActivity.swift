import ActivityKit
import WidgetKit
import SwiftUI


struct LiveActivityWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: OrderAttributes.self) { context in
            // Lock Screen & Notification banner
            LiveActivityCardView(state: context.state)
                .activityBackgroundTint(.clear)
                .activitySystemActionForegroundColor(.primary)
        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded
                DynamicIslandExpandedRegion(.center) {
                    LiveActivityCardView(state: context.state, isDynamicIsland: true)
                }
            } compactLeading: {
                // Compact leading
                Image(systemName: "car.fill")
            } compactTrailing: {
                // Compact trailing shows %
                Text("\(percentage(for: context.state))%")
                    .font(.caption2)
            } minimal: {
                // Minimal shows a small dot with car
                Image(systemName: "car.fill")
            }
        }
    }
    
    private func percentage(for state: OrderAttributes.ContentState) -> Int {
        switch state.tripStatus {
        case .rideBooked: return 25
        case .aboutToPickup: return 50
        case .tripOnTheWay: return 75
        case .tripEnded: return 100
        }
    }
}

struct LiveActivityWidgetLiveActivity_Previews: PreviewProvider {
    static var previews: some View {
        LiveActivityCardView(state: .init(tripStatus: .tripOnTheWay, currentTripNumber: 1))
            .previewLayout(.sizeThatFits)
        
        LiveActivityCardView(state: .init(tripStatus: .tripOnTheWay, currentTripNumber: 1), isDynamicIsland: true)
            .previewLayout(.sizeThatFits)
            .background(.black)
    }
}
