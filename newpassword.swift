//
//  newpassword.swift
//  Agri Connect
//
//  Created by Mac-24 on 17/12/25.
//
import SwiftUI

struct ResetPasswordSuccessView: View {

    let email: String = ""

    // MARK: - Password Inputs
    @State private var newPassword = ""
    @State private var retypePassword = ""

    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 16/255, green: 24/255, blue: 40/255),
                    Color(red: 10/255, green: 16/255, blue: 28/255)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {

                // Back to Login
                HStack {
                    NavigationLink {
                        LoginView()
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(.white.opacity(0.7))

                            Text("Back to Login")
                                .foregroundColor(.white.opacity(0.7))
                                .font(.system(size: 14))
                        }
                    }

                    Spacer()
                }
                .padding(.top, 20)

                Spacer().frame(height: 20)

                // Title
                Text("Email Verified")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)

                // Success Card
                VStack(spacing: 16) {

                    ZStack {
                        Circle()
                            .fill(Color(red: 22/255, green: 187/255, blue: 137/255))
                            .frame(width: 60, height: 60)

                        Image(systemName: "checkmark")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                    }

                    Text("Your email has been successfully verified")
                        .multilineTextAlignment(.center)
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))

                    Text(email)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                }
                .padding(24)
                .frame(maxWidth: .infinity)
                .background(Color(red: 17/255, green: 46/255, blue: 51/255))
                .cornerRadius(16)

                Spacer().frame(height: 10)

                // MARK: - Create New Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("Create New Password")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 14))

                    SecureField("Enter new password", text: $newPassword)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .cornerRadius(12)
                }

                // MARK: - Retype Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("Retype Password")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 14))

                    SecureField("Re-enter password", text: $retypePassword)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .cornerRadius(12)
                }

                Spacer()

                // ✅ Create New Password → LoginView
                NavigationLink {
                    LoginView()
                } label: {
                    Text("Create New Password")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 22/255, green: 187/255, blue: 137/255))
                        .cornerRadius(12)
                }

                Spacer()
            }
            .padding(.horizontal, 24)
        }
        .navigationBarHidden(true)
        .navigationBarBackButtonHidden(true)
        .preferredColorScheme(.dark)
    }
}

// MARK: - Preview
struct ResetPasswordSuccessView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            ResetPasswordSuccessView()
        }
        .previewDevice("iPhone 14 Pro")
        .preferredColorScheme(.dark)
    }
}



