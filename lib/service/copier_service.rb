require 'fileutils'
require 'digest'
require_relative '../domain/copy_mapping'

module Service
  class CopierService
    def initialize(copy_mapping_table)
      @copy_mapping_table = copy_mapping_table
    end

    def copy(source_group, destination_directory)
      FileUtils.mkdir_p(destination_directory) unless Dir.exist?(destination_directory)

      source_group.icon_files.each do |icon_file|
        dest_path = File.join(destination_directory, File.basename(icon_file.file_path))
        FileUtils.cp(icon_file.file_path, dest_path)

        dest_sha256 = Digest::SHA256.file(dest_path).hexdigest
        if dest_sha256 != icon_file.sha256
          raise StandardError, "SHA256 mismatch for copied file: #{dest_path}"
        end
      end

      mapping = Domain::CopyMapping.new(
        group_id(source_group),
        destination_directory
      )
      @copy_mapping_table << mapping
    end

    private

    def group_id(group)
      "#{group.directory_path}/#{group.prefix}"
    end
  end
end
