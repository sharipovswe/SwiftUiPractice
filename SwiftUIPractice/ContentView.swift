//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import Observation
import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var storeModel: StoreModel
    private func populateProducts()async {
        do {
            try await storeModel.populateProducts()
        } catch {
            print(error)
        }
    }
    var body: some View {
        VStack{
            List(storeModel.products){
                product in Text(product.title)
                Text(product.price as NSNumber ,formatter:  NumberFormatter.currency )
            }
        }.task {
            await populateProducts()
        }.padding()
    }
}
struct ContentView_Previews: PreviewProvider {
    static var previews: some View{
        ContentView().environmentObject( StoreModel(webserive: Webservice(),products: [Product(id: 0, title: "", price: 0.0)]))
    }
}
