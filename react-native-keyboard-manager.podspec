require "json"
package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "react-native-keyboard-manager"
  s.version      = package["version"]
  s.summary      = "iOS-only React Native TurboModule wrapper for IQKeyboardManager"
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.author       = { "Shad Ahmad" => "shad.ahmad0311@gmail.com" }
  s.platforms    = { :ios => "11.0" }

  # This module is iOS-only
  s.source       = { :path => "." }

  s.source_files = "ios/**/*.{h,m,mm}"
  s.requires_arc = true

  s.dependency "React-Core"
  s.dependency "IQKeyboardManager"
end
