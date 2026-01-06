task test_ruby_llm: :environment do
  puts "Testing RubyLLM.chat with unknown model"

  chat = RubyLLM.chat(
    model: "anthropic/claude-opus-4.5",
    provider: :openrouter,
    assume_model_exists: true
  )

  puts chat.ask("hi").content

  puts "Testing Llm::Chat with known model"

  chat = Llm::Chat.create!(model: "google/gemini-2.5-flash")

  puts chat.ask("hi").content

  puts "Testing Llm::Chat with unknown model"

  chat = Llm::Chat.create!(
    model: "anthropic/claude-opus-4.5",
    provider: :openrouter,
    assume_model_exists: true
  )

  puts chat.ask("hi").content
end
