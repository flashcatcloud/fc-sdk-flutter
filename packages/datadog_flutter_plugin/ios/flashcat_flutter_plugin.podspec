#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint flashcat_flutter_plugin.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'flashcat_flutter_plugin'
  s.version          = '0.2.2'
  s.summary          = 'Instrument your application with Datadog.'
  s.description      = <<-DESC
Instrument your application with Datadog.
                       DESC
  s.homepage         = 'https://datadoghq.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Datadog' => 'info@datadoghq.com' }
  s.source           = { :path => '.' }
  s.source_files = 'flashcat_flutter_plugin/Sources/**/*'
  s.static_framework = true
  s.dependency 'Flutter'
  s.dependency 'FlashcatCore', '~> 0.10.0'
  # Logs are not supported in v1 (FlashCat ingest does not accept Logs yet).
  # Use the no-op Logs variant so the API compiles but sends nothing. Matches
  # the SPM Package.swift, which links the FlashcatLogs-NoOp product.
  s.dependency 'FlashcatLogs-NoOp', '~> 0.10.0'
  s.dependency 'FlashcatRUM', '~> 0.10.0'
  s.dependency 'FlashcatInternal', '~> 0.10.0'
  s.dependency 'FlashcatCrashReporting', '~> 0.10.0'
  s.dependency 'DictionaryCoder', '1.2.0'
  s.platform = :ios, '12.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.1'
end
