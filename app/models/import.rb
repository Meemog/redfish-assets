class Import < ApplicationRecord
  belongs_to :asset

  scope :newest_first, -> { order(created_at: :desc) }

  def format
    data = JSON.parse(json_data)
    processor_summary = data["ProcessorSummary"]
    {
      cores: processor_summary["CoreCount"],
      processor_name: processor_summary["Model"],
      processor_count: processor_summary["Count"],
      memory: data["MemorySummary"]["TotalSystemMemoryGiB"],
      model: data["Model"],
      serial_number: data["SerialNumber"],
      manufacturer: data["Manufacturer"],
      id: data["Id"],
      led: data["IndicatorLED"],
      description: data["Description"],
      import_time: created_at.to_s
    }
  end
end
