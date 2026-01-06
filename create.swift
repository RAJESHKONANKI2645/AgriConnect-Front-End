//
//  create.swift
//  Agri Connect
//

import SwiftUI

struct CreateAccountView: View {

    // MARK: - Inputs
    @State private var fullName = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var acceptedTerms = false

    // MARK: - UI State
    @State private var isCreating = false
    @State private var errorMessage: String?

    // MARK: - Session
    @EnvironmentObject var session: SessionManager

    private let background = Color(red: 8/255, green: 17/255, blue: 28/255)
    private let accentStart = Color(red: 0/255, green: 200/255, blue: 150/255)
    private let accentEnd = Color(red: 3/255, green: 169/255, blue: 120/255)

    var body: some View {
        NavigationStack {
            ZStack {
                background.ignoresSafeArea()

                VStack(spacing: 20) {

                    Spacer().frame(height: 36)

                    // MARK: - Title
                    VStack(spacing: 8) {
                        Text("Create Account")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)

                        Text("Sign up to start using AgriRent")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.6))
                    }

                    // MARK: - Input Fields
                    VStack(spacing: 14) {
                        LabeledField(
                            label: "Full Name",
                            placeholder: "Enter your full name",
                            text: $fullName
                        )

                        LabeledField(
                            label: "Email",
                            placeholder: "Enter your email",
                            text: $email,
                            keyboard: .emailAddress
                        )

                        LabeledField(
                            label: "Phone",
                            placeholder: "Enter your phone",
                            text: $phone,
                            keyboard: .phonePad
                        )

                        PasswordField(
                            label: "Password",
                            placeholder: "Create a password",
                            text: $password,
                            showPassword: $showPassword
                        )
                    }
                    .padding(.horizontal, 28)

                    // MARK: - Terms
                    HStack(spacing: 10) {
                        Button {
                            acceptedTerms.toggle()
                        } label: {
                            Image(systemName: acceptedTerms ? "checkmark.square.fill" : "square")
                                .foregroundColor(accentStart)
                        }

                        Text("I agree to the Terms & Conditions")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.75))

                        Spacer()
                    }
                    .padding(.horizontal, 28)

                    // MARK: - Error
                    if let errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.system(size: 13))
                    }

                    // MARK: - Create Account Button
                    Button(action: createAccount) {
                        HStack {
                            Spacer()
                            if isCreating {
                                ProgressView()
                                    .tint(.white)
                            } else {
                                Text("Create Account")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                            Spacer()
                        }
                        .padding(.vertical, 14)
                        .background(
                            LinearGradient(
                                colors: [accentStart, accentEnd],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(12)
                        .padding(.horizontal, 28)
                    }
                    .disabled(!canCreate || isCreating)
                    .opacity(canCreate ? 1 : 0.6)

                    Spacer()

                    // MARK: - Login Link
                    HStack {
                        Text("Already have an account?")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.7))

                        NavigationLink("Log In", destination: LoginView())
                            .foregroundColor(accentStart)
                    }
                    .padding(.bottom, 28)
                }
            }
            .navigationBarHidden(true)
        }
        .preferredColorScheme(.dark)
        .textInputAutocapitalization(.never)
        .autocorrectionDisabled()
    }

    // MARK: - Validation
    private var canCreate: Bool {
        !fullName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !email.trimmingCharacters(in: .whitespaces).isEmpty &&
        !phone.trimmingCharacters(in: .whitespaces).isEmpty &&
        password.count >= 6 &&
        acceptedTerms
    }

    // MARK: - API CALL (FIXED & SAFE)
    private func createAccount() {
        guard canCreate else { return }

        isCreating = true
        errorMessage = nil

        let url = URL(string: "http://localhost/agrirent/signup.php")! // ⚠️ HTTP = ATS required
        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        // MARK: - Boundary
        let boundary = UUID().uuidString
        request.setValue(
            "multipart/form-data; boundary=\(boundary)",
            forHTTPHeaderField: "Content-Type"
        )

        // MARK: - FormData Body
        var body = Data()

        func appendFormField(_ name: String, _ value: String) {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(name)\"\r\n\r\n".data(using: .utf8)!)
            body.append("\(value)\r\n".data(using: .utf8)!)
        }

        appendFormField("fullName", fullName)
        appendFormField("email", email)
        appendFormField("phone", phone)
        appendFormField("password", password)

        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = body

        // MARK: - API Call
        URLSession.shared.dataTask(with: request) { data, _, error in
            DispatchQueue.main.async {
                isCreating = false
            }

            if let error = error {
                DispatchQueue.main.async {
                    errorMessage = error.localizedDescription
                }
                return
            }

            guard let data else {
                DispatchQueue.main.async {
                    errorMessage = "No response from server"
                }
                return
            }

            if let response = try? JSONDecoder().decode(RegisterResponse.self, from: data) {
                DispatchQueue.main.async {
                    if response.success {
                        session.login(email: email)   // ✅ Navigate to app
                    } else {
                        errorMessage = response.message
                    }
                }
            } else {
                DispatchQueue.main.async {
                    errorMessage = "Invalid server response"
                }
            }
        }.resume()
    }

}

// MARK: - API Response Model
struct RegisterResponse: Decodable {
    let success: Bool
    let message: String
}

// MARK: - Supporting Views

struct LabeledField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var keyboard: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.8))

            TextField(
                "",
                text: $text,
                prompt: Text(placeholder)
                    .foregroundColor(.white.opacity(0.45))
            )
            .keyboardType(keyboard)
            .foregroundColor(.white)
            .padding(14)
            .background(Color.white.opacity(0.04))
            .cornerRadius(10)
        }
    }
}

struct PasswordField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    @Binding var showPassword: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            Text(label)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.8))

            HStack {
                if showPassword {
                    TextField(
                        "",
                        text: $text,
                        prompt: Text(placeholder)
                            .foregroundColor(.white.opacity(0.45))
                    )
                    .foregroundColor(.white)
                } else {
                    SecureField(
                        "",
                        text: $text,
                        prompt: Text(placeholder)
                            .foregroundColor(.white.opacity(0.45))
                    )
                    .foregroundColor(.white)
                }

                Button {
                    showPassword.toggle()
                } label: {
                    Image(systemName: showPassword ? "eye.slash" : "eye")
                        .foregroundColor(.white.opacity(0.6))
                }
            }
            .padding(14)
            .background(Color.white.opacity(0.04))
            .cornerRadius(10)
        }
    }
}

// MARK: - Preview
#Preview {
    NavigationStack {
        CreateAccountView()
            .environmentObject(SessionManager())
    }
    .previewDevice("iPhone 14 Pro")
    .preferredColorScheme(.dark)
}
