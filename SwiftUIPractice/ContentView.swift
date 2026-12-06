//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import Observation
import SwiftUI

struct ContentView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var loginFormError = LoginFormError()
    private func clearForm(){
        loginFormError = LoginFormError()
    }
    var isFormValid : Bool{
        clearForm()
        if email.isEmpty {
            loginFormError.email = "Email is required!"
        } else if !email.isValidateEmail {
            loginFormError.email = "Email is not correct format!"
        }
        if password.isEmpty {
            loginFormError.password = "Password is required!"
        }
        return loginFormError.email.isEmpty && loginFormError.password.isEmpty
    }
    var body: some View {
        Form {
            TextField("Email",text: $email).textInputAutocapitalization(.never)
            if !loginFormError.email.isEmpty {
                Text(loginFormError.email).font(.caption)
            }
            SecureField("Password",text:$password)
            if !loginFormError.password.isEmpty {
                Text(loginFormError.password).font(.caption)
            }
            Button("Login"){
                if isFormValid {
                    
                }
            }
        }
    }
}
struct ContentView_Previews:PreviewProvider {
    static var previews: some View{
        ContentView()
    }
}
