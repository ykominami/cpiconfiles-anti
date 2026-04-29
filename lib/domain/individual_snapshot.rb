module Domain
  class IndividualSnapshot
    attr_reader :scan_target_directory_id, :individual_snapshot_id, :created_at, :icon_file_groups

    def initialize(scan_target_directory_id, individual_snapshot_id, created_at, icon_file_groups)
      @scan_target_directory_id = scan_target_directory_id
      @individual_snapshot_id = individual_snapshot_id
      @created_at = created_at
      @icon_file_groups = icon_file_groups
    end
  end
end
