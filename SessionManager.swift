//
//  SessionManager.swift
//  Agri Connect
//
//  Created by Mac-24 on 24/12/25.
//


import Foundation
import SwiftUI

final class SessionManager: ObservableObject {

    // MARK: - Published login state
    @Published var userEmail: String? {
        didSet {
            if let email = userEmail {
                UserDefaults.standard.set(email, forKey: "userEmail")
            } else {
                UserDefaults.standard.removeObject(forKey: "userEmail")
            }
        }
    }

    @Published var isLoggedIn: Bool = false

    init() {
        // Restore session on app launch
        if let savedEmail = UserDefaults.standard.string(forKey: "userEmail") {
            self.userEmail = savedEmail
            self.isLoggedIn = true
        }
    }

    // MARK: - Login
    func login(email: String) {
        self.userEmail = email
        self.isLoggedIn = true
    }

    // MARK: - Logout
    func logout() {
        self.userEmail = nil
        self.isLoggedIn = false
    }
}
