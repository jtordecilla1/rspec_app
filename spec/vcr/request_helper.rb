ENV['RACK_ENV'] ||= 'test'
require 'vcr'
require 'webmock/rspec'
require 'rack/test'
require 'rspec'

def app
  Rack::Builder.parse_file('config.ru').first
end

def response
  last_response
end

VCR.configure do |c|
  c.cassette_library_dir = "spec/cassettes"
  c.hook_into :webmock
  c.configure_rspec_metadata!
  # allow localhost connections for rack-test or Sinatra
  c.ignore_localhost = true
end

RSpec.configure do |config|
  # if you hit external HTTP, block by default and use VCR
  WebMock.disable_net_connect!(allow_localhost: true)
  config.include Rack::Test::Methods
end
