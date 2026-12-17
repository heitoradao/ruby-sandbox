# frozen_string_literal: true

class CurrentTime < RubyLLM::Tool
  description "Retorna a data e hora atuais."

  def execute
    puts "[tool] current_time"
    Time.now.iso8601
  end
end
