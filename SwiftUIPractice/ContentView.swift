//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import Observation
import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var model: CoffeeModel
    private func populateOrders() async {
        do {
            try await model.populateOrders()
        } catch {
            print(error)
        }
    }

    var body: some View {
        VStack {
            if model.orders.isEmpty {
                Text("No orders found").accessibilityIdentifier("noOrdersText")
            } else {
                List(model.orders) {
                    order in OrderCellView(order: order)
                }
            }
        }.task {
            await populateOrders()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        var config = Configuration()
        ContentView().environmentObject(
            CoffeeModel(
                webservice: Webservice(baseURL: config.environment.baseURL),
                orders: []
            )
        )
    }
}

struct OrderCellView: View {
    let order: Order

    var body: some View {
        HStack {
            VStack {
                Text(order.name).accessibilityIdentifier("orderNameText").bold()
                Text("\(order.coffeName) (\(order.size.rawValue)")
                    .accessibilityIdentifier("coffeeNameAndSizeText").opacity(
                        0.5
                    )
            }
            Spacer()
            Text(order.total as NSNumber, formatter: NumberFormatter.currency)
                .accessibilityIdentifier("coffeePriceText")
        }
    }
}
