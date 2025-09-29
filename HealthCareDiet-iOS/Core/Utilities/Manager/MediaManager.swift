//
//  MediaManager.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 8/9/25.
//

import Foundation
import AVFoundation
import Photos
import SwiftUI

enum CameraPermissionType: String {
    case alway = "Forever"
    case rejected = "Rejected"
}

enum PhotoPermissionType: String {
    case limitedAccess = "Limited"
    case fullAccess = "Forever"
    case rejected = "Rejected"
}

protocol MediaManagerProtocol {
    func requestCameraPermission(completion: @escaping (CameraPermissionType) -> Void)
    func requestPhotoLibraryPermission(completion: @escaping (PhotoPermissionType) -> Void)
}

class MediaManager: NSObject, MediaManagerProtocol {
    static let shared = MediaManager()
    
    func requestCameraPermission(completion: @escaping (CameraPermissionType) -> Void) {
        let status = AVCaptureDevice.authorizationStatus(for: .video)
        
        switch status {
        case .authorized:
            completion(.alway)
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    completion(granted ? .alway : .rejected)
                }
            }
        default:
            completion(.rejected)
        }
    }
    
    func requestPhotoLibraryPermission(completion: @escaping (PhotoPermissionType) -> Void) {
        let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        
        switch status {
        case .authorized:
            completion(.fullAccess)
        case .limited:
            completion(.limitedAccess)
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization(for: .readWrite) { newStatus in
                DispatchQueue.main.async {
                    if newStatus == .authorized || newStatus == .limited {
                        completion(newStatus == .authorized ? .fullAccess : .limitedAccess)
                    } else {
                        completion(.rejected)
                    }
                }
            }
        default:
            completion(.rejected)
        }
    }
}

struct MediaManagerView: View {
    @State var cameraPermissonType: CameraPermissionType?
    @State var photoPermissonType: PhotoPermissionType?
    
   var body: some View {
       VStack(alignment: .leading, spacing: 20) {
           VStack(alignment: .leading, spacing: 10) {
               CommonButton("Request camera permission", action: {
                   MediaManager.shared.requestCameraPermission { result in
                       cameraPermissonType = result
                   }
               })
               Text("Camera permission: \(cameraPermissonType != nil ? cameraPermissonType?.rawValue ?? "" : "Unknown")")
           }
           VStack(alignment: .leading, spacing: 10) {
               CommonButton("Request photos library permission", action: {
                   MediaManager.shared.requestPhotoLibraryPermission { result in
                       photoPermissonType = result
                   }
               })
               Text("Photo permission: \(photoPermissonType != nil ? photoPermissonType?.rawValue ?? "" : "Unknown")")
           }
       }.padding(.horizontal, 12)
   }
}

#Preview {
   MediaManagerView()
}
