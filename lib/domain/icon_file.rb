module Domain
  class IconFile
    attr_reader :file_path, :sha256, :width, :height

    def initialize(file_path, sha256, width, height)
      @file_path = file_path
      @sha256 = sha256
      @width = width
      @height = height
    end

    def ==(other)
      other.is_a?(IconFile) &&
        @file_path == other.file_path &&
        @sha256 == other.sha256
    end
  end
end
