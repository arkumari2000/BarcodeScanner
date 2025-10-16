//
//  ScannerView.swift
//  BarcodeScanner
//
//  Created by Archana Kumari on 16/10/25.
//

import SwiftUI

struct ScannerView: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> ScannerVC {
        ScannerVC(scannerDelegate: context.coordinator)
    }
    
    func updateUIViewController(_ uiViewController: ScannerVC, context: Context) {
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    final class Coordinator: NSObject, ScannerVCDelegate {

        func didFind(barcode: String) {
            print(barcode)
        }
        
        func didSurface(error: CameraError) {
            print(error)
        }
    }
}

#Preview {
    ScannerView()
}
