class StepData {
  String date;
  int steps;

  StepData(this.date, this.steps);
}

class WaterData {
  String date;
  double liter;

  WaterData(this.date, this.liter);
}

class DataStore {
  static List<StepData> stepsList = [];
  static List<WaterData> waterList = [];
}