#!/usr/bin/env ruby
# Calcula e mostra o embeddings de imagem [texto]

require 'dotenv/load'
require 'ruby_llm'

RubyLLM.configure do |config|
  config.ollama_api_base = ENV.fetch('OLLAMA_API_BASE', 'http://localhost:11434/v1')
end

model = ENV.fetch('OLLAMA_IMAGE_EMBEDDING_MODEL') do
  abort 'Defina OLLAMA_IMAGE_EMBEDDING_MODEL com um modelo de embedding multimodal do Ollama.'
end

image = ARGV.fetch(0) { abort "Uso: #{$PROGRAM_NAME} caminho/da/imagem.png [texto opcional]" }
abort "Arquivo não encontrado: #{image}" unless File.exist?(image)
text = ARGV[1..]&.join(' ').to_s

embedding = RubyLLM.embed(text,
                          model: model,
                          provider: :ollama,
                          assume_model_exists: true,
                          with: image)

vector = embedding.vectors
h = {
  model: embedding.model,
  timestamp: Time.now,
  file: image,
  embedding: vector
}
j = JSON.generate h
puts j

# puts "#{vector.map { |v| v.round(5) }.inspect}"
