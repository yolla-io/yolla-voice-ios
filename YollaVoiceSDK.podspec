# Copyright (c) 2026 Yolla Calls International OÜ. All rights reserved.
Pod::Spec.new do |s|
  s.name                = 'YollaVoiceSDK'
  s.version             = '0.2.1'
  s.summary             = 'Phone calls from an iOS app through the Yolla voice platform.'
  s.homepage            = 'https://github.com/yolla-io/yolla-voice-ios'
  s.license             = { :type => 'Commercial', :text => 'Proprietary software of Yolla Calls International OÜ, used only under a commercial license agreement. See https://github.com/yolla-io/yolla-voice-ios/blob/main/LICENSE' }
  s.author              = 'Yolla Calls International OÜ'
  s.source              = { :http => 'https://github.com/yolla-io/yolla-voice-ios/releases/download/0.2.1/YollaVoiceSDK.xcframework.zip', :sha256 => '70b4bd6a13353161034971b49b3fe28f85d74aafc415e68e56a87d182898a1b2' }
  s.platform            = :ios, '15.0'
  s.swift_versions      = ['5.9', '6.0']
  s.vendored_frameworks = 'YollaVoiceSDK.xcframework'
  # The binary links to exactly this WebRTC build.
  s.dependency 'WebRTC-lib', '155.0.0'
end
