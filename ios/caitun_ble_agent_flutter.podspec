#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint caitun_ble_agent_flutter.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'caitun_ble_agent_flutter'
  s.version          = '0.0.1'
  s.summary          = 'Flutter SDK for BLE device management and translation services.'
  s.description      = <<-DESC
Flutter SDK for BLE device management and translation services, providing device scanning, connection, voice recognition and translation features.
                       DESC
  s.homepage         = 'https://github.com/caitun/caitun_ble_agent_flutter'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Caitun' => 'dev@caitun.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform         = :ios, '15.6'
  
  # Privacy Manifest
  s.resource_bundles = {
    'caitun_ble_agent_flutter_privacy' => ['PrivacyInfo.xcprivacy']
  }

  # Flutter Framework does not contain a i386 slice.
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386',
    'FRAMEWORK_SEARCH_PATHS' => '$(inherited) $(PODS_XCFRAMEWORKS_BUILD_DIR)/caitun_ble_agent_flutter'
  }
  s.user_target_xcconfig = {
    'FRAMEWORK_SEARCH_PATHS' => '$(inherited) $(PODS_XCFRAMEWORKS_BUILD_DIR)/caitun_ble_agent_flutter'
  }
  s.swift_version = '5.0'

  # 三个独立的 xcframework
  s.vendored_frameworks = [
    'Frameworks/CaitunBleAgent.xcframework',
    'Frameworks/JLAudioUnitKit.xcframework',
    'Frameworks/Opus.xcframework'
  ]

  # 添加依赖的系统框架
  s.frameworks = 'CoreBluetooth', 'AudioToolbox', 'AVFoundation', 'CoreAudio'
end
