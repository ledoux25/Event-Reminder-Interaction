//
//  DottedDivider.swift
//  EventReminderInteraction
//
//  Created by Sanguo Joseph Ledoux on 2/24/26.
//

import SwiftUI




struct DottedDivider: Shape, View {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: rect.width, y: 0))
        return path
    }
    
    var body: some View {
        DottedDivider()
            .stroke(style: StrokeStyle(lineWidth: 2.5, lineCap: .round, dash: [1,8]))
            .foregroundStyle(.stroke)
            .frame(height: 1)
            .padding(.vertical,4)
    }

}

#Preview {
    DottedDivider()
}
