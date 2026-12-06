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
    var isValidate: Bool{
        return !email.isEmpty && !password.isEmpty && email.isValidateEmail
    }
    var body: some View {
        Form {
            TextField("Email",text: $email).textInputAutocapitalization(.never)
            TextField("Password",text:$password)
            Button("Password"){
                
            }.disabled(!isValidate)
        }
    }
}
struct ContentView_Previews:PreviewProvider {
    static var previews: some View{
        ContentView()
    }
}
