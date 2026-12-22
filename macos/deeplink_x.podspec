#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint deeplink_x.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'deeplink_x'
  s.version          = '2.10.0'
  s.summary          = 'MacOS implementation of deeplink_x'
  s.description      = <<-DESC
MacOS implementation of deeplink_x
                       DESC
  s.homepage         = 'https://github.com/DeepLinkX/DeeplinkX'
  s.license          = { :type => 'MIT', :file => '../LICENSE' }
  s.author           = { 'Parham Hatanian' => 'parham.dev@gmail.com' }

  s.source           = { :path => '.' }
  s.source_files = 'deeplink_x/Sources/deeplink_x/**/*'

  s.dependency 'FlutterMacOS'

  s.platform = :osx, '12.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.swift_version = '5.0'
end
