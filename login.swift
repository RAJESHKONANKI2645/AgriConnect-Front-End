//
// login.swift
// Agri Connect
//
import SwiftUI

struct LoginView: View {

    // MARK: - Inputs
    @State private var emailOrPhone = ""
    @State private var password = ""
    @State private var showPassword = false

    // MARK: - UI State
    @State private var isLoading = false
    @State private var errorMessage: String?

    // MARK: - Session
    @EnvironmentObject var session: SessionManager

    var body: some View {
        NavigationStack {
            ZStack {

                // MARK: - Background
                LinearGradient(
                    colors: [
                        Color(red: 10/255, green: 18/255, blue: 35/255),
                        Color(red: 7/255, green: 12/255, blue: 25/255)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 26) {

                    Spacer().frame(height: 70)

                    // MARK: - Title
                    Text("Welcome Back")
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundColor(.white)

                    Text("Log in to your Agri Rent account")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)

                    // MARK: - Input Fields
                    VStack(spacing: 18) {

                        // Email / Phone
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Email or Phone")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)

                            TextField("Enter your email or phone", text: $emailOrPhone)
                                .padding()
                                .foregroundColor(.white)
                                .background(Color.white.opacity(0.08))
                                .cornerRadius(12)
                                .autocapitalization(.none)
                        }

                        // Password
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Password")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)

                            HStack {
                                if showPassword {
                                    TextField("Enter your password", text: $password)
                                        .foregroundColor(.white)
                                } else {
                                    SecureField("Enter your password", text: $password)
                                        .foregroundColor(.white)
                                }

                                Button {
                                    showPassword.toggle()
                                } label: {
                                    Image(systemName: showPassword ? "eye.slash" : "eye")
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding()
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(12)
                        }
                    }

                    // MARK: - Error Message
                    if let errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.system(size: 13))
                    }

                    // MARK: - Forgot Password
                    HStack {
                        Spacer()
                        NavigationLink {
                            ResetPasswordView()
                        } label: {
                            Text("Forgot Password?")
                                .font(.system(size: 13))
                                .foregroundColor(.green)
                        }
                    }

                    // MARK: - Login Button
                    Button {
                        login()
                    } label: {
                        if isLoading {
                            ProgressView().tint(.white)
                        } else {
                            Text("Log In")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(red: 22/255, green: 187/255, blue: 137/255))
                    .cornerRadius(14)

                    // MARK: - Sign Up
                    HStack(spacing: 6) {
                        Text("Don't have an account?")
                            .foregroundColor(.gray)
                            .font(.system(size: 13))

                        NavigationLink {
                            CreateAccountView()
                        } label: {
                            Text("Sign Up")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.green)
                        }
                    }

                    Spacer()
                }
                .padding(.horizontal, 26)
            }
            .preferredColorScheme(.dark)
        }
    }

    // MARK: - LOGIN API CALL
    private func login() {

        // ❌ Empty field check
        guard !emailOrPhone.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter email/phone and password"
            return
        }

        errorMessage = nil
        isLoading = true

        let url = URL(string: "http://localhost/agrirent/login.php")! // ⚠️ Change if needed
        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let boundary = UUID().uuidString
        request.setValue(
            "multipart/form-data; boundary=\(boundary)",
            forHTTPHeaderField: "Content-Type"
        )

        var body = Data()

        func append(_ name: String, _ value: String) {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(name)\"\r\n\r\n".data(using: .utf8)!)
            body.append("\(value)\r\n".data(using: .utf8)!)
        }

        append("emailOrPhone", emailOrPhone)
        append("password", password)

        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = body

        URLSession.shared.dataTask(with: request) { data, _, error in
            DispatchQueue.main.async {
                isLoading = false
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

            if let response = try? JSONDecoder().decode(LoginResponse.self, from: data) {
                DispatchQueue.main.async {
                    if response.success, let email = response.email {
                        session.login(email: email)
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

// MARK: - Login Response Model
struct LoginResponse: Decodable {
    let success: Bool
    let message: String
    let email: String?
}

// MARK: - Preview
#Preview {
    NavigationStack {
        LoginView()
            .environmentObject(SessionManager())
    }
    .previewDevice("iPhone 14 Pro")
    .preferredColorScheme(.dark)
}
