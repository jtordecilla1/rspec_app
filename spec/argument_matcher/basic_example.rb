RSpec.describe "Constraining a message expectation using with" do
  let(:dbl) { double }

  context "with a matching expectation" do
    before { expect(dbl).to receive(:foo).with(1, anything, /bar/) }

    it "passes when the args match" do
      dbl.foo(1, nil, "barn")
    end
  end

  context "with non-matching args" do
    it "fails when the args don't match" do
      # Use allow instead of expect - it doesn't set up a "must be called" expectation
      # but still enforces the argument constraints
      allow(dbl).to receive(:foo).with(1, anything, /bar/)

      # This should raise an error because "other" doesn't match /bar/
      expect {
        dbl.foo(1, 2, "other")
      }.to raise_error(RSpec::Mocks::MockExpectationError)
    end
  end
end
