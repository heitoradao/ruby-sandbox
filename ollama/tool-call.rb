#!/usr/bin/env ruby

require 'dotenv/load'
require "ruby_llm"
require_relative 'current_time'
require_relative 'calculator'
# require_relative 'tools'

RubyLLM.configure do |config|
  config.ollama_api_base = ENV.fetch("OLLAMA_API_BASE", "http://localhost:11434/v1")
  #config.max_time_??? = 1800
end


model = ENV.fetch("OLLAMA_MODEL", #"granite4.2")
                  "gemma4")
chat = RubyLLM.chat(model: model, provider: :ollama, assume_model_exists: true)
chat.with_tools(Calculator, CurrentTime)

puts chat.ask("Quanto é 1234 * 5678? E que horas são agora?").content

