require_relative "../request_helper"

RSpec.describe "API requests" do
    describe "/GET" do
      it "returns a list of films" do # alternatively use :vcr
        # Alternative syntax
        VCR.use_cassette("spiderman_api") do
          get "/"
          expect(response).to be_ok

          expected_films = [
            "Italian Spiderman, David Ashby, Chris Asimos, 2007",
            "Spider-Man, Tobey Maguire, Kirsten Dunst, 2002",
            "Spider-Man: Across the Spider-Verse, Shameik Moore, Hailee Steinfeld, 2023",
            "Spider-Man: Brand New Day, Mark Ruffalo, Tom Holland, 2026",
            "Spider-Man: No Way Home, Tom Holland, Zendaya, 2021",
            "Spiderman the Verse, Brandon Glasco, Joshua Gray, 2019",
            "The Amazing Spider-Man 2, Andrew Garfield, Emma Stone, 2014",
            "The Amazing Spider-Man, Andrew Garfield, Emma Stone, 2012"
          ]

          expected_films.each do |film|
            expect(response.body).to include(film)
          end

          expected_body = expected_films.join("\n")
          expect(response.body).to eq(expected_body)
        end
      end
    end
end
