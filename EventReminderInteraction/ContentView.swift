//
//  ContentView.swift
//  EventReminderInteraction
//
//  Created by Sanguo Joseph Ledoux on 2/22/26.
//

import SwiftUI

struct ContentView: View {
    @State private var reminders = [ReminderSection()]
    @State private var isEditing = true
    @State private var shakeTrigger: CGFloat = 0
    var isEnough : Bool { reminders.count >= 3 }
    var body: some View {
        VStack {
            CardHeader()
            DottedDivider()
                ForEach(reminders) { reminder in
                    ReminderSection(
                        onDelete:{
                            reminders.removeAll{reminder.id == $0.id}
                        }
                    )
                   
                }

                Button {
                        withAnimation(.bouncy) {
                            if (isEnough) {
                                shakeTrigger += 1
                            } else {
                                reminders.append(ReminderSection())
                            }
                            
                        }
                    
                }label: {
                    HStack{
                        Image(systemName: "plus")
                        Text("Add Reminder")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                }
                .foregroundStyle(Color.primaryText)
                .fontWeight(.semibold)
                .background(Color.background)
                .clipShape(.rect(cornerRadius: 16))
                .padding(.bottom)
                .background(Color.white)
                .zIndex(1)

                .modifier(ShakeEffect(animatableData: shakeTrigger))
                
            }
        .padding(.top)
        .padding(.horizontal)
        .overlay(RoundedRectangle(cornerRadius: 28).stroke(.stroke))
        .padding(.horizontal, 24)
        .clipped()
    }
}



#Preview {
    ContentView()
}
