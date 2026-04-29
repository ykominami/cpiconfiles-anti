module Domain
  class GlobalIconFileGroupTable
    attr_reader :latest_snapshots

    def initialize
      @latest_snapshots = {}
    end

    def update_snapshot(snapshot)
      @latest_snapshots[snapshot.scan_target_directory_id] = snapshot
    end

    def all_groups
      @latest_snapshots.values.flat_map(&:icon_file_groups)
    end

    def find_groups(criteria = {})
      all_groups.select do |group|
        match = true
        match &&= group.prefix.include?(criteria[:prefix]) if criteria[:prefix]
        match
      end
    end
  end
end
