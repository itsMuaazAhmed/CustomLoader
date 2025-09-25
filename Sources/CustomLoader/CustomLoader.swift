// The Swift Programming Language
// https://docs.swift.org/swift-book

#if canImport(UIKit)
import UIKit

@available(iOS 13.0, *)
@MainActor
public final class CustomLoader {
    private static var overlay: UIView?

    public struct Config {
        public var imageName: String?     // optional image from assets
        public var showProgress: Bool     // optional progress bar
        public var message: String?       // optional label text
        
        public init(imageName: String? = nil,
                    showProgress: Bool = false,
                    message: String? = nil) {
            self.imageName = imageName
            self.showProgress = showProgress
            self.message = message
        }
    }
    
    private static var progressView: UIProgressView?
    private static var messageLabel: UILabel?
    private static var imageView: UIImageView?
    
    /// Show loader with given config
    public static func show(config: Config = Config()) {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return }
        if overlay != nil { return } // already showing
        
        let overlay = UIView(frame: window.bounds)
        overlay.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        // 1. Image loader
        if let name = config.imageName, let img = UIImage(named: name) {
            let imgView = UIImageView(image: img)
            imgView.contentMode = .scaleAspectFit
            imgView.widthAnchor.constraint(equalToConstant: 60).isActive = true
            imgView.heightAnchor.constraint(equalToConstant: 60).isActive = true
            stack.addArrangedSubview(imgView)
            imageView = imgView
            
            // rotation animation
            let rotation = CABasicAnimation(keyPath: "transform.rotation")
            rotation.fromValue = 0
            rotation.toValue = CGFloat.pi * 2
            rotation.duration = 1
            rotation.repeatCount = .infinity
            imgView.layer.add(rotation, forKey: "rotation")
        } else {
            // fallback: spinner
            let spinner = UIActivityIndicatorView(style: .large)
            spinner.startAnimating()
            stack.addArrangedSubview(spinner)
        }
        
        // 2. Progress bar
        if config.showProgress {
            let progress = UIProgressView(progressViewStyle: .default)
            progress.setProgress(0.0, animated: false)
            progress.widthAnchor.constraint(equalToConstant: 200).isActive = true
            stack.addArrangedSubview(progress)
            progressView = progress
        }
        
        // 3. Label
        if let msg = config.message {
            let label = UILabel()
            label.text = msg
            label.textColor = .white
            label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
            stack.addArrangedSubview(label)
            messageLabel = label
        }
        
        overlay.addSubview(stack)
        window.addSubview(overlay)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: overlay.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: overlay.centerYAnchor)
        ])
        
        self.overlay = overlay
    }
    
    /// Update progress bar
    public static func updateProgress(to value: Float) {
        progressView?.setProgress(value, animated: true)
    }
    
    /// Update message
    public static func updateMessage(_ text: String) {
        messageLabel?.text = text
    }
    
    /// Hide loader
    public static func hide() {
        overlay?.removeFromSuperview()
        overlay = nil
        progressView = nil
        messageLabel = nil
        imageView = nil
    }
}
#endif
