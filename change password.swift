//
//  change password.swift
//  Agri Connect
//
//  Created by Mac-24 on 18/12/25.
//
import SwiftUI

struct ChangePasswordView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""

    @State private var showCurrent = false
    @State private var showNew = false
    @State private var showConfirm = false

    var body: some View {
        ZStack {
            // Background
            Color.black
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 24) {

                // MARK: - Header
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .font(.system(size: 18))
                    }

                    Spacer()

                    Text("Change Password")
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .semibold))

                    Spacer()
                }

                Spacer().frame(height: 10)

                // MARK: - Current Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("Current Password")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))

                    passwordField(
                        placeholder: "Enter your current password",
                        text: $currentPassword,
                        isVisible: $showCurrent
                    )
                }

                // MARK: - New Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("New Password")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))

                    passwordField(
                        placeholder: "Enter your new password",
                        text: $newPassword,
                        isVisible: $showNew
                    )
                }

                // MARK: - Confirm Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("Confirm New Password")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))

                    passwordField(
                        placeholder: "Confirm your new password",
                        text: $confirmPassword,
                        isVisible: $showConfirm
                    )
                }

                Spacer()

                // MARK: - Save Button
                Button {
                    // Call change-password API here
                    dismiss()
                } label: {
                    Text("Save Changes")
                        .foregroundColor(.black)
                        .font(.system(size: 16, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(14)
                }
            }
            .padding()
        }
        .navigationBarHidden(true)
    }

    // MARK: - Password Field
    func passwordField(
        placeholder: String,
        text: Binding<String>,
        isVisible: Binding<Bool>
    ) -> some View {
        HStack {
            if isVisible.wrappedValue {
                TextField(placeholder, text: text)
            } else {
                SecureField(placeholder, text: text)
            }

            Button {
                isVisible.wrappedValue.toggle()
            } label: {
                Image(systemName: isVisible.wrappedValue ? "eye.slash" : "eye")
                    .foregroundColor(.gray)
            }
        }
        .foregroundColor(.white)
        .padding()
        .background(Color.white.opacity(0.1))
        .cornerRadius(12)
    }
}

// MARK: - Preview
struct ChangePasswordView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            ChangePasswordView()
        }
        .previewDevice("iPhone 14 Pro")
        .preferredColorScheme(.dark)
    }
}


