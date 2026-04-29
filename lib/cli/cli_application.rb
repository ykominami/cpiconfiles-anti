require 'optparse'
require_relative '../domain/global_icon_file_group_table'
require_relative '../service/scanner_service'
require_relative '../service/selector_service'
require_relative '../service/copier_service'
require_relative '../service/persistence_service'

module Cli
  class CliApplication
    DATA_FILE = "manager_data.json"

    def initialize
      @global_table = Domain::GlobalIconFileGroupTable.new
      @copy_mapping_table = []
      @persistence_service = Service::PersistenceService.new(@global_table, @copy_mapping_table)
      
      @persistence_service.load_state(DATA_FILE)

      @scanner_service = Service::ScannerService.new(@global_table)
      @selector_service = Service::SelectorService.new(@global_table, @copy_mapping_table)
      @copier_service = Service::CopierService.new(@copy_mapping_table)
    end

    def run(args)
      command = args.shift

      case command
      when 'scan'
        target_dir = args.shift
        unless target_dir
          puts "Usage: scan <directory>"
          return
        end
        target_id = target_dir.hash.abs
        begin
          snapshot = @scanner_service.scan(target_id, target_dir)
          puts "Scan complete. Found #{snapshot.icon_file_groups.size} groups."
        rescue => e
          puts "Error during scan: #{e.message}"
        end
      when 'list'
        options = {}
        result = @selector_service.list_groups(options)
        puts "Found #{result[:count]} groups."
        result[:groups].each do |g|
          sizes = g.icon_files.map { |f| "#{f.width}x#{f.height}" }.join(', ')
          puts "- Group: #{g.prefix} in #{g.directory_path} (Sizes: #{sizes})"
        end
      when 'random_copy'
        sizes_str = args.shift
        destination = args.shift
        unless sizes_str && destination
          puts "Usage: random_copy <widthxheight,widthxheight> <destination>"
          return
        end
        sizes = sizes_str.split(',').map do |s|
          w, h = s.split('x')
          [w.to_i, h.to_i]
        end

        begin
          group = @selector_service.select_random_group(sizes)
          puts "Selected group: #{group.prefix} in #{group.directory_path}"
          @copier_service.copy(group, destination)
          puts "Copied successfully to #{destination}"
        rescue => e
          puts "Error during random_copy: #{e.message}"
        end
      when 'copy'
        dir_path = args.shift
        prefix = args.shift
        destination = args.shift
        unless dir_path && prefix && destination
          puts "Usage: copy <group_dir_path> <group_prefix> <destination>"
          return
        end
        
        group = @global_table.all_groups.find { |g| g.directory_path == dir_path && g.prefix == prefix }
        if group
          begin
            @copier_service.copy(group, destination)
            puts "Copied successfully to #{destination}"
          rescue => e
            puts "Error during copy: #{e.message}"
          end
        else
          puts "Group not found."
        end
      else
        puts "Unknown command. Available commands: scan, list, random_copy, copy"
      end

      @persistence_service.save_state(DATA_FILE)
    end
  end
end
