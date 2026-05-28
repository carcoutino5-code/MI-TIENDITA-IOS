//
//  LoginView.swift
//  MITIENDITA
//
//  Created by Carlos Daniel Coutiño González on 26/05/26.
//

import SwiftUI

struct LoginView: View {
    
    @State private var usuario = ""
    @State private var password = ""
    
    @State private var irProductos = false
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                LinearGradient(
                    colors: [
                        .blue,
                        .cyan
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack(spacing: 25) {
                    
                    Spacer()
                    
                    // LOGO
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 220, height: 220)
                    
                    // TITULO
                    Text("MI TIENDITA")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("MI TIENDITA")
                        .font(.title3)
                        .foregroundColor(.white.opacity(0.8))
                    
                    // USUARIO
                    TextField("Usuario",
                              text: $usuario)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                        .padding(.horizontal)
                    
                    // PASSWORD
                    SecureField("Contraseña",
                                text: $password)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                        .padding(.horizontal)
                    
                    // BOTON
                    Button(action: {
                        
                        irProductos = true
                        
                    }) {
                        
                        Text("ENTRAR")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.blue)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(18)
                            .padding(.horizontal)
                    }
                    
                    Spacer()
                }
            }
            .navigationDestination(isPresented: $irProductos) {
                
                ProductosView()
            }
        }
    }
}

#Preview {
    LoginView()
}
