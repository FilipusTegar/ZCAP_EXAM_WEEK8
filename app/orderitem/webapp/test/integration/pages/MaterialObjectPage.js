sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'orderitem',
            componentId: 'MaterialObjectPage',
            contextPath: '/OrderItem/MaterialDescription'
        },
        CustomPageDefinitions
    );
});