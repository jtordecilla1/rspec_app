require "rails_helper"
require_relative "./shared_examples/to_url.rb"
require_relative "./shared_examples/has_id.rb"

RSpec.describe User do
  subject { described_class.new(id: 1) }

  it_behaves_like "an object with an id", User
  it_behaves_like "an object with an url"
end
