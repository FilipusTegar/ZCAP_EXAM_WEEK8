package com.cap.finalexam.purchaseorder.Handler;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Select;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.services.ServiceException;
import com.sap.cds.services.cds.CdsCreateEventContext;
import com.sap.cds.services.cds.CqnService;
import com.sap.cds.services.draft.DraftNewEventContext;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservices.Material;
import cds.gen.mainservices.Material_;
import cds.gen.mainservices.Order;
import cds.gen.mainservices.OrderItem_;
import cds.gen.mainservices.Order_;

@Component
@ServiceName("mainServices")
public class InitHandler implements EventHandler {
    @Autowired
    private PersistenceService db;

    @Before
    public void sequencingCustID(DraftNewEventContext context, Order order) {
        CqnSelect searchOrder = Select.from(Order_.CDS_NAME).columns(c -> c.get("OrderNumber"))
                .orderBy(o -> o.get("OrderNumber").desc());
        Optional<Order> Orderlast = db.run(searchOrder).first(Order.class);
        if (Orderlast.isPresent()) {
            String id_string = Orderlast.get().getOrderNumber();
            Long id_int = Long.parseLong(id_string);
            String id = String.valueOf(id_int + 1);
            order.setOrderNumber(id);
        } else {
            order.setOrderNumber("4500000001");
        }
        order.setCreatedDate(LocalDate.now());
        order.setCreatedBy("49231");
    }

    @Before(event = CqnService.EVENT_CREATE, entity = Order_.CDS_NAME)
    public void beforeCreateEvent(CdsCreateEventContext context) {
        List<Map<String, Object>> entries = context.getCqn().entries();
        entries.forEach(entry -> {
            String DT = (String) entry.get("DocumentType");
            if (DT == null || !DT.matches("^[A-Z]+$")) {
                throw new ServiceException("Invalid Document Type");
            }

        });
    }

    @Before(event = CqnService.EVENT_CREATE, entity = OrderItem_.CDS_NAME)
    public void beforeCreateEventOI(CdsCreateEventContext context) {
        List<Map<String, Object>> entries = context.getCqn().entries();
        entries.forEach(entry -> {
            Float quan = (Float) entry.get("Quantity");
            if (quan <= 0) {
                throw new ServiceException("Must greater than 0");
            }
            String unit = (String) entry.get("Unit");
            if (unit == null) {
                throw new ServiceException("Put Type");
            }
            Float np = (Float) entry.get("NetPrice");
            if (np <= 0) {
                throw new ServiceException("Must greater than 0");
            }
            String mat = (String) entry.get("MaterialNumber");
            CqnSelect search = Select.from(Material_.CDS_NAME).where(t -> t.get("MaterialNumber").eq(mat))
                    .columns(c -> c.get("MaterialDescription"));
            Optional<Material> Mat = db.run(search).first(Material.class);
            String desc = Mat.get().getMaterialDescription();
            entry.put("MaterialDescription", desc);
        });
    }
}
