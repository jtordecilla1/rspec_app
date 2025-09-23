require_relative "../request_helper"
require_relative "../lib/api"

RSpec.describe Api do
  describe ".films" do
    it "returns an array of films sorted by title" do
      # Mocking the HTTP request with a properly formatted JSON string
      mock_response = {
        "description" => [
          { "#TITLE" => "Spider-Man: No Way Home", "#ACTORS" => "Tom Holland, Zendaya", "#YEAR" => "2021" },
          { "#TITLE" => "Spider-Man: Into the Spider-Verse", "#ACTORS" => "Shameik Moore, Jake Johnson", "#YEAR" => "2018" }
        ]
      }.to_json

      expect(Net::HTTP).to receive(:get).with(kind_of(URI)).and_return(mock_response)

      # Expected result should be sorted (alphabetically)
      expect(Api.films).to eq(
        [
          "Spider-Man: Into the Spider-Verse, Shameik Moore, Jake Johnson, 2018",
          "Spider-Man: No Way Home, Tom Holland, Zendaya, 2021"
        ]
      )
    end
  end
end
