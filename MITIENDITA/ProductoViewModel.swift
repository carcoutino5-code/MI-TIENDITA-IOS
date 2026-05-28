//
//  ProductoViewModel.swift
//  MITIENDITA
//
//  Created by Carlos Daniel Coutiño González on 26/05/26.
//

import SwiftUI
import Combine

class ProductoViewModel: ObservableObject {
    
    @Published var productos: [Producto] = [] {
        didSet {
            guardarProductos()
        }
    }
    
    let productosKey = "productos_guardados"
    
    init() {
        cargarProductos()
    }
    
    func agregarProducto(
        
        nombre: String,
        precio: Double,
        descripcion: String,
        imagen: String
        
    ) {
        
        let nuevoProducto = Producto(
            nombre: nombre,
            precio: precio,
            descripcion: descripcion,
            imagen: imagen
        )
        
        productos.append(nuevoProducto)
    }
    func eliminarProducto(index: Int) {
        productos.remove(at: index)
    }
    
    func guardarProductos() {
        
        if let encoded = try? JSONEncoder().encode(productos) {
            
            UserDefaults.standard.set(
                encoded,
                forKey: productosKey
            )
        }
    }
    
    func cargarProductos() {
        
        guard let data = UserDefaults.standard.data(
            forKey: productosKey
        ) else {
            return
        }
        
        if let decoded = try? JSONDecoder().decode(
            [Producto].self,
            from: data
        ) {
            productos = decoded
        }
    }
}
