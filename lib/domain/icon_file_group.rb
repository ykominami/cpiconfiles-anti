module Domain
  class IconFileGroup
    attr_reader :directory_path, :prefix, :icon_files

    def initialize(directory_path, prefix)
      @directory_path = directory_path
      @prefix = prefix
      @icon_files = []
    end

    def add_icon_file(icon_file)
      if @icon_files.any? { |f| f.width == icon_file.width && f.height == icon_file.height }
        raise StandardError, "Duplicate icon size found in group: #{icon_file.width}x#{icon_file.height}"
      end
      @icon_files << icon_file
    end

    def has_sizes?(sizes)
      available_sizes = @icon_files.map { |f| [f.width, f.height] }
      sizes.all? { |size| available_sizes.include?(size) }
    end
  end
end
