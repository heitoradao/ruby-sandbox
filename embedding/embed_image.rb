#!/usr/bin/env ruby

require 'dotenv/load'
require 'ruby_llm'

RubyLLM.configure do |config|
  config.ollama_api_base = ENV.fetch('OLLAMA_API_BASE', 'http://localhost:11434/v1')
end

# O embeddinggemma só aceita texto; para imagens é preciso um modelo multimodal.
model = ENV.fetch('OLLAMA_IMAGE_EMBEDDING_MODEL') do
  abort 'Defina OLLAMA_IMAGE_EMBEDDING_MODEL com um modelo de embedding multimodal do Ollama.'
end

image = ARGV.fetch(0) { abort "Uso: #{$PROGRAM_NAME} caminho/da/imagem.png [texto opcional]" }
abort "Arquivo não encontrado: #{image}" unless File.exist?(image)
text = ARGV[1..]&.join(' ').to_s

embedding = RubyLLM.embed(text, model: model, provider: :ollama, assume_model_exists: true, with: image)

vector = embedding.vectors
puts "Modelo:      #{embedding.model}"
puts "Imagem:      #{image}"
puts "Dimensões:   #{vector.length}"
puts "Primeiros 8: #{vector.map { |v| v.round(5) }.inspect}"
