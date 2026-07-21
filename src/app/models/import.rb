class Import < ApplicationRecord
  belongs_to :asset

  scope :newest_first, -> { order(created_at: :desc) }

  def format
    begin
      data = JSON.parse(json_data)
    rescue
      data = {}
    end
    processor_summary = data["ProcessorSummary"] || {}
    memory_summary = data["MemorySummary"] || {}
    memory = if memory_summary["TotalSystemMemoryGiB"]
      "#{memory_summary["TotalSystemMemoryGiB"]}GiB"
    else
      "Not Found"
    end
    {
      cores: processor_summary["CoreCount"] || "Not found",
      processor_name: processor_summary["Model"] || "Not found",
      processor_count: processor_summary["Count"] || "Not found",
      memory: memory,
      model: data["Model"] || "Not found",
      serial_number: data["SerialNumber"] || "Not found",
      manufacturer: data["Manufacturer"] || "Not found",
      id: data["Id"] || "Not found",
      led: data["IndicatorLED"] || "Not found",
      description: data["Description"] || "Not found",
      import_time: created_at.to_s
    }
  end
end
