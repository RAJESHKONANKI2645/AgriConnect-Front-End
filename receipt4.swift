//
//  receipt4.swift
//  Agri Connect
//
//  Created by Mac-24 on 03/01/26.
//
import SwiftUI

struct ReceiptRotavatorView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var goToHome = false

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 15/255, green: 23/255, blue: 42/255),
                        Color(red: 10/255, green: 15/255, blue: 30/255)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 0) {

                    // MARK: - Header
                    HStack {
                        Spacer()
                        Text("Receipt")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))
                        Spacer()
                    }
                    .padding()

                    ScrollView {
                        VStack(alignment: .leading, spacing: 20) {

                            // MARK: - Title
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Booking Confirmed!")
                                    .foregroundColor(.white)
                                    .font(.system(size: 22, weight: .bold))

                                Text("Your booking is confirmed and you'll receive a notification when the equipment is ready.")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 14))
                            }

                            infoSection("Booking ID", "BKRT25001")
                            infoSection("Equipment", "Rotavator RT-250")

                            // MARK: - Rental Period
                            VStack(alignment: .leading, spacing: 8) {
                                sectionTitle("Rental Period")
                                Text("2025-11-03 to 2025-11-04")
                                    .foregroundColor(.white)
                                Text("1 day")
                                    .foregroundColor(.gray)
                                Text("Pickup: 09:00 AM")
                                    .foregroundColor(.gray)
                            }

                            infoSection(
                                "Delivery Address",
                                "CB-Road, 2nd Street, Tirupati, Andhra Pradesh"
                            )

                            infoSection(
                                "Contact",
                                "Shiva • 9182323467"
                            )

                            // MARK: - Payment Summary
                            VStack(alignment: .leading, spacing: 8) {
                                sectionTitle("Payment Summary")
                                Text("Total Paid ₹2100")
                                    .foregroundColor(.white)
                                Text("Security Deposit ₹1500 (Due on Delivery)")
                                    .foregroundColor(.gray)
                            }

                            // MARK: - Important Information
                            VStack(alignment: .leading, spacing: 8) {
                                sectionTitle("Important Information")
                                Text(
                                    "Please carry a valid ID during delivery. Inspect the equipment before use. The security deposit will be refunded within 48 hours after return."
                                )
                                .foregroundColor(.gray)
                                .font(.system(size: 14))
                            }

                            // MARK: - Back to Home
                            Button {
                                goToHome = true
                            } label: {
                                Text("Back to Home")
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.white.opacity(0.08))
                                    .cornerRadius(14)
                            }
                            .padding(.top, 10)
                        }
                        .padding()
                    }

                    // MARK: - Navigation Trigger
                    NavigationLink(
                        destination: AgriRentAppView()
                            .navigationBarBackButtonHidden(true),
                        isActive: $goToHome
                    ) {
                        EmptyView()
                    }
                }
            }
        }
    }

    // MARK: - Components

    func sectionTitle(_ text: String) -> some View {
        Text(text)
            .foregroundColor(.white)
            .font(.system(size: 16, weight: .semibold))
    }

    func infoSection(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            sectionTitle(title)
            Text(value)
                .foregroundColor(.white)
        }
    }
}

// MARK: - Preview
struct ReceiptRotavatorView_Previews: PreviewProvider {
    static var previews: some View {
        ReceiptRotavatorView()
            .previewDevice("iPhone 14 Pro")
    }
}

