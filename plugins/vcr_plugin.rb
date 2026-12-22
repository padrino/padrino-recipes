# VCR Plugin
#
# Adds VCR to your test config using webmock.
#
VCR = <<-CONF

VCR.configure do |c|
  c.cassette_library_dir = File.expand_path('../fixtures/', __FILE__)
  c.hook_into :webmock
  c.default_cassette_options = { record: :new_episodes }
end
CONF

test = fetch_component_choice(:test)
path = test == 'rspec' || test == 'cucumber' ? 'spec/spec_helper.rb' : 'test/test_config.rb'

target = destination_root(path)
unless File.exist?(target) && File.read(target).include?('VCR.configure')
  append_file target, VCR
end
require_dependencies 'vcr', 'webmock', group: :test
