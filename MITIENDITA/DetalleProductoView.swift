//
//  DetalleProductoView.swift
//  MITIENDITA
//
//  Created by Carlos Daniel Coutiño González on 26/05/26.
//
import SwiftUI

struct DetalleProductoView: View {
    
    var producto: Producto
    
    var body: some View {
        
        ScrollView {
            
            VStack(spacing: 25) {
                
                Image(producto.imagen)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 220,
                           height: 220)
                
                VStack(alignment: .leading,
                       spacing: 20) {
                    
                    Text(producto.nombre)
                        .font(.largeTitle)
                        .bold()
                    
                    Text(producto.descripcion)
                        .foregroundColor(.gray)
                    
                    Text(
                        "$\(producto.precio, specifier: "%.2f")"
                    )
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.green)
                }
                .padding()
                
                Spacer()
            }
        }
        .navigationTitle("Detalle")
    }
}

#Preview {
    
    DetalleProductoView(
        producto: Producto(
            nombre: "Laptop Gamer",
            precio: 15000,
            descripcion: "Laptop potente",
            imagen: "laptop"
        )
    )
}
