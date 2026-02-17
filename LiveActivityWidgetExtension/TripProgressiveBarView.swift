//
//  TripProgressiveBarView.swift
//  LiveActivityWidgetExtension
//
//  Created by Balaji Anandan on 17/04/24.
//


import SwiftUI

struct TripProgressiveBarView: View {
    let currentStatusValue: Int
    let totalStatusCount: Int
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<totalStatusCount, id: \.self) { index in
                HStack(spacing: 0) {
                    // Step circle
                    ZStack {
                        Circle()
                            .fill(index <= currentStatusValue ? Color.white : Color.white.opacity(0.3))
                            .frame(width: 28, height: 28)
                        
                        Image(systemName: iconForStep(index))
                            .resizable()
                            .scaledToFit()
                            .frame(width: 14, height: 14)
                            .foregroundColor(index <= currentStatusValue ? .blue : .white)
                    }
                    
                    // Line (except after last step)
                    if index < totalStatusCount - 1 {
                        Rectangle()
                            .fill(index < currentStatusValue ? Color.white : Color.white.opacity(0.3))
                            .frame(height: 3)
                            .frame(maxWidth: .infinity)
                    }
                }
            }
        }
        .animation(.easeInOut(duration: 0.3), value: currentStatusValue)
    }
    
    // Assign icons for each stage
    func iconForStep(_ index: Int) -> String {
        switch index {
        case 0: return "checkmark.circle.fill"   // Booking accepted
        case 1: return "figure.walk.circle.fill" // On the way / pickup
        case 2: return "sparkles"                // Washing
        case 3: return "car.fill"                // Completed
        default: return "circle"
        }
    }
}


// MARK: - PREVIEW
struct TripProgressiveBarView_Previews: PreviewProvider {
    static var previews: some View {
        OrderAttributes.preview
            .previewContext(.init(tripStatus: .aboutToPickup), viewKind: .content)
    }
}
