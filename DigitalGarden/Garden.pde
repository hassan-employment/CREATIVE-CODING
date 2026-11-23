class Garden {
  Flower[] flowers;

  Garden(Table table) {
    flowers = new Flower[table.getRowCount()];
    int i = 0;
    for (TableRow row : table.rows()) {
      flowers[i] = new Flower(new VideoData(row), 65+(i%15)*76, 65+(i/15)*82);
      i++;
    }
  }

  void display() {
    for (Flower f : flowers) f.display();
  }

  Flower hovered() {
    for (Flower f : flowers) if (f.isHovered()) return f;
    return null;
  }
}
