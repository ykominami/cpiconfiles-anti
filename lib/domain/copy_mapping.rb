module Domain
  class CopyMapping
    attr_reader :source_group_id, :destination_group_id

    def initialize(source_group_id, destination_group_id)
      @source_group_id = source_group_id
      @destination_group_id = destination_group_id
    end
  end
end
