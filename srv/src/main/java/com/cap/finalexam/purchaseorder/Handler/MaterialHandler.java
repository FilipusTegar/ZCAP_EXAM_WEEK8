package com.cap.finalexam.purchaseorder.Handler;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Select;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.services.ServiceException;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.On;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservices.Material;
import cds.gen.mainservices.MaterialCreateMaterialContext;
import cds.gen.mainservices.Material_;

@Component
@ServiceName("mainServices")
public class MaterialHandler implements EventHandler {
    @Autowired
    private PersistenceService db;

    @On(event = MaterialCreateMaterialContext.CDS_NAME, entity = Material_.CDS_NAME)
    public void setMain(MaterialCreateMaterialContext context) {
        Material selectedMat = db.run(context.getCqn()).single(Material.class);
        String Mat = selectedMat.getMaterialNumber();
        String MatDesc = selectedMat.getMaterialDescription();
        CqnSelect search = Select.from(Material_.CDS_NAME).where(t -> t.get("MaterialNumber").eq(Mat))
                .columns(c -> c.get("MaterialNumber"));

        Optional<Material> MatNemu = db.run(search).first(Material.class);
        if (MatNemu.isPresent()) {
            throw new ServiceException("Material Exist");
        }
        context.setCompleted();
    }
}
