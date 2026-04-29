require 'json'
require 'time'
require_relative '../domain/individual_snapshot'
require_relative '../domain/icon_file_group'
require_relative '../domain/icon_file'
require_relative '../domain/copy_mapping'

module Service
  class PersistenceService
    def initialize(global_table, copy_mapping_table)
      @global_table = global_table
      @copy_mapping_table = copy_mapping_table
    end

    def save_state(file_path)
      data = {
        snapshots: @global_table.latest_snapshots.transform_values do |snap|
          {
            scan_target_directory_id: snap.scan_target_directory_id,
            individual_snapshot_id: snap.individual_snapshot_id,
            created_at: snap.created_at.to_s,
            icon_file_groups: snap.icon_file_groups.map do |group|
              {
                directory_path: group.directory_path,
                prefix: group.prefix,
                icon_files: group.icon_files.map do |file|
                  {
                    file_path: file.file_path,
                    sha256: file.sha256,
                    width: file.width,
                    height: file.height
                  }
                end
              }
            end
          }
        end,
        copy_mappings: @copy_mapping_table.map do |mapping|
          {
            source_group_id: mapping.source_group_id,
            destination_group_id: mapping.destination_group_id
          }
        end
      }

      File.write(file_path, JSON.pretty_generate(data))
    end

    def load_state(file_path)
      return unless File.exist?(file_path)

      begin
        data = JSON.parse(File.read(file_path), symbolize_names: true)

        @global_table.latest_snapshots.clear
        data[:snapshots]&.each do |k, snap_data|
          groups = snap_data[:icon_file_groups].map do |g_data|
            group = Domain::IconFileGroup.new(g_data[:directory_path], g_data[:prefix])
            g_data[:icon_files].each do |f_data|
              group.add_icon_file(
                Domain::IconFile.new(
                  f_data[:file_path],
                  f_data[:sha256],
                  f_data[:width],
                  f_data[:height]
                )
              )
            end
            group
          end

          snapshot = Domain::IndividualSnapshot.new(
            snap_data[:scan_target_directory_id],
            snap_data[:individual_snapshot_id],
            Time.parse(snap_data[:created_at]),
            groups
          )
          @global_table.update_snapshot(snapshot)
        end

        @copy_mapping_table.clear
        data[:copy_mappings]&.each do |m_data|
          @copy_mapping_table << Domain::CopyMapping.new(
            m_data[:source_group_id],
            m_data[:destination_group_id]
          )
        end
      rescue => e
        raise StandardError, "Failed to load state, data corrupted: #{e.message}"
      end
    end
  end
end
