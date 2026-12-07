//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import Observation
import SwiftUI

struct LoginState {
    var email: String = ""
    var password: String = ""
    var emailError: LoginError?
    var passwordError: LoginError?
    mutating func clearErrors() {
        emailError = nil
        passwordError = nil
    }
    mutating func isValid() -> Bool {
        clearErrors()
        if email.isEmpty {
            emailError = LoginError.emailEmpty
        } else if !email.isValidateEmail {
            emailError = LoginError.emailEmpty
        }
        if password.isEmpty {
            emailError = LoginError.emailEmpty
        }
        return emailError == nil && passwordError == nil

    }
}
struct ContentView: View {
    @State private var loginState = LoginState(
      
    )

    var body: some View {
        Form {
            TextField("Email", text: $loginState.email)
                .textInputAutocapitalization(.never)
            if let emailError = loginState.emailError {
                Text("\(loginState.emailError)").font(.caption)
            }
            SecureField("Password", text: $loginState.password)
            if let passwordError = loginState.passwordError {
                Text("\(loginState.passwordError)").font(.caption)
            }
            Button("Login") {
                if loginState.isValid(){
                    
                }
            }
        }
    }
}
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
