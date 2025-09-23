RSpec.shared_examples "an object with an url" do
  describe "#to_url" do
    it "returns the class name and the id as the path" do
      # Use the existing subject (no need to create a new one)
      expect(subject.to_url)
        .to eq("https://example.com/#{subject.url_path_prefix}/#{subject.id}")
    end
  end
end
