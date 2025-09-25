# CustomLoader

A lightweight and customizable iOS loading component built with Swift.  
Supports:
- 🔄 Rotating image loader (from assets)
- ⏳ Progress bar (0–100%)
- 📝 Optional status label  

Everything is optional — you can combine features as you like.

---

## 📦 Installation

### Swift Package Manager (SPM)

In **Xcode**:

1. Go to **File → Add Packages…**
2. Enter the repo URL:  

https://github.com/itsmuaazshmeed/CustomLoader.git

3. Choose **CustomLoader** and add it to your project.

Or, add it manually to your `Package.swift`:

```swift
dependencies: [
 .package(url: "https://github.com/yourusername/CustomLoader.git", from: "1.0.0")
]

Then add the library to your target:

.target(
    name: "MyApp",
    dependencies: ["CustomLoader"]
)
