class BidLogModel {
  String? time;
  String? bidTitle;
  String? pastTime;
  BidLogModel({
    this.time,
    this.bidTitle,
    this.pastTime,
  });
}

List<BidLogModel> bidLogData = [
  BidLogModel(
      time: "08:42", bidTitle: "NPR 4500 Bid Placed", pastTime: "10s ago"),
  BidLogModel(
      time: "10:00", bidTitle: "NPR 4000 Bid Placed", pastTime: "2m ago"),
  BidLogModel(
      time: "14:37", bidTitle: "NPR 3500 Bid Placed", pastTime: "1hr ago"),
];

class BidDataModel {
  String? item;
  String? quantity;
  String? bid;
  BidDataModel({
    this.item,
    this.quantity,
    this.bid,
  });
}

List<BidDataModel> bidData = [
  BidDataModel(item: "iphone", quantity: "300", bid: "NPR 100"),
  BidDataModel(item: "iphone Case", quantity: "300", bid: "NPR 2100"),
  BidDataModel(item: "iphone Charger", quantity: "300", bid: "NPR 1000"),
  BidDataModel(item: "iphone Cover", quantity: "300", bid: "NPR 13000"),
];
