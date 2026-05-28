//
//  MITIENDITAApp.swift
//  MITIENDITA
//
//  Created by Carlos Daniel Coutiño González on 26/05/26.
//

import SwiftUI
import UserNotifications

@main
struct MITIENDITAApp: App {
    
    init() {
        solicitarPermisos()
    }
    
    var body: some Scene {
        
        WindowGroup {
            SplashView()
        }
    }
    
    func solicitarPermisos() {
        
        UNUserNotificationCenter.current()
            .requestAuthorization(
                options: [.alert, .sound, .badge]
            ) { success, error in
                
                if success {
                    print("Permisos concedidos")
                } else if let error = error {
                    print(error.localizedDescription)
                }
            }
    }
}
