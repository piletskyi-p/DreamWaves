//
//  ContentView.swift
//  DreamWaves
//
//  Created by Pavel Piletskiy on 28.04.2025.
//

import SwiftUI

struct GrowingButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(minWidth: 50, minHeight: 50)
            //.background(.blue)
            .background(Color(
                red: 168.0 / 255.0,
                green: 156.0 / 255.0,
                blue: 206.0 / 255.0
            ))
            .foregroundStyle(.white)
            //.clipShape(Capsule())
            .cornerRadius(14)
            .scaleEffect(configuration.isPressed ? 1.2 : 1)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
    }
}

struct NavigationButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .font(.custom("Arial Rounded MT Bold", size: 20))
            .frame(minWidth: 160, minHeight: 50)
            .background(Color(
                red: 168.0 / 255.0,
                green: 156.0 / 255.0,
                blue: 206.0 / 255.0
            ))
            .foregroundStyle(.white)
            .cornerRadius(14)
            .scaleEffect(configuration.isPressed ? 1.2 : 1)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
    }
}


extension Color {
    static let textColor = Color(
        red: 58.0 / 255.0,
        green: 58.0 / 255.0,
        blue: 58.0 / 255.0
    )
}

enum EmotionType {
    case happy
    case normal
    case sleepy
}

struct ContentView: View {
    @State private var goBedTime: Date = {
        var components = DateComponents()
        components.hour = 23
        return Calendar.current.date(from: components) ?? Date()
    }()
    @State private var wakeUpTime: Date = {
        var components = DateComponents()
        components.hour = 7
        return Calendar.current.date(from: components) ?? Date()
    }()
    @State private var timeRanges: [(time: Date, emotionType: EmotionType)] = []
    @State private var isResultView = false
    @State private var isWakeUpSelected = false

    let formatter: DateFormatter = {
        let f = DateFormatter()
        f.timeStyle = .short
        return f
    }()
    
    var body: some View {
        //ScrollView {
        
       // ScrollView {
            //VStack {
                ZStack {
                    LinearGradient(
                        colors: [
                            Color(        red: 21.0 / 255.0,
                                          green: 23.0 / 255.0,
                                          blue: 153.0 / 255.0),
                            Color(        red: 102.0 / 255.0,
                                          green: 37.0 / 255.0,
                                          blue: 149.0 / 255.0)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .ignoresSafeArea()
                    
                    
                    //Color.blue.opacity(0.8)
                    //  .ignoresSafeArea()
                    
                    VStack {
                        Text("Dream Waves")
                            .font(.custom("Arial Rounded MT Bold", size: 40))
                        //.font(.custom("Hiragino Maru Gothic PnoN", size: 40))
                            .padding(.top, 10)
                            .padding(.bottom, 20)
                            .foregroundColor(.white)
                        
                        
                        ZStack {
                            if isResultView {
                                VStack() {
                                    if isWakeUpSelected {
                                        HStack {
                                            
                                            Text(wakeUpTime.formatted(date: .omitted, time: .shortened))
                                                .font(.custom("Arial Rounded MT Bold", size: 42))
                                                .foregroundColor(.white)
                                            Image(systemName: "clock")
                                                .font(.system(size: 30))
                                                .foregroundColor(.white)
                                            
                                        }.padding(.bottom, 20)
                                        
                                        
                                        
                                        Text("You should go to bed at...")
                                            .font(.custom("Arial Rounded MT Bold", size: 25))
                                            .foregroundColor(.white)
                                        
                                    }
                                    else {
                                        
                                        HStack {
                                            
                                            Text(goBedTime.formatted(date: .omitted, time: .shortened))
                                                .font(.custom("Arial Rounded MT Bold", size: 42))
                                                .foregroundColor(.white)
                                            Image(systemName: "clock")
                                                .font(.system(size: 30))
                                                .foregroundColor(.white)
                                            
                                        }.padding(.bottom, 20)
                                        
                                        Text("You should wake up at..")
                                            .font(.custom("Arial Rounded MT Bold", size: 25))
                                            .foregroundColor(.white)
                                    }
                                    
                                    
                                    
                                    ForEach(Array(timeRanges.enumerated()), id: \.offset) { index, item in
                                        Text("\(formatTime(item.time)) \(getEmotionSmile(emotionType:item.emotionType))")
                                            .font(.custom("Arial Rounded MT Bold", size: 25))
                                            .padding(.top, 5)
                                            .foregroundColor(.white)
                                    }
                                    
                                    Text("Calculation")
                                        .font(.custom("Arial Rounded MT Bold", size: 22))
                                        .foregroundColor(.white)
                                        .padding(1)
                                        .padding(.top, 30)
                                        .underline()
                                    Text("On average, you drift off in about 15 minutes, and each full sleep cycle lasts roughly 90 minutes.")
                                        .font(.custom("Arial Rounded MT Bold", size: 22))
                                        .foregroundColor(.white)
                                    
                                    
                                    Spacer()
                                    
                                    Button("Back") {
                                        isResultView = false
                                    }
                                    .buttonStyle(NavigationButton())
                                    .padding(.top, 20)
                                }
                                .font(.system(size: 18))
                                .multilineTextAlignment(.center)
                                .transition(.opacity)
                                
                            }
                            else {
                                VStack(spacing: 16) {
                                    Text("Dream Waves helps you wake up during your lightest sleep phase, making mornings easier and more refreshing.")
                                        .font(.custom("Arial Rounded MT Bold", size: 25))
                                        .foregroundColor(.white)
                                        .padding(10)
                                        .multilineTextAlignment(.center)
                                        .frame(maxWidth: .infinity)
                                    
                                    
                                    VStack {
                                        Text("I'll go to bed at...")
                                            .font(.custom("Arial Rounded MT Bold", size: 38))
                                            .padding(.top, 30)
                                            .foregroundColor(.white)
                                        
                                        HStack {
                                            
                                            DatePicker(
                                                "Pick a time",
                                                selection: $goBedTime,
                                                displayedComponents: .hourAndMinute
                                            )
                                            .labelsHidden()
                                            .scaleEffect(1.6)
                                            .colorScheme(.dark)
                                            
                                            
                                            Button(action: {
                                                calculateTime(isWakeUpTime: false)
                                                isResultView = true
                                            }) {
                                                Image(systemName: "arrow.right.circle.fill")
                                                    .font(.system(size: 22))
                                                    .foregroundColor(.white)
                                            }
                                            .buttonStyle(GrowingButton())
                                            .padding(.leading, 40)
                                        }
                                    }
                                    .padding(.top, 20)
                                    
                                    
                                    VStack {
                                        Text("I'll wake up at...")
                                            .font(.custom("Arial Rounded MT Bold", size: 38))
                                            .foregroundColor(.white)
                                            .padding(.top, 30)
                                        
                                        
                                        HStack {
                                            DatePicker(
                                                "Pick a time",
                                                selection: $wakeUpTime,
                                                displayedComponents: .hourAndMinute
                                            )
                                            .labelsHidden()
                                            .scaleEffect(1.6)
                                            .colorScheme(.dark)
                                            
                                            
                                            Button(action: {
                                                calculateTime(isWakeUpTime: true)
                                                isResultView = true
                                            }) {
                                                Image(systemName: "arrow.right.circle.fill")
                                                    .font(.system(size: 22))
                                                    .foregroundColor(.white)
                                            }
                                            .buttonStyle(GrowingButton())
                                            .padding(.leading, 40)
                                            
                                        }
                                    }
                                    
                                    Spacer()
                                    Button("Sleep now 😴") {
                                        goBedTime = Date()
                                        calculateTime(isWakeUpTime: false)
                                        isResultView = true
                                    }
                                    .buttonStyle(NavigationButton())
                                    .padding(.top, 20)
                                }
                                .transition(.opacity)
                            }
                        }
                        .animation(.easeInOut(duration: 0.5), value: isResultView)
                        
                        
                    }
                    .padding()
                }
           // }
      // }
    }
    //}
    
    func calculateTime(isWakeUpTime: Bool) {
        let fallAsleepTime: TimeInterval = 15 * 60    // 14 min to drift off
        let cycleLength:    TimeInterval = 90 * 60    // one full sleep cycle
        let cycleCount: Int = 6   // number of cycles
        isWakeUpSelected = isWakeUpTime
        
        if !isWakeUpTime {
            timeRanges = (1...cycleCount).map { i in
                let cycleEnd = goBedTime
                    .addingTimeInterval(fallAsleepTime)
                    .addingTimeInterval(TimeInterval(i) * cycleLength)
                return (time: cycleEnd,
                        emotionType: getEmotionType(cycleCount: i))
            }
        } else {
            timeRanges = (1...cycleCount).map { i in
                let cycleEnd = wakeUpTime
                    .addingTimeInterval(-fallAsleepTime)
                    .addingTimeInterval(-TimeInterval(i) * cycleLength)
                return (time: cycleEnd,
                        emotionType: getEmotionType(cycleCount: i))
            }.reversed()
        }
    }
    
    func getEmotionType(cycleCount: Int) -> EmotionType {
        if cycleCount < 3 {
            return EmotionType.sleepy
        }
        
        if(cycleCount < 5) {
            return EmotionType.normal
        }

        return EmotionType.happy
    }
    
    func getEmotionSmile(emotionType: EmotionType) -> String {
        switch emotionType {
        case .happy:
            return "😊"
        case .normal:
            return "😐"
        case .sleepy:
            return "😴"
        }
    }
    
    func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }
}



#Preview {
    ContentView()
}
