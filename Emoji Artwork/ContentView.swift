//
//  ContentView.swift
//  Emoji Artwork
//
//  Created by CET on 30/7/26.
//

import SwiftUI

struct ContentView: View {
    @State private var leftArmRotation: Double = 0
    @State private var rightArmRotation: Double = 0
    @State private var leftLegOffset: CGFloat = 0
    @State private var rightLegOffset: CGFloat = 0
    @State private var bodyBounce: CGFloat = 0
    @State private var headEmoji = "💩"
    @State private var discoColor1 = Color.purple
    @State private var discoColor2 = Color.pink
    @State private var discoRotation: Double = 0
    @State private var spotlightScale: CGFloat = 1.0
    @State private var discoFloorOpacity: Double = 0.5
    @State private var laserBeamOffset: CGFloat = 0
    @State private var smokeOpacity: Double = 0.3
    
    var body: some View {
        ZStack {
            // Disco background with animated gradient
            RadialGradient(
                gradient: Gradient(colors: [discoColor1, discoColor2, Color.black]),
                center: .center,
                startRadius: 100,
                endRadius: 500
            )
            .hueRotation(.degrees(discoRotation))
            .ignoresSafeArea()
            
            // Smoke/fog effect at the bottom
            VStack {
                Spacer()
                Rectangle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [.white.opacity(smokeOpacity), .clear]),
                            startPoint: .bottom,
                            endPoint: .top
                        )
                    )
                    .frame(height: 200)
                    .blur(radius: 50)
            }
            .ignoresSafeArea()
            
            // Laser beam effects
            ForEach(0..<5, id: \.self) { index in
                Rectangle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [discoColor1.opacity(0.6), .clear]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: 3, height: 800)
                    .offset(x: -200 + CGFloat(index) * 100 + laserBeamOffset, y: -100)
                    .rotationEffect(.degrees(Double(index) * 15))
                    .blur(radius: 2)
            }
            
            // Disco ball effect - rotating sparkles
            ForEach(0..<8, id: \.self) { index in
                Text("✨")
                    .font(.system(size: 30))
                    .offset(
                        x: cos(Double(index) * .pi / 4 + discoRotation * .pi / 180) * 150,
                        y: sin(Double(index) * .pi / 4 + discoRotation * .pi / 180) * 150
                    )
            }
            
            // Additional floating disco elements
            ForEach(0..<12, id: \.self) { index in
                Text(["💫", "⭐️", "🌟"][index % 3])
                    .font(.system(size: 20))
                    .offset(
                        x: cos(Double(index) * .pi / 6 - discoRotation * .pi / 180) * 200,
                        y: sin(Double(index) * .pi / 6 - discoRotation * .pi / 180) * 200
                    )
                    .opacity(0.7)
            }
            
            // Pulsing spotlight effect on character
            Circle()
                .fill(
                    RadialGradient(
                        gradient: Gradient(colors: [discoColor2.opacity(0.4), .clear]),
                        center: .center,
                        startRadius: 50,
                        endRadius: 250
                    )
                )
                .frame(width: 500, height: 500)
                .scaleEffect(spotlightScale)
                .blur(radius: 30)
            
            VStack {
                VStack {
                    ZStack {
                        // This is the character
                        VStack {
                            // Arms
                            HStack {
                                Text("💪🏿")
                                    .font(.system(size:100))
                                    .rotation3DEffect(
                                        .degrees(0), axis: (x: 0.0, y: 1.0, z: 0.0)
                                    )
                                    .rotationEffect(.degrees(leftArmRotation))
                                    .offset(x: 40)
                                
                                Text(headEmoji)
                                    .font(.system(size:150))
                                
                                Text("💪🏿")
                                    .font(.system(size:100))
                                    .rotation3DEffect(
                                        .degrees(180), axis: (x: 0.0, y: 1.0, z: 0.0)
                                    )
                                    .rotationEffect(.degrees(rightArmRotation))
                                    .offset(x: -20)
                            }
                            
                            // Legs
                            HStack {
                                Text("🥾")
                                    .font(.system(size: 100))
                                    .rotation3DEffect(
                                        .degrees(180), axis: (x: 0.0, y: 1.0, z: 0.0)
                                    )
                                    .offset(y: leftLegOffset)
                                
                                Text("🥾")
                                    .font(.system(size: 100))
                                    .offset(y: rightLegOffset)
                            }
                            .offset(x: 15, y: 95)
                        }
                        .offset(y: bodyBounce)
                        
                        // Sunglasses in front of the character
                        Text("🕶️")
                            .font(.system(size: 150))
                            .offset(x: 15, y: -50 + bodyBounce)
                        
                        Text("🩳")
                            .font(.system(size: 150))
                            .offset(x: 15, y: 70 + bodyBounce)
                    }
                    
                    Text("Woo Hoo, I'm FOS!")
                        .font(.custom("Gill Sans", size: 50))
                        .foregroundStyle(.white)
                        .shadow(color: discoColor1, radius: 10)
                        .shadow(color: discoColor2, radius: 10)
                        .offset(x: 0, y: 90)
                    
                    // Dance floor indicator
                    Text("🪩 DISCO TIME! 🪩")
                        .font(.custom("Gill Sans", size: 30))
                        .foregroundStyle(.white)
                        .offset(y: 100)
                    
                    // Dancing floor tiles effect
                    HStack(spacing: 10) {
                        ForEach(0..<5, id: \.self) { index in
                            Rectangle()
                                .fill(discoColor1.opacity(discoFloorOpacity))
                                .frame(width: 60, height: 20)
                                .cornerRadius(5)
                        }
                    }
                    .offset(y: 140)
                    
                    // See https://developer.apple.com/fonts/system-fonts/ for a list of custom fonts that can be used
                }
            }
            .padding()
        }
        .onAppear {
            startDancing()
        }
    }
    
    func startDancing() {
        // Animate the arms waving
        withAnimation(.easeInOut(duration: 0.4).repeatForever(autoreverses: true)) {
            leftArmRotation = -45
            rightArmRotation = 45
        }
        
        // Animate the legs dancing
        withAnimation(.easeInOut(duration: 0.3).repeatForever(autoreverses: true)) {
            leftLegOffset = 20
            rightLegOffset = -20
        }
        
        // Bounce the body
        withAnimation(.easeInOut(duration: 0.4).repeatForever(autoreverses: true)) {
            bodyBounce = -20
        }
        
        // Rotate disco lights
        withAnimation(.linear(duration: 3).repeatForever(autoreverses: false)) {
            discoRotation = 360
        }
        
        // Change head expressions periodically
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            let expressions = ["💩", "😎", "🤪", "😜", "🥳", "🤩", "😝", "🥸", "🤓", "😵‍💫", "🤑", "🥶", "🤯", "😱", "🤠", "👽", "🤖", "👾"]
            headEmoji = expressions.randomElement() ?? "💩"
        }
        
        // Change disco colors
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            let colors: [Color] = [.purple, .pink, .blue, .green, .yellow, .orange, .red, .cyan, .indigo, .mint, .teal]
            withAnimation(.easeInOut(duration: 1.0)) {
                discoColor1 = colors.randomElement() ?? .purple
                discoColor2 = colors.randomElement() ?? .pink
            }
        }
        
        // Pulsing spotlight
        withAnimation(.easeInOut(duration: 0.6).repeatForever(autoreverses: true)) {
            spotlightScale = 1.3
        }
        
        // Animated disco floor tiles
        withAnimation(.easeInOut(duration: 0.5).repeatForever(autoreverses: true)) {
            discoFloorOpacity = 1.0
        }
        
        // Moving laser beams
        withAnimation(.linear(duration: 2).repeatForever(autoreverses: true)) {
            laserBeamOffset = 100
        }
        
        // Pulsing smoke effect
        withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
            smokeOpacity = 0.7
        }
    }
}

#Preview {
    ContentView()
}
