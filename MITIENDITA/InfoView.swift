//
//  InfoView.swift
//  MITIENDITA
//
//  Created by Carlos Daniel Coutiño González on 27/05/26.
//

import SwiftUI

struct InfoView: View {
    
    var body: some View {
        
        ScrollView {
            
            VStack(spacing: 20) {
                
                // LOGO
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 90,
                           height: 90)
                    .shadow(radius: 5)
                
                // TITULO
                Text("Mi Tiendita")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                
                Text("Sistema de Inventario y Productos")
                    .foregroundColor(.gray)
                
                // TARJETA PRINCIPAL
                VStack(alignment: .leading,
                       spacing: 20) {
                    
                    Text("Acerca de la Aplicación")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("""
Esta aplicación fue desarrollada para administrar productos, inventario y stock de manera rápida, moderna y eficiente.

Permite agregar, editar, eliminar y visualizar productos con imágenes y control de existencias.
""")
                    .foregroundColor(.gray)
                    
                    Divider()
                    
                    Text("Desarrolladores")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                    
                    VStack(alignment: .leading,
                           spacing: 10) {
                        
                        Text("• Irvin Daniel Becerra Coronel")
                        
                        Text("• Carlos Daniel Coutiño González")
                        
                        Text("• Juan Pablo Jimenez Solano")
                        
                        Text("• Fernando Martin Vazquez Ramirez")
                    }
                    
                    Divider()
                    
                    HStack {
                        
                        Image(systemName:
                                "checkmark.seal.fill")
                            .foregroundColor(.blue)
                        
                        Text("Versión 1.0")
                            .foregroundColor(.blue)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(20)
                .shadow(radius: 5)
                .padding()
            }
            .padding(.top)
        }
        .background(
            Color.gray.opacity(0.1)
        )
    }
}

#Preview {
    InfoView()
}
