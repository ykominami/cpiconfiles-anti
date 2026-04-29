require 'digest'
require 'find'
require 'fileutils'
require 'fastimage'
require_relative '../domain/icon_file'
require_relative '../domain/icon_file_group'
require_relative '../domain/individual_snapshot'

module Service
  class ScannerService
    def initialize(global_table)
      @global_table = global_table
    end

    def scan(scan_target_directory_id, target_directory_path)
      raise StandardError, "Directory does not exist" unless Dir.exist?(target_directory_path)

      groups = {}

      Find.find(target_directory_path) do |path|
        next unless File.file?(path)
        next unless path.match?(/\.(png|svg)$/i)

        dir_path = File.dirname(path)
        filename = File.basename(path)
        
        prefix = extract_prefix(filename)
        sha256 = Digest::SHA256.file(path).hexdigest
        
        begin
          width, height = extract_dimensions(path)
        rescue => e
          raise StandardError, "Image parsing failed for #{path}: #{e.message}"
        end

        icon_file = Domain::IconFile.new(path, sha256, width, height)
        
        group_key = [dir_path, prefix]
        groups[group_key] ||= Domain::IconFileGroup.new(dir_path, prefix)
        groups[group_key].add_icon_file(icon_file)
      end

      prev_snapshot = @global_table.latest_snapshots[scan_target_directory_id]
      new_snapshot_id = prev_snapshot ? prev_snapshot.individual_snapshot_id + 1 : 1

      snapshot = Domain::IndividualSnapshot.new(
        scan_target_directory_id,
        new_snapshot_id,
        Time.now,
        groups.values
      )
      
      @global_table.update_snapshot(snapshot)
      snapshot
    end

    private

    def extract_prefix(filename)
      filename.sub(/[-_]?\d+x\d+\.(png|svg)$/i, '').sub(/\.(png|svg)$/i, '')
    end

    def extract_dimensions(path)
      # FastImageを利用して画像の実際のサイズを取得する
      size = FastImage.size(path)
      return size if size && size.size == 2

      # 取得できなかった場合はファイル名から推測
      if path.match(/(\d+)x(\d+)/)
        return [$1.to_i, $2.to_i]
      end
      
      [0, 0]
    end
  end
end
