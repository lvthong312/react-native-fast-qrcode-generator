//
//  FastQRCodeGenerateImpl.swift
//  FastGenerateQrcode
//
//  Created by Thong Luong on 8/11/25.
//

import Foundation
import UIKit
func showAlert(title: String, message: String, viewController: UIViewController) {
    let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
    
    let okAction = UIAlertAction(title: "OK", style: .default)
    alert.addAction(okAction)
    
    viewController.present(alert, animated: true)
}
@objc public class FastGenerateQRCodeImpl: UIView {
  private var qrImageView = UIImageView()
  private var qrCode:String = ""
  private var currentCorrectionLevel:String = "M"
  private let ciContext = CIContext()
  public override init(frame: CGRect) {
    super.init(frame:frame)
    setupUI()
  }
  
  required init?(coder: NSCoder) {
    super.init(coder: coder)
    setupUI()
  }
  
  private func setupUI(){
    qrImageView.contentMode = .scaleAspectFit
    qrImageView.translatesAutoresizingMaskIntoConstraints = false
    addSubview(qrImageView)
    NSLayoutConstraint.activate([
      qrImageView.topAnchor.constraint(equalTo: topAnchor),
      qrImageView.leadingAnchor.constraint(equalTo: leadingAnchor),
      qrImageView.trailingAnchor.constraint(equalTo: trailingAnchor),
      qrImageView.bottomAnchor.constraint(equalTo: bottomAnchor)
    ])
  }
  func generateQrImage(from value: String,
                       size: CGFloat = 512,
                       correctionLevel: String = "M") -> UIImage? {
      guard let data = value.data(using: .utf8),
            let qrFilter = CIFilter(name: "CIQRCodeGenerator") else { return nil }

      qrFilter.setValue(data, forKey: "inputMessage")
      qrFilter.setValue(correctionLevel, forKey: "inputCorrectionLevel")

      guard let qrCIImage = qrFilter.outputImage else { return nil }

      let scaleX = size / qrCIImage.extent.size.width
      let scaleY = size / qrCIImage.extent.size.height
      let transformed = qrCIImage.transformed(by: CGAffineTransform(scaleX: scaleX, y: scaleY))
    let cgImage = ciContext.createCGImage(transformed, from: transformed.extent)!
      return UIImage(cgImage: cgImage)
  }
  private func regenerateQrImage(){
    if(!qrCode.isEmpty) {
      let size = min(bounds.width, bounds.height)
      qrImageView.image = generateQrImage(from: qrCode, size: size > 0 ? size : 400, correctionLevel: currentCorrectionLevel)
      
    }else {
      qrImageView.image = nil
    }
  }
  @objc public func setValue(value: String) {
      qrCode = value
      regenerateQrImage()
  }
  @objc public func setCorrectionLevel(value: String) {
    currentCorrectionLevel = value.uppercased()  // đảm bảo "L", "M", "Q", "H"
    regenerateQrImage()
  }
  public override func layoutSubviews() {
    super.layoutSubviews()
    regenerateQrImage()
  }
}
