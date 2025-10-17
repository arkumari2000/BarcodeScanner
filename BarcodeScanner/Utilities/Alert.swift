//
//  Alert.swift
//  BarcodeScanner
//
//  Created by Archana Kumari on 17/10/25.
//

import SwiftUI

struct AlertItem: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let button: Alert.Button
}

struct AlertContext {
    let invalidDeviceType = AlertItem(title: "Invalid Device Type",
                                      message: "Something is wrong with the Camera. We are unable to capture the input",
                                      button: .default(Text("Ok")))
    let invalidScanType = AlertItem(title: "Invalid Scan Type",
                                      message: "The value scanner is not valid. This app scans EAN-8 and EAN-13.",
                                      button: .default(Text("Ok")))
}
