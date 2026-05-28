//
//  ProductosView.swift
//  MITIENDITA
//
//  Created by Carlos Daniel Coutiño González on 26/05/26.
//

import SwiftUI

struct ProductosView: View {
    
    @StateObject var vm = ProductoViewModel()
    
    @State private var mostrarEditar = false
    @State private var productoSeleccionado: Producto?
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                Color.gray.opacity(0.1)
                    .ignoresSafeArea()
                
                VStack {
                    
                    ScrollView {
                        
                        VStack(spacing: 20) {
                            
                            ForEach(vm.productos.indices,
                                    id: \.self) { index in
                                
                                let producto = vm.productos[index]
                                
                                VStack(spacing: 15) {
                                    
                                    // TARJETA PRODUCTO
                                    NavigationLink {
                                        
                                        DetalleProductoView(
                                            producto: producto
                                        )
                                        
                                    } label: {
                                        
                                        HStack(spacing: 15) {
                                            
                                            // IMAGEN
                                            Image(producto.imagen)
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: 90,
                                                       height: 90)
                                                .clipShape(
                                                    RoundedRectangle(
                                                        cornerRadius: 15
                                                    )
                                                )
                                            
                                            // TEXTOS
                                            VStack(
                                                alignment: .leading,
                                                spacing: 8
                                            ) {
                                                
                                                Text(producto.nombre)
                                                    .font(.headline)
                                                    .foregroundColor(.black)
                                                
                                                Text(producto.descripcion)
                                                    .foregroundColor(.gray)
                                                
                                                Text(
                                                    "$\(producto.precio, specifier: "%.2f")"
                                                )
                                                .font(.headline)
                                                .foregroundColor(.green)
                                            }
                                            
                                            Spacer()
                                        }
                                        .padding()
                                        .background(Color.white)
                                        .cornerRadius(20)
                                        .shadow(radius: 5)
                                    }
                                    
                                    // BOTONES
                                    HStack(spacing: 15) {
                                        
                                        // EDITAR
                                        Button {
                                            
                                            productoSeleccionado = producto
                                            
                                            mostrarEditar = true
                                            
                                        } label: {
                                            
                                            HStack {
                                                
                                                Image(systemName: "pencil")
                                                
                                                Text("Editar")
                                            }
                                            .frame(maxWidth: .infinity)
                                            .padding()
                                            .background(Color.orange)
                                            .foregroundColor(.white)
                                            .cornerRadius(15)
                                        }
                                        
                                        // ELIMINAR
                                        Button {
                                            
                                            withAnimation {
                                                
                                                vm.eliminarProducto(
                                                    index: index
                                                )
                                            }
                                            
                                        } label: {
                                            
                                            HStack {
                                                
                                                Image(systemName: "trash")
                                                
                                                Text("Eliminar")
                                            }
                                            .frame(maxWidth: .infinity)
                                            .padding()
                                            .background(Color.red)
                                            .foregroundColor(.white)
                                            .cornerRadius(15)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        .padding(.top)
                    }
                    
                    // BOTON AGREGAR
                    NavigationLink {
                        
                        AgregarProductoView(vm: vm)
                        
                    } label: {
                        
                        HStack {
                            
                            Image(systemName:
                                    "plus.circle.fill")
                            
                            Text("Agregar Producto")
                                .bold()
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(20)
                        .padding()
                    }
                }
            }
            .navigationTitle("Productos")
            
            // BOTON INFO
            .toolbar {
                
                NavigationLink {
                    
                    InfoView()
                    
                } label: {
                    
                    Image(systemName: "info.circle")
                }
            }
            
            // SHEET EDITAR
            .sheet(isPresented: $mostrarEditar) {
                
                if let producto = productoSeleccionado,
                   let index = vm.productos.firstIndex(
                    where: { $0.id == producto.id }
                   ) {
                    
                    EditarProductoView(
                        vm: vm,
                        index: index
                    )
                }
            }
        }
    }
}

#Preview {
    ProductosView()
}
