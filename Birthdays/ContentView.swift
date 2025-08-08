//
//  ContentView.swift
//  Birthdays
//
//  Created by Scholar on 8/8/25.
//

import SwiftUI

struct ContentView: View {
    @State private var friends: [Friend] = [
        Friend (name: "Laura", birthday: .now),
        Friend (name: "Spencer", birthday: .now)
    ]
    @State private var newName = ""
    @State private var newBirthday = Date.now
    
    
    var body: some View {
        NavigationStack{
            
            List(friends, id: \.name) { friend in
                HStack{
                    Text(friend.name)
                    Spacer()
                    Text(friend.birthday, format: .dateTime.month(.wide).day().year())
                }
            }
            .navigationTitle(("Birthdays"))
            .safeAreaInset(edge: .bottom) {
                VStack (alignment: .center, spacing: 20){
                    Text("New Birthday")
                        .font(.headline)
                    DatePicker(selection: $newBirthday, in:Date.distantPast...Date.now, displayedComponents:.date){
                        TextField("Enter Name", text: $newName)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    Button("Save") {
                        let newFriend = Friend(name: newName, birthday: newBirthday)
                        friends.append(newFriend)
                        newName = ""
                        newBirthday = .now
                    }
                    .bold()
                }
                .padding()
                .background(.bar)
                
            }
            
        }//end of list
        
    }//end of var body
}//end of struct view

#Preview {
    ContentView()
}
