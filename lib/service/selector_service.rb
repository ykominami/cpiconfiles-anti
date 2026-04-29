module Service
  class SelectorService
    def initialize(global_table, copy_mapping_table)
      @global_table = global_table
      @copy_mapping_table = copy_mapping_table
    end

    def list_groups(criteria = {})
      groups = @global_table.find_groups(criteria)
      { count: groups.size, groups: groups }
    end

    def select_random_group(required_sizes)
      candidates = @global_table.all_groups.select do |group|
        group.has_sizes?(required_sizes)
      end

      copied_source_keys = @copy_mapping_table.map(&:source_group_id)
      
      uncopied_candidates = candidates.reject do |group|
        copied_source_keys.include?(group_id(group))
      end

      raise StandardError, "No candidate groups found matching criteria" if uncopied_candidates.empty?

      uncopied_candidates.sample
    end

    private

    def group_id(group)
      "#{group.directory_path}/#{group.prefix}"
    end
  end
end
