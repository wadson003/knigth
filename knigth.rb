
class Node
  attr_reader :position, :parent

  def initialize(position, parent = nil)
    @position = position
    @parent = parent
  end
end

MOVES = [
  [2, 1], [2, -1], [-2, 1], [-2, -1],
  [1, 2], [1, -2], [-1, 2], [-1, -2]
].freeze

def valid_position?(pos)
  pos[0].between?(0, 7) && pos[1].between?(0, 7)
end

def get_next_moves(pos)
  MOVES.map { |dx, dy| [pos[0] + dx, pos[1] + dy] }
       .select { |new_pos| valid_position?(new_pos) }
end

def build_path(node)
  path = []
  current = node
  while current
    path.unshift(current.position) 
    current = current.parent
  end
  path
end

def knight_moves(start, destination)
  return [start] if start == destination

  queue = [Node.new(start)]
  visited = [start]

  until queue.empty?
    current_node = queue.shift

    if current_node.position == destination
      path = build_path(current_node)
      display_result(path)
      return path
    end

    get_next_moves(current_node.position).each do |neighbor|
      next if visited.include?(neighbor)

      visited << neighbor
      queue << Node.new(neighbor, current_node)
    end
  end
end

def display_result(path)
  moves_count = path.size - 1
  puts "=> You made it in #{moves_count} #{moves_count == 1 ? 'move' : 'moves'}! Here's your path:"
  path.each { |step| p step }
end

knight_moves([3, 3], [4, 3])
puts "\n--- Autre test ---"
knight_moves([0, 0], [7, 7])