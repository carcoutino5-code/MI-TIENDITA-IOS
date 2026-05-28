//
//  AgregarProductoView.swift
//  MITIENDITA
//
//  Created by Carlos Daniel Coutiño González on 26/05/26.
//

import SwiftUI
import UserNotifications

struct AgregarProductoView: View {
    
    @ObservedObject var vm: ProductoViewModel
    
    @Environment(\.dismiss) var dismiss
    
    @State private var nombre = ""
    @State private var precio = ""
    @State private var descripcion = ""
    
    // IMAGEN SELECCIONADA
    @State private var imagen = "laptop"
    
    var body: some View {
        
        ZStack {
            
            Color.gray.opacity(0.1)
                .ignoresSafeArea()
            
            ScrollView {
                
                VStack(spacing: 20) {
                    
                    Text("Nuevo Producto")
                        .font(.largeTitle)
                        .bold()
                    
                    // PREVIEW IMAGEN
                    Image(imagen)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 180,
                               height: 180)
                        .cornerRadius(20)
                        .shadow(radius: 8)
                    
                    VStack(spacing: 15) {
                        
                        TextField(
                            "Nombre",
                            text: $nombre
                        )
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                        
                        TextField(
                            "Precio",
                            text: $precio
                        )
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                        .keyboardType(.decimalPad)
                        
                        TextField(
                            "Descripción",
                            text: $descripcion
                        )
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                        
                        // SELECTOR IMAGEN
                        Picker(
                            "Imagen",
                            selection: $imagen
                        ) {
                            
                            Text("Laptop")
                                .tag("laptop")
                            
                            Text("Mouse")
                                .tag("mouse")
                            
                            Text("Teclado")
                                .tag("teclado")
                            
                            Text("Audífonos")
                                .tag("audifonos")
                            
                            Text("Monitor")
                                .tag("monitor")
                        }
                        .pickerStyle(.menu)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                    }
                    
                    // BOTON GUARDAR
                    Button(action: {
                        
                        vm.agregarProducto(
                            nombre: nombre,
                            precio: Double(precio) ?? 0,
                            descripcion: descripcion,
                            imagen: imagen
                        )
                        
                        enviarNotificacion()
                        
                        dismiss()
                        
                    }) {
                        
                        HStack {
                            
                            Image(systemName:
                                    "checkmark.circle.fill")
                            
                            Text("Guardar Producto")
                                .bold()
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(18)
                    }
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
    
    // NOTIFICACION
    func enviarNotificacion() {
        
        let content = UNMutableNotificationContent()
        
        content.title = "Producto agregado"
        content.body = "Se agregó correctamente"
        content.sound = .default
        
        let trigger =
        UNTimeIntervalNotificationTrigger(
            timeInterval: 1,
            repeats: false
        )
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current()
            .add(request)
    }
}

#Preview {
    
    AgregarProductoView(
        vm: ProductoViewModel()
    )
}
