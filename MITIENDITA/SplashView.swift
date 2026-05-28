//
//  SplashView.swift
//  MITIENDITA
//
//  Created by Carlos Daniel Coutiño González on 26/05/26.
//

import SwiftUI

struct SplashView: View {
    
    @State private var isActive = false
    @State private var scale = 0.8
    
    var body: some View {
        
        if isActive {
            
            LoginView()
            
        } else {
            
            ZStack {
                
                LinearGradient(
                    colors: [
                        Color("PrimaryBlue"),
                        .blue
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 180)
                        .scaleEffect(scale)
                    
                    Text("SMART INVENTORY")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.white)
                    
                    Text("Administración Inteligente")
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            .onAppear {
                
                withAnimation(.easeInOut(duration: 1.5)) {
                    scale = 1
                }
                
                DispatchQueue.main.asyncAfter(
                    deadline: .now() + 2.5
                ) {
                    isActive = true
                }
            }
        }
    }
}
