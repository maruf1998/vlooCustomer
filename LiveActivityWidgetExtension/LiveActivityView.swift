//
//  LiveActivityView.swift
//  LiveActivityWidgetExtension
//
//  Created by Balaji Anandan on 13/04/24.
//

import SwiftUI
import WidgetKit

struct LiveActivityView: View {
    let state: OrderAttributes.ContentState
    var isDynamicIslandView: Bool = false
    
    var body: some View {
        VStack(spacing: isDynamicIslandView ? 6 : 12) {
            
            // Title
            Text("🚘 Car Wash in Progress")
                .font(.system(size: isDynamicIslandView ? 14 : 18, weight: .bold))
                .foregroundColor(.white)
            
            // Progress bar with moving car
            TripProgressiveBarView(
                currentStatusValue: Int(state.tripStatus.rawValue),
                totalStatusCount: TripStatus.allCases.count
            )
            .frame(height: isDynamicIslandView ? 22 : 26)
            .padding(.horizontal, isDynamicIslandView ? 8 : 20)
            
            // Current status text
            Text(state.tripStatus.description)
                .font(.system(size: isDynamicIslandView ? 13 : 16, weight: .medium))
                .foregroundColor(.white.opacity(0.9))
        }
        .frame(maxWidth: .infinity)
        .padding(isDynamicIslandView ? 8 : 12)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [.blue, .cyan]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(isDynamicIslandView ? 0 : 16)
        .shadow(color: isDynamicIslandView ? .clear : Color.black.opacity(0.2),
                radius: 6, x: 0, y: 3)
    }
}

// MARK: - PREVIEW
struct LiveActivityView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            OrderAttributes.preview
                .previewContext(.init(tripStatus: .rideBooked), viewKind: .content)
                .previewDisplayName("Lock Screen")
            
            OrderAttributes.preview
                .previewContext(.init(tripStatus: .aboutToPickup), viewKind: .dynamicIsland(.expanded))
                .previewDisplayName("Dynamic Island View")
        }
    }
}
