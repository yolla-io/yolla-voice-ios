# Copyright (c) 2026 Yolla Calls International OÜ. All rights reserved.
Pod::Spec.new do |s|
  s.name                = 'YollaVoiceSDK'
  s.version             = '0.3.0'
  s.summary             = 'Phone calls from an iOS app through the Yolla voice platform.'
  s.homepage            = 'https://github.com/yolla-io/yolla-voice-ios'
  s.license             = { :type => 'Commercial', :text => 'Proprietary software of Yolla Calls International OÜ, used only under a commercial license agreement. See https://github.com/yolla-io/yolla-voice-ios/blob/main/LICENSE' }
  s.author              = 'Yolla Calls International OÜ'
  s.source              = { :http => 'https://github.com/yolla-io/yolla-voice-ios/releases/download/0.3.0/YollaVoiceSDK.xcframework.zip', :sha256 => '10daebe70002f5fcd35128e0295364e8c967590085c7a472bbf1469c42a7edea' }
  s.platform            = :ios, '15.0'
  s.swift_versions      = ['5.9', '6.0']
  s.vendored_frameworks = 'YollaVoiceSDK.xcframework'
  # The binary links to exactly this WebRTC build.
  s.dependency 'WebRTC-lib', '155.0.0'
end
