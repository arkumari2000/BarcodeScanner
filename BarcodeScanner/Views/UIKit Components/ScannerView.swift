//
//  ScannerView.swift
//  BarcodeScanner
//
//  Created by Archana Kumari on 16/10/25.
//

import SwiftUI

struct ScannerView: UIViewControllerRepresentable {
    
    @Binding var scannedCode: String
    @Binding var alertItem: AlertItem?

    func makeUIViewController(context: Context) -> ScannerVC {
        ScannerVC(scannerDelegate: context.coordinator)
    }
    
    func updateUIViewController(_ uiViewController: ScannerVC, context: Context) {
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(scannerView: self)
    }
    
    final class Coordinator: NSObject, ScannerVCDelegate {
        
        private let scannerView: ScannerView
        
        init(scannerView: ScannerView) {
            self.scannerView = scannerView
        }

        func didFind(barcode: String) {
            scannerView.scannedCode = barcode
        }
        
        func didSurface(error: CameraError) {
            switch error {
            case .invalidDeviceInput:
                scannerView.alertItem = AlertContext().invalidDeviceType
            case .invalidScannedValue:
                scannerView.alertItem = AlertContext().invalidScanType
            }
        }
    }
}

#Preview {
    ScannerView(scannedCode: .constant("12323r43r43nrwenfsdc"),
                alertItem: .constant(AlertItem(title: "XYZ",
                                               message: "XYASA",
                                               button: .default(Text("OK")))))
}
