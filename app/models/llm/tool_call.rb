class Llm::ToolCall < ApplicationRecord
  self.table_name = "llm_tool_calls"

  acts_as_tool_call message_class: "Llm::Message",
                    message_foreign_key: :llm_message_id,
                    result_foreign_key: :llm_tool_call_id
end
