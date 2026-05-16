//
//  AuthViewModel.swift
//  PlayConnect
//
//  Created by Terell Pigram on 1/25/26.
//

import Foundation

@MainActor
@Observable
class AuthViewModel {
    var currentUser: User?
    var isAuthenticated = false
    var isLoading = false
    var errorMessage: String?
    
    func signIn(email: String, password: String) async {
        isLoading = true
        errorMessage = nil
        
        // TODO: Implement actual authentication logic
        // This is a placeholder for now
        do {
            try await Task.sleep(for: .seconds(1))
            
            // Mock user for development
            currentUser = User(
                name: "Test User",
                email: email,
                subscriptionTier: .free
            )
            isAuthenticated = true
        } catch {
            errorMessage = "Failed to sign in: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    func signUp(name: String, email: String, password: String) async {
        isLoading = true
        errorMessage = nil
        
        // TODO: Implement actual sign-up logic
        do {
            try await Task.sleep(for: .seconds(1))
            
            // Mock user creation
            currentUser = User(
                name: name,
                email: email,
                subscriptionTier: .free
            )
            isAuthenticated = true
        } catch {
            errorMessage = "Failed to sign up: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    func signOut() {
        currentUser = nil
        isAuthenticated = false
    }
}
