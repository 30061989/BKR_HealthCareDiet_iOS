//
//  Untitled.swift
//  HealthCareDiet_iOS
//
import SwiftUI

struct QuantityControlView: View {
    @Binding var cart: [CartItem]
    let dish: Dish
    
    private var currentQuantity: Int {
        cart.first { $0.dish.id == dish.id }?.quantity ?? 0
    }
    
    var body: some View {
        Group {
            if currentQuantity > 0 {
                HStack(spacing: 10) {
                    Button(action: {
                        decreaseQuantity()
                    }) {
                        Asset.Icons.icMinus.swiftUIImage
                            .frame(width: 24, height: 24)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .frame(width: 30, height: 30)
                    .contentShape(Rectangle())
                    
                    Text("\(currentQuantity)")
                        .frame(width: 30)
                        .font(.subheadline)
                        .foregroundColor(.black)
                    
                    Button(action: {
                        increaseQuantity()
                    }) {
                        Asset.Icons.icPlus.swiftUIImage
                            .frame(width: 24, height: 24)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .frame(width: 30, height: 30)
                    .contentShape(Rectangle())
                }
            } else {
                Button(action: {
                    addToCart()
                }) {
                    Asset.Icons.icPlus.swiftUIImage
                        .frame(width: 24, height: 24)
                }
                .buttonStyle(PlainButtonStyle())
                .frame(width: 30, height: 30)
                .contentShape(Circle())
            }
        }
    }
    
    private func addToCart() {
        withAnimation(.easeInOut(duration: 0.2)) {
            cart.append(CartItem(dish: dish, quantity: 1))
        }
    }
    
    private func increaseQuantity() {
        if let index = cart.firstIndex(where: { $0.dish.id == dish.id }) {
            withAnimation(.easeInOut(duration: 0.2)) {
                cart[index].quantity += 1
            }
        }
    }
    
    private func decreaseQuantity() {
        if let index = cart.firstIndex(where: { $0.dish.id == dish.id }) {
            withAnimation(.easeInOut(duration: 0.2)) {
                if cart[index].quantity > 1 {
                    cart[index].quantity -= 1
                } else {
                    cart.remove(at: index)
                }
            }
        }
    }
}
