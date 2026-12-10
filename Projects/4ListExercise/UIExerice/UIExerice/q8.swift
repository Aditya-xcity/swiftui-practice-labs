//
//  q8.swift
//  UIExerice
//

import SwiftUI

struct Subject: Identifiable {
    var id = UUID()
    var name: String
    var hour: Int
    var min: Int
    var am: Bool
    init(_ name: String, _ hour: Int, _ min: Int, _ am: Bool){
        self.name = name
        self.hour = hour
        self.min = min
        self.am = am
    }
}

struct Day: Identifiable, Equatable {
    var id = UUID()
    var name: String
    var subjects: [Subject]
    init(_ name: String, _ subjects: [Subject]){
        self.name = name
        self.subjects = subjects
    }
    static func == (lhs: Day, rhs: Day) -> Bool {
        return lhs.name == rhs.name
    }
}

var subjects = [Subject("Mathematics",9,0,true),
                Subject("Physics",11,30,true),
                Subject("Swift",1,45,false)]

struct Timetable: View {
    @State private var selectedDay: Day? = nil
    
    var days = [Day("Monday",[subjects[0],subjects[1]]),
                Day("Tuesday",[subjects[1],subjects[2]]),
                Day("Wednesday",[subjects[0],subjects[1],subjects[2]]),
                Day("Thursday",[subjects[0],subjects[2]]),
                Day("Friday",[subjects[0],subjects[1],subjects[2]])]
    
    var body: some View {
        NavigationView{
            List{
                Section{
                    ForEach(days){ day in
                        var isExpanded = Binding(get: {selectedDay == day}, set: { selectedDay = $0 ? day : nil})
                        DisclosureGroup(isExpanded: isExpanded){
                            ForEach(day.subjects){ sub in
                                HStack{
                                    Text(sub.name)
                                    Spacer()
                                    Text("\(String(format:"%d:%02d %@",sub.hour,sub.min, (sub.am ? "AM" : "PM")))")
                                        .foregroundStyle(.gray)
                                }
                            }
                        } label: {
                            Text(day.name)
                        }
                        .onDisappear()
                    }
                } header:{
                    Text("WEEKLY SCHEDULE")
                } footer: {
                    Text("Only one day stays open at a time.")
                }
                
            }
            .navigationTitle("Timetable")
        }
    }
}

#Preview {
    Timetable()
}
