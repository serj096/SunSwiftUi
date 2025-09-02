//
//  ContentView.swift
//  SunSwiftUi
//
//  Created by serj on 03.09.2025.
//

import SwiftUI


struct AnimatedSunApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

// Главный экран приложения
struct ContentView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea() // фон

            SunView() // наша анимированная фигура
        }
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
