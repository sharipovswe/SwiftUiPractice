//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import Observation
import SwiftUI

struct ContentView: View {
    @StateObject private var vm = ProductListViewModel(webservice: WebService())
    var body: some View {
        VStack{
            List(vm.products){
                product in Text(product.title)
            }.task {
                await vm.populateProducts()
            }
        }
    }
}
#Preview {
    ContentView()
}
