enum APIPath {
  login,
  country,
  province,
  getDocuments,
  bidderSignUp,
  myListing,
  getBidderUpcoming,
  tenderSubmission,
  getHistory,
  getBidderHistory,
  profile,
  tenderDetail,
  marketplace,
  upcoming,
  watchList,
  outbox,
  draft,
  bidInviter,
}

class APIPathHelper {
  static String getValue(APIPath path) {
    switch (path) {
      case APIPath.login:
        return "Authenticate/Bidder";
      case APIPath.getDocuments:
        return "Document/List";
      case APIPath.getHistory:
        return "bidding/history";
      case APIPath.profile:
        return "User/Profile";
      case APIPath.tenderDetail:
        return "Tender/TenderDetail";
      case APIPath.marketplace:
        return "Tender/Marketplace";
      case APIPath.upcoming:
        return "Tender/Bidder/Upcoming";
      case APIPath.watchList:
        return "Tender/WatchLists";
      case APIPath.outbox:
        return "Email/Outbox";
      case APIPath.draft:
        return "Email/Draft";
      case APIPath.bidInviter:
        return "Authenticate/BidInviter";
      case APIPath.getBidderHistory:
        return "Tender/BidInviter/History";
      case APIPath.getBidderUpcoming:
        return "Tender/BidInviter/Upcoming";
      case APIPath.tenderSubmission:
        return "BidInviter/TenderSubmission";
      case APIPath.myListing:
        return "Tender/BidInviter/Listing";
      case APIPath.bidderSignUp:
        return "Signup/Bidder";
      case APIPath.country:
        return "country";
      case APIPath.province:
        return "province";

      default:
        return "";
    }
  }
}
