require "sinatra"
require_relative "lib/api"

set :dump_errors, false
set :raise_errors, true
set :show_exceptions, false

get "/" do
  Api.films.join("\n")
end