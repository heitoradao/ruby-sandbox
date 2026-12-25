#!/usr/bin/env ruby

require 'dotenv/load'
require 'ruby_llm'

RubyLLM.configure do |config|
  config.ollama_api_base = ENV.fetch('OLLAMA_API_BASE', 'http://localhost:11434/v1')
end

RubyLLM::OpenTelemetry.enable

model = ENV.fetch('OLLAMA_EMBEDDING_MODEL', 'embeddinggemma-2')
text = ARGV.empty? ? 'Ruby é uma linguagem de programação dinâmica e expressiva.' : ARGV.join(' ')

embedding = RubyLLM.embed(text, model: model, provider: :ollama, assume_model_exists: true)

vector = embedding.vectors
puts "Modelo:     #{embedding.model}"
puts "Texto:      #{text}"
puts "Dimensões:  #{vector.length}"
# puts "Primeiros 8: #{vector.first(8).map { |v| v.round(5) }.inspect}"
puts "Array:      #{vector.map { _1.round(5)}.inspect}"
