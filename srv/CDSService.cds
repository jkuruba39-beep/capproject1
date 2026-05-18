using { jagu.db.CDSViews } from '../db/CDSViews';

service cdsservice {

    entity poworklist     as projection on CDSViews.POWORKList;

    entity ProductOrders  as projection on CDSViews.ProductViewSub;

    entity ProductAggratio as projection on CDSViews.CProductValuView;

}
