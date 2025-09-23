require "net/http"
require "json"

class Api
  def self.films
    url = URI("https://imdb.iamidiotareyoutoo.com/search?q=Spiderman")
    response = Net::HTTP.get(url)
    films = JSON.parse(response)
    films['description']
      .map { |f| "#{f['#TITLE']}, #{f['#ACTORS']}, #{f['#YEAR']}" }
      .sort
  end
end