//
//  Producto.swift
//  MITIENDITA
//
//  Created by Carlos Daniel Coutiño González on 26/05/26.
//
import Foundation

struct Producto: Codable,Identifiable {
    
    var id = UUID()
    
    var nombre: String
    var precio: Double
    var descripcion: String
    var imagen: String
}
