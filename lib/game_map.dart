class GameMap {

  // 0 = punto
  // 1 = pared
  // 2 = vacío

  static final List<List<int>> _initialMap = [

    [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],

    [1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1],

    [1,0,1,1,0,1,1,1,0,1,1,1,0,1,1,0,1,0,1],

    [1,0,1,0,0,0,0,1,0,0,0,1,0,0,0,0,1,0,1],

    [1,0,1,0,1,1,0,1,1,1,0,1,1,0,1,0,1,0,1],

    [1,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,1],

    [1,1,1,1,0,1,1,1,0,1,1,1,1,0,1,1,1,1,1],

    [1,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,1],

    [1,0,1,1,1,1,0,1,1,1,0,1,1,1,1,1,1,0,1],

    [1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1],

    [1,0,1,1,1,1,0,1,1,1,0,1,1,1,1,1,1,0,1],

    [1,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,1],

    [1,1,1,1,0,1,1,1,0,1,1,1,1,0,1,1,1,1,1],

    [1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1],

    [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],

  ];

  // current, mutable layout
  static List<List<int>> map = _initialMap.map((row) => List<int>.from(row)).toList();

  static int get rows => map.length;
  static int get cols => map[0].length;

  // Getter expected by other parts of the app
  static List<List<int>> get layout => map;

  // Returns true if the cell at (x,y) is a wall or out of bounds
  static bool isWall(int x, int y) {
    if (x < 0 || y < 0 || y >= rows || x >= cols) return true;
    return map[y][x] == 1;
  }

  // Reset map to initial state
  static void resetMap() {
    map = _initialMap.map((row) => List<int>.from(row)).toList();
  }

}