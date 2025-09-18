
one sig Grid {
  width : one Int,
  height : one Int
}

sig Cell {
  x : one Int,
  y : one Int,
  color : one Color
}

enum Color {
  Black, Blue, Red, Green, Yellow, Grey, Pink, Orange, Cyan, Maroon
}

fact grid_dims {
  gt[Grid.width, 0] and gt[Grid.height, 0] and lt[Grid.width, 5] and lt[Grid.height, 5]
}

fact cell_pos_unique {
  no disj c1, c2 : Cell | c1.x = c2.x and c1.y = c2.y
}

fact cells_within_grid {
  all c : Cell | lt[c.x, Grid.width] and lt[c.y, Grid.height] and gte[c.x, 0] and gte[c.y, 0]
}

fact all_cells_present {
  #Cell = mul[Grid.width, Grid.height]
}


run test {} for 6 Int, 16 Cell
