# frozen_string_literal: true

class Calculator < RubyLLM::Tool
  description "Realiza uma operação aritmética entre dois números."
  parameter :operation, description: "add, subtract, multiply ou divide"
  parameter :a, type: :number, description: "Primeiro operando"
  parameter :b, type: :number, description: "Segundo operando"

  def execute(operation:, a:, b:)
    puts "[tool] calculator(#{operation}, #{a}, #{b})"
    case operation
    when "add" then a + b
    when "subtract" then a - b
    when "multiply" then a * b
    when "divide" then b.zero? ? { error: "divisão por zero" } : a.to_f / b
    else { error: "operação desconhecida" }
    end
  end
end

