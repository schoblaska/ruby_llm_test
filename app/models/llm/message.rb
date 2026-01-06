class Llm::Message < ApplicationRecord
  self.table_name = "llm_messages"

  acts_as_message chat_class: "Llm::Chat",
                  chat_foreign_key: :llm_chat_id,
                  tool_call_class: "Llm::ToolCall",
                  tool_calls_foreign_key: :llm_message_id,
                  model_class: "Llm::Model",
                  model_foreign_key: :llm_model_id

  has_many_attached :attachments
end
