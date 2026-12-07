module FlattenArray

  SKIP    = ->(_item, result) { result }
  KEEP    = ->(item, result)  { result << item }
  DESCEND = ->(item, result)  { flatten(item, result) }
  HANDLE = {
    NilClass => SKIP,
    Array    => DESCEND,
    Integer  => KEEP,
    Float    => KEEP,
    String   => KEEP,
    Symbol   => KEEP
  }

  def self.flatten(items, result = [])
    items.each_with_object(result) { |item, acc| HANDLE[item.class][item, acc] }
  end

end
