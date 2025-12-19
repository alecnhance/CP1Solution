//
//  JournalView.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/18/25.
//

import SwiftUI

func getEmoji(mood: Int) -> String {
    switch mood {
    case 2: return "☹️"
    case 3: return "😐"
    case 4: return "🙂"
    default:
        if mood <= 1 {
            return "😩"
        } else {
            return "😁"
        }
    }
}

func getColor(mood: Int) -> Color {
    switch mood {
    case 2: return Color(red: 1.0, green: 0.5, blue: 0.0)
    case 3: return Color.yellow
    case 4: return Color(red: 0.5, green: 1.0, blue: 0.0)
    default:
        if mood <= 1 {
            return Color.red
        } else {
            return Color.green
        }
    }
}

func getText(_ input: String, _ len: Int) -> String {
    if input.count == 0 {
        return "No Text Entered"
    }
    if input.count > len {
        return input.prefix(len) + "..."
    }
    return input
}



struct JournalView: View {
    var titles: [String] = ["Rant", "New Year Goals", "Reflection About All of 2025"]
    var texts: [String] = [
        "Had a frustrating day at work, lots of small annoyances piled up. Need to vent somewhere.",
        "Plan to exercise more, read at least one book per month, and be more mindful of my time. I really want to be able to get all A's this semester, no matter the cost. I would be willing to lose all of my friends to achieve this",
        "Today I felt grateful for small wins and noticed progress in personal habits. Feeling content."
    ]
    var moods: [Int] = [2, 5, 3]
    var dates: [String] = ["December 15, 2025", "January 1, 2025", "December 18, 2025"]
    var body: some View {
        VStack {
            Text("My Journal")
                .font(.system(size: 36, weight: .semibold, design: .serif))
                .frame(maxWidth: .infinity, alignment: .leading)
            ForEach(titles.indices, id: \.self) { index in
                VStack(spacing: 5) {
                    HStack {
                        Text(getText(titles[index], 20))
                            .font(.system(size: 22, weight: .medium, design: .rounded))
                        Spacer()
                        Text(getEmoji(mood: moods[index]))
                    }
                    VStack {
                        Text(getText(texts[index], 100))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.system(size: 16, weight: .regular, design: .monospaced))
                    }
                    Text(dates[index]).font(.caption)
                        .font(.system(size: 13, weight: .light, design: .rounded))
                        .italic()
                }.padding()
                    .background {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(getColor(mood: moods[index])  )
                            .opacity(0.4)
                            .shadow(color: Color.black.opacity(0.4), radius: 0, x: 1, y: 3)
                            
                    }
            }
            Spacer()
            HStack {
                Spacer()
                Button(action: {
                    print("Add new entry")
                }) {
                    Image(systemName: "plus")
                        .font(.title)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.black)
                        .clipShape(Circle())
                        .shadow(radius: 5)
                }
            }
        }.padding().background(Color(red: 0.98, green: 0.97, blue: 0.95))
    }
}

#Preview {
    JournalView()
}
