//
//  EditarProductoView.swift
//  MITIENDITA
//
//  Created by Carlos Daniel Coutiño González on 26/05/26.
//

import SwiftUI

struct EditarProductoView: View {
    
    @ObservedObject var vm: ProductoViewModel
    
    var index: Int
    
    @Environment(\.dismiss) var dismiss
    
    @State private var nombre = ""
    @State private var precio = ""
    @State private var descripcion = ""
    
    var body: some View {
        
        ZStack {
            
            Color("BackgroundColor")
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                Text("Editar Producto")
                    .font(.largeTitle)
                    .bold()
                
                VStack(spacing: 15) {
                    
                    TextField("Nombre",
                              text: $nombre)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                    
                    TextField("Precio",
                              text: $precio)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                    
                    TextField("Descripción",
                              text: $descripcion)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                }
                
                Button {
                    
                    vm.productos[index].nombre = nombre
                    vm.productos[index].precio =
                    Double(precio) ?? 0
                    vm.productos[index].descripcion =
                    descripcion
                    vm.productos[index].imagen = "laptop"
                    vm.guardarProductos()
                    
                    dismiss()
                    
                } label: {
                    
                    HStack {
                        
                        Image(
                            systemName: "square.and.arrow.down.fill"
                        )
                        
                        Text("Guardar Cambios")
                            .bold()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(18)
                }
                
                Spacer()
            }
            .padding()
        }
        .onAppear {
            
            let producto = vm.productos[index]
            
            nombre = producto.nombre
            precio = "\(producto.precio)"
            descripcion = producto.descripcion
        }
    }
}
