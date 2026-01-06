//
//  confirmbooking4.swift
//  Agri Connect
//
//  Created by Mac-24 on 03/01/26.
//
import SwiftUI

struct ConfirmBookingRotavatorView: View {

    enum PaymentMethod {
        case upi
    }

    @State private var selectedPayment: PaymentMethod = .upi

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

                VStack {

                    // MARK: - Header
                    HStack {
                        Text("Confirm Booking")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))
                        Spacer()
                    }
                    .padding()

                    ScrollView {
                        VStack(spacing: 16) {

                            // MARK: - Equipment Card
                            card {
                                HStack {
                                    Image("rotavator")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 60, height: 60)
                                        .cornerRadius(10)

                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Rotavator RT-250")
                                            .foregroundColor(.white)
                                            .font(.system(size: 15, weight: .semibold))
                                        Text("Soil Equipment")
                                            .foregroundColor(.gray)
                                            .font(.system(size: 13))
                                        Text("₹1800 /day × 1 day")
                                            .foregroundColor(.green)
                                            .font(.system(size: 13, weight: .bold))
                                    }
                                    Spacer()
                                }
                            }

                            // MARK: - Booking Details
                            card {
                                sectionTitle("Booking Details")

                                detailRow(
                                    "calendar",
                                    "Rental Period",
                                    "2025-11-03 to 2025-11-04"
                                )
                                detailRow(
                                    "clock",
                                    "Pickup Time",
                                    "09:00 AM"
                                )
                                detailRow(
                                    "location",
                                    "Delivery Address",
                                    "CB-Road, 2nd Street, Tirupati, Andhra Pradesh"
                                )
                                detailRow(
                                    "person",
                                    "Contact",
                                    "Shiva • 9182323467"
                                )
                            }

                            // MARK: - Payment Method
                            card {
                                sectionTitle("Payment Method")

                                paymentRow(
                                    title: "UPI",
                                    subtitle: "PhonePe, GPay, Paytm",
                                    method: .upi
                                )
                            }

                            // MARK: - Payment Summary
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Payment Summary")
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .semibold))

                                priceRow("Equipment Rental", "₹1800")
                                priceRow("Delivery Fee", "₹200")
                                priceRow("Service Fee", "₹100")

                                Divider().background(Color.white.opacity(0.1))

                                priceRow(
                                    "Amount to Pay Now",
                                    "₹2100",
                                    total: true
                                )
                                priceRow(
                                    "Security Deposit (Pay on Delivery)",
                                    "₹2000",
                                    highlight: true
                                )
                            }
                            .padding()

                            // MARK: - Terms
                            (
                                Text("By confirming, you agree to our ")
                                    .foregroundColor(.gray)
                                +
                                Text("Terms & Conditions")
                                    .foregroundColor(.green)
                                +
                                Text(" and ")
                                    .foregroundColor(.gray)
                                +
                                Text("Cancellation Policy")
                                    .foregroundColor(.green)
                            )
                            .font(.system(size: 12))
                        }
                    }

                    // MARK: - Pay Button
                    NavigationLink {
                        BookingConfirmedRotavatorView()
                    } label: {
                        Text("Pay ₹2100 & Confirm")
                            .foregroundColor(.white)
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(14)
                    }
                    .padding()
                }
            }
        }
    }

    // MARK: - Components

    func card<Content: View>(
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            content()
        }
        .padding()
        .background(Color.white.opacity(0.08))
        .cornerRadius(16)
    }

    func sectionTitle(_ title: String) -> some View {
        Text(title)
            .foregroundColor(.white)
            .font(.system(size: 15, weight: .semibold))
    }

    func detailRow(
        _ icon: String,
        _ title: String,
        _ value: String
    ) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .foregroundColor(.green)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .foregroundColor(.gray)
                    .font(.system(size: 13))
                Text(value)
                    .foregroundColor(.white)
                    .font(.system(size: 14))
            }
        }
    }

    func paymentRow(
        title: String,
        subtitle: String,
        method: PaymentMethod
    ) -> some View {
        Button {
            selectedPayment = method
        } label: {
            HStack {
                VStack(alignment: .leading) {
                    Text(title)
                        .foregroundColor(.white)
                    Text(subtitle)
                        .foregroundColor(.gray)
                        .font(.system(size: 12))
                }
                Spacer()
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
            }
            .padding()
            .background(Color.green.opacity(0.15))
            .cornerRadius(12)
        }
    }

    func priceRow(
        _ title: String,
        _ value: String,
        highlight: Bool = false,
        total: Bool = false
    ) -> some View {
        HStack {
            Text(title)
                .foregroundColor(highlight ? .orange : .gray)
            Spacer()
            Text(value)
                .foregroundColor(total ? .green : .white)
                .fontWeight(total ? .bold : .regular)
        }
    }
}

// MARK: - Preview
struct ConfirmBookingRotavatorView_Previews: PreviewProvider {
    static var previews: some View {
        ConfirmBookingRotavatorView()
            .previewDevice("iPhone 14 Pro")
    }
}

