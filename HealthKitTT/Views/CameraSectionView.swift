//
//  CameraSectionView.swift
//  HealthKitTT
//
//  Created by Timothy Terrance on 5/27/26.
//

import SwiftUI
import UIKit

struct CameraSectionView: View {
    @State private var selectedImage: UIImage?
    @State private var showingImagePicker = false
    @State private var pickerSourceType: UIImagePickerController.SourceType = .photoLibrary

    private var isCameraAvailable: Bool {
        UIImagePickerController.isSourceTypeAvailable(.camera)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Image(systemName: "camera.circle.fill")
                    .font(.title2)
                    .foregroundColor(.blue)

                Text("Camera")
                    .font(.headline)

                Spacer()
            }

            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray5))
                    .frame(height: 220)

                if let selectedImage {
                    Image(uiImage: selectedImage)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 220)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                } else {
                    VStack(spacing: 10) {
                        Image(systemName: "photo")
                            .font(.system(size: 42))
                            .foregroundColor(.gray)

                        Text("No image selected")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
            }

            HStack(spacing: 12) {
                Button {
                    pickerSourceType = .camera
                    showingImagePicker = true
                } label: {
                    Label("Camera", systemImage: "camera.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .disabled(!isCameraAvailable)

                Button {
                    pickerSourceType = .photoLibrary
                    showingImagePicker = true
                } label: {
                    Label("Library", systemImage: "photo.on.rectangle")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }

            if !isCameraAvailable {
                Text("Camera is not available in this environment.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
        .sheet(isPresented: $showingImagePicker) {
            ImagePickerView(sourceType: pickerSourceType, selectedImage: $selectedImage)
        }
    }
}

#Preview {
    CameraSectionView()
        .padding()
}
