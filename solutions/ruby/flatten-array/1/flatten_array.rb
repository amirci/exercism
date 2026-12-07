module FlattenArray
  def self.flatten(items)
    items.each_with_object([]) do |item, result|
      case item
      when Array
        result.concat(flatten(item))
      when nil
        next
      else
        result << item
      end
    end
  end
end
