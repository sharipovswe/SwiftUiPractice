//
//  LoginError.swift
//  SwiftUIPractice
//
//  Created by Sharif on 07/12/26.
//
import Foundation
enum LoginError:Error,LocalizedError {
    case emailEmpty
    case emailInvalid
    case passwordEmpty
    
     var errorDescription: String?{
         switch self {
         case .emailEmpty:
             return "Email cannot be Empty!"
         case .emailInvalid:
             return "Email is not correct format"
         case .passwordEmpty:
             return "Password cannot be Empty!"
         }
    }
}
