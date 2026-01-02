//
//  ContentView.swift
//  Dicee-SwiftUI
//
//  Created by 程式猿 on 2021/3/17.
//

import SwiftUI
import UIKit

private struct DicePair {
    var left: Int = 1
    var right: Int = 1
    
    mutating func roll() {
        left = Int.random(in: 1...6)
        right = Int.random(in: 1...6)
    }
}

struct ContentView: View {
    @State private var dicePair = DicePair()
    @State private var rollTrigger = false
    private let impactGenerator = UIImpactFeedbackGenerator(style: .heavy)
    
    var body: some View {
        ZStack {
            Image("background")
                .resizable()
                .ignoresSafeArea()
            VStack(spacing: 24) {
                Spacer(minLength: 40)
                Image("diceeLogo")
                    .padding(.top, 12)
                Spacer()
                HStack(spacing: 24) {
                    DiceView(value: dicePair.left, rollTrigger: rollTrigger)
                    DiceView(value: dicePair.right, rollTrigger: rollTrigger)
                }
                .padding(.horizontal, 20)
                Spacer()
                Button(action: rollDice) {
                    Text("擲骰子")
                        .font(.system(size: 40, weight: .heavy, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.horizontal, 36)
                        .padding(.vertical, 16)
                        .frame(maxWidth: .infinity)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(red: 0.93, green: 0.21, blue: 0.36),
                                    Color(red: 0.74, green: 0.16, blue: 0.37)
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(Capsule())
                        .overlay(
                            Capsule()
                                .stroke(Color.white.opacity(0.35), lineWidth: 2)
                        )
                        .shadow(color: Color.black.opacity(0.25), radius: 12, x: 0, y: 8)
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 24)
            }
        }
    }
    
    private func rollDice() {
        impactGenerator.prepare()
        withAnimation(.interactiveSpring(response: 0.35, dampingFraction: 0.6, blendDuration: 0.1)) {
            rollTrigger.toggle()
            dicePair.roll()
        }
        impactGenerator.impactOccurred()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

struct DiceView: View {
    let value: Int
    let rollTrigger: Bool
    
    var body: some View {
        Image("dice\(value)")
            .resizable()
            .aspectRatio(1, contentMode: .fit)
            .padding(12)
            .frame(maxWidth: 180)
            .background(Color.white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 8)
            .rotation3DEffect(.degrees(rollTrigger ? 360 : 0), axis: (x: 1, y: 1, z: 0))
            .scaleEffect(rollTrigger ? 1.05 : 1.0)
            .animation(.spring(response: 0.4, dampingFraction: 0.55, blendDuration: 0.1), value: rollTrigger)
            .accessibilityLabel("骰子點數 \(value)")
    }
}
