require 'bundler/setup'
Bundler.require
require 'sinatra/reloader' if development?
require './models.rb'

require "dotenv/load"
require "openai"

client = OpenAI::Client.new(access_token: ENV.fetch("OPENAI_API_KEY"))

get '/' do
  erb :index
end

post "/chat" do
  prompt = params[:prompt].to_s.strip

  res = client.chat(
    parameters: {
      model: "gpt-4o-mini",
      messages: [
        { role: "user", content: prompt }
      ]
    }
  )

  @answer = res.dig("choices", 0, "message", "content").to_s
  erb :result
end
