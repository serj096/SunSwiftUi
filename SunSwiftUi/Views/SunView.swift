//
//  SunView.swift
//  SunSwiftUi
//
//  Created by serj on 03.09.2025.
//

import SwiftUICore


struct SunView: View {
    @State private var rotate = false
    @State private var scale = false
    
    var body: some View {
        ZStack {
            // Солнце
            Circle()
                .fill(Color.yellow)
                .frame(width: 100, height: 100)
                .shadow(color: .yellow, radius: scale ? 30 : 10)
                .scaleEffect(scale ? 1.2 : 1)
                .rotationEffect(.degrees(rotate ? 360 : 0))
                .animation(.linear(duration: 5).repeatForever(autoreverses: false), value: rotate)
                .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: scale)
            
            // Лучи солнца
            ForEach(0..<12) { i in
                Rectangle()
                    .fill(Color.orange)
                    .frame(width: 4, height: 30)
                    .offset(y: -65) // сдвигаем вверх от центра солнца
                    .rotationEffect(.degrees(Double(i) / 12 * 360))
                    .rotationEffect(.degrees(rotate ? 360 : 0))
                    .animation(.linear(duration: 5).repeatForever(autoreverses: false), value: rotate)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity) // центрируем в ZStack
        .onAppear {
            rotate = true
            scale = true
        }
    }
}
