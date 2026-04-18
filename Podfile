platform :ios, '15.0'
install! 'cocoapods', :warn_for_unused_master_specs_repo => false
inhibit_all_warnings!

target 'DetectionAlarmSettingsDemo' do
  pod 'Masonry', '~> 1.1'
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
    end
  end
end
