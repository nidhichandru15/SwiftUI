import SwiftUI

struct ContentView: View {
   
    @State private var names: [String] = []
    var body: some View {
        VStack {
            Text("Family List")
                .font(.largeTitle)
                .bold()
                .foregroundStyle(.black)
            SendButton { enteredName in
                names.append(enteredName)
            }
            FamilyListView(names: names)
        }
        .background(Color.purple.opacity(0.2))
    }
}
struct SendButton: View {
    @State private var name = ""
    var action: (String) -> Void

    var body: some View {
        VStack {
            TextField("Enter name", text: $name)
                .padding()
                .background {
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(.gray, lineWidth: 1)
                }
                .padding()
            
            Button("Send") {
                if !name.isEmpty {
                    action(name)
                    name = ""
                }
            }
            .buttonStyle(.borderedProminent)
            .tint(.purple)
        }
    }
}

struct FamilyListView: View {
    var names: [String]

    var body: some View {
        List(names, id: \.self) { item in
            Text(item)
                .foregroundStyle(.green)
                .listRowBackground(Color.green.opacity(0.3))
        }
    }
}

#Preview {
    ContentView()
}



//
//import SwiftUI
//import SwiftData
//
//@Observable
//class Light {
//    var isOn: Bool = false
//}
//
//struct Room: View {
//    @Bindable var light: Light
//
//    var body: some View {
//        Toggle("Light", isOn: $light.isOn)
//            .fixedSize()
//    }
//}
//
//struct ContentView: View {
//    @State private var light = Light()
//
//    var body: some View {
//        VStack {
//            Room(light: light)
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(light.isOn ? Color.pink : Color.white)
//    }
//}
//
//#Preview {
//    ContentView01()
//}

//
//struct ContentView01: View {

//    @State private var count: Int = 0
//    @State private var isOn : Bool = false
//
//    var body: some View {
//        VStack {
//
//            Toggle(isOn : $isOn, label:{
//                Text("Light")
//            })
//
//            Button(isOn ? "ON" : "OFF"){
//                count=count+1
//            }
////            Image(systemName: "globe")
////                .imageScale(.large)
////                .foregroundStyle(.tint)
//            Text("\(count)")
//                .font(.largeTitle)
//            //Text("Modify Me")
//
//            Button("Increment") {
//                count += 1
//            }
//
//            Text("Count: \(count)")
//                .font(.title)
//                .padding()
//        }
//        .padding()
//    }
//}
//
//#Preview {
//    ContentView()
//}
//


//
//  ContentView.swift
//  SwiftUITest
//
//  Created by Zopping on 18/02/26.
//
//
//import SwiftUI
//
//struct ContentView: View {
//    var body: some View {
//        VStack {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
//            //Image("donut" )
//            Text("Modify Me")
////                .fontWeight(.heavy)
////                .foregroundColor(Color.purple)
////            Button(action: {
////
////            }){
////                Image("donut").renderingMode(.origin)
////                //Text("Hello Button")
////            }
////            VStack{
////                HStack{
////                    Image("lemon")
////                    Image("donut")
////                    Text("Hellooooo")
////                }}
////            Spacer()
//
////            ZStack{
////                Image("lemon")
////                Image("apple")
////            }
////            HStack{
////                VStack{
////                    Image("apple")
////                    Spacer()
////                    Image("apple")
////                    Spacer()
////                    Image("apple")
////
////                }
////            }
////            Spacer()
//
//            @State private var count : Int = 0
//            //var body : some View{
//                VStack{
//                    Button("Increment"){
//                        count+=1
//                    }
//                }
//            }
//

//        }
//        .padding()
//    }
//}
//
//#Preview {
//    ContentView()
//}
//




