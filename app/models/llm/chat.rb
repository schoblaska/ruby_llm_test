class Llm::Chat < ApplicationRecord
  self.table_name = "llm_chats"

  acts_as_chat message_class: "Llm::Message",
               messages_foreign_key: :llm_chat_id,
               model_class: "Llm::Model",
               model_foreign_key: :llm_model_id
end
