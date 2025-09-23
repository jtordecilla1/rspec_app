RSpec.shared_examples "an object with an id" do |klass|
  it "has an id" do
    # Create a basic instance with just an ID
    instance = klass.new(id: 1)
    expect(instance.id).to eq(1)
  end
end
