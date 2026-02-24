//
//  ReminderSection.swift
//  EventReminderInteraction
//
//  Created by Sanguo Joseph Ledoux on 2/23/26.
//

import SwiftUI





struct ReminderSection: View, Identifiable {
    let id = UUID()
    @State private var value = 05
    @State private var typeIsNotification = true
    @State private var attempts = 0
    @State private var currentIndex = 0
    let timezones = ["minutes","hours","days"]
    var onDelete : () -> Void = {}
    
    var body: some View {
        VStack {
            HStack{
                if typeIsNotification{
                    Image(systemName:  "bell.fill" )
                        .transition(.blurReplace)
                        .foregroundStyle(Color.secondaryText)
                }else{
                    Image(systemName:  "envelope.fill")
                        .transition(.blurReplace)
                        .foregroundStyle(Color.secondaryText)
                }
                Text(typeIsNotification ? "Notification" : "Email")
                    .foregroundStyle(Color.primaryText)
                
                    .fontWeight(.semibold)
                Spacer()
                Image(systemName: "chevron.up.chevron.down")
                    .fontWeight(.semibold)
                    .foregroundStyle(.iconGray)
                
            }
            .contentShape(Rectangle())
            .contentTransition(.numericText())
            .onTapGesture {
                withAnimation{
                    typeIsNotification.toggle()
                }
            }
            .padding(12)
            .overlay(
                Capsule().stroke(.stroke)
            )
            
            HStack{
                HStack{
                    IconButton(iconImage: "minus")
                        .onTapGesture {
                            withAnimation{
                                if value == 1 {
                                    attempts += 1
                                }else {
                                    value -= 1
                                }
                                
                            }
                        }
                    Text(String(format:"%02d", value))
                        .fontWeight(.semibold)
                        .frame(width: 23)
                        .contentTransition(.numericText())
                    IconButton(iconImage: "plus")
                        .onTapGesture {
                            withAnimation{
                                withAnimation{
                                    if value == 99 {
                                        attempts += 1
                                    }else {
                                        value += 1
                                    }
                                    
                                }
                            }
                        }
                }
                .padding(4)
                .overlay(Capsule().stroke(Color.stroke))
                .modifier(ShakeEffect(animatableData: CGFloat(attempts)))
                HStack{
                    Text(timezones[currentIndex])
                        .contentTransition(.numericText())
                    Spacer()
                    Image(systemName: "chevron.up.chevron.down")
                        .foregroundStyle(.iconGray)
                }
                .contentShape(Rectangle())
                .fontWeight(.semibold)
                .frame(maxHeight:45)
                .padding(.horizontal)
                .overlay(Capsule().stroke(.stroke))
                .onTapGesture {
                    withAnimation{
                        currentIndex = (currentIndex + 1) % timezones.count
                    }
                }
                
                Image(systemName: "xmark")
                    .foregroundStyle(.secondaryText)
                    .fontWeight(.semibold)
                    .padding(14)
                    .overlay(Circle().stroke(.stroke))
                    .onTapGesture {
                        withAnimation(.bouncy){
                            onDelete()
                            
                        }
                    }
            }.padding(.vertical,2)
            DottedDivider()
        }
        .transition(.asymmetric(insertion: .push(from: .bottom).combined(with: .opacity), removal: .move(edge: .bottom).combined(with: .opacity)))
        
        }
        

}


struct IconButton : View{
    var iconImage : String
    var body: some View{
        Image(systemName: iconImage)
            .fontWeight(.semibold)
            .foregroundStyle(Color.secondaryText)
            .frame(width: 12, height: 12)
            .padding(12)
            .background(Color.background)
            .clipShape(.circle)
    }
}

#Preview {
    ReminderSection()
}
