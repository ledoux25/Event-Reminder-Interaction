//
//  CardHeader.swift
//  EventReminderInteraction
//
//  Created by Sanguo Joseph Ledoux on 2/24/26.
//

import SwiftUI

struct CardHeader: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, ) {
                Text("Pay Bills")
                    .font(.title3.bold())
                Text("August 17, 2025")
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.secondary)
                
            }
            Spacer()
            Image(systemName: "pencil")
                .font(.title2)
                .fontWeight(.black)
                .foregroundStyle(.secondaryText)
                .padding(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.gray)
                )
        }
    }
}

#Preview {
    CardHeader()
}
