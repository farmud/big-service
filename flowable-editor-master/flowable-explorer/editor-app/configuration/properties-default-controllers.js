/*
 * Activiti Modeler component part of the Activiti project
 * Copyright 2005-2014 Alfresco Software, Ltd. All rights reserved.
 * 
 * This library is free software; you can redistribute it and/or
 * modify it under the terms of the GNU Lesser General Public
 * License as published by the Free Software Foundation; either
 * version 2.1 of the License, or (at your option) any later version.
 *
 * This library is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
 * Lesser General Public License for more details.

 * You should have received a copy of the GNU Lesser General Public
 * License along with this library; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA
 */

/*
 * String controller
 */

activitiModule.controller('KisBpmStringPropertyCtrl',[ '$scope', '$http', function ($scope, $http, $rootScope) {
    console.info("STRING:",$scope,$scope.property);
    $scope.search='';
    $scope.options = [];
    if ($scope.property.value == undefined && $scope.property.value == null)
    {
        $scope.property.value = 'None';
    }

/*    $scope.doSearch1 = function($event){
        console.info('API----',$scope);
        // $event.stopPropagation();
        $event.preventDefault();
        window.open("http://localhost:8080/")
        // $scope.$applyAsync();
    };

    $scope.doSearch2 = function($event){
        console.info('API----',$scope);
        // $event.stopPropagation();
        $event.preventDefault();
        window.open("http://localhost:8080/")
        // $scope.$applyAsync();
    };*/

    $scope.doSearch1 = function($event){
        console.info('API----',$scope);
        // $event.stopPropagation();
        $event.preventDefault();
        var data1 = [];
        $http({method:'GET',url:'http://192.168.244.128:8090/service/listWithInput'})
            .then(function(data){
                for (var i = 0; i < data.data.length; i++){
                    if (data.data[i].serviceName.match($scope.search)){
                        data1.push(data.data[i].serviceId.toString())
                        console.log(data1)
                    }
                }
                $scope.$evalAsync(function () {
                    $scope.options = data1;
                    $scope.property.value = $scope.options[-1];
                    // $scope.updatePropertyInModel($scope.property);
                });
            });

        // $scope.$applyAsync();
    };

    $scope.doSearch2 = function($event){
        console.info('API----',$scope);
        // $event.stopPropagation();
        $event.preventDefault();
        var data1 = [];
        $http({method:'GET',url:'http://192.168.244.128:8088/finduiservicebyname?name=' + $scope.search})
            .then(function(data){
                for (var i = 0; i < data.data.length; i++){
                    if (data.data[i].serviceName.match($scope.search)){
                        data1.push(data.data[i].serviceId)
                        console.log(data1)
                    }
                }
                $scope.$evalAsync(function () {
                    $scope.options = data1;
                    $scope.property.value = $scope.options[-1];
                    // $scope.updatePropertyInModel($scope.property);
                });
            });

        // $scope.$applyAsync();
    };

    $scope.doSearch3 = function($event){
        console.info('API----',$scope);
        // $event.stopPropagation();
        $event.preventDefault();
        var n_option = [];

        $http({method:'GET',url:'http://192.168.244.128:8088/findspbyid?spid=' + $scope.search})
            .then(function(data){
                console.log(data.data);
                n_option = data;
                $scope.$evalAsync(function () {
                    $scope.options = data.data;
                    $scope.property.value = $scope.options[-1];
                    // $scope.updatePropertyInModel($scope.property);
                });
            });

        // $scope.$applyAsync();
    };

	$scope.shapeId = $scope.selectedShape.id;
	$scope.valueFlushed = false;
    /** Handler called when input field is blurred */
    $scope.inputBlurred = function() {
    	$scope.valueFlushed = true;
    	if ($scope.property.value) {
    		$scope.property.value = $scope.property.value.replace(/(<([^>]+)>)/ig,"");
    	}
        $scope.updatePropertyInModel($scope.property);
    };

    $scope.enterPressed = function(keyEvent) {
    	if (keyEvent && keyEvent.which === 13) {
    		keyEvent.preventDefault();
	        $scope.inputBlurred(); // we want to do the same as if the user would blur the input field
    	}
    };
    
    $scope.$on('$destroy', function controllerDestroyed() {
    	if(!$scope.valueFlushed) {
    		if ($scope.property.value) {
        		$scope.property.value = $scope.property.value.replace(/(<([^>]+)>)/ig,"");
        	}
    		$scope.updatePropertyInModel($scope.property, $scope.shapeId);
    	}
    });

}]);

/*
 * Boolean controller
 */

activitiModule.controller('KisBpmBooleanPropertyCtrl',['$scope', function ($scope) {

    $scope.changeValue = function() {
        if ($scope.property.key === 'oryx-defaultflow' && $scope.property.value) {
            var selectedShape = $scope.selectedShape;
            if (selectedShape) {
                var incomingNodes = selectedShape.getIncomingShapes();
                if (incomingNodes && incomingNodes.length > 0) {
                    // get first node, since there can be only one for a sequence flow
                    var rootNode = incomingNodes[0];
                    var flows = rootNode.getOutgoingShapes();
                    if (flows && flows.length > 1) {
                        // in case there are more flows, check if another flow is already defined as default
                        for (var i = 0; i < flows.length; i++) {
                            if (flows[i].resourceId != selectedShape.resourceId) {
                                var defaultFlowProp = flows[i].properties.get('oryx-defaultflow');
                                if (defaultFlowProp) {
                                    flows[i].setProperty('oryx-defaultflow', false, true);
                                }
                            }
                        }
                    }
                }
            }
        }
        $scope.updatePropertyInModel($scope.property);
    };

}]);

/*
 * Text controller
 */

activitiModule.controller('KisBpmTextPropertyCtrl',[ '$scope', '$modal', function($scope, $modal) {

    var opts = {
        template:  'editor-app/configuration/properties/text-popup.html?version=' + Date.now(),
        scope: $scope
    };

    // Open the dialog
    $modal(opts);
}]);

function isArray(o) {
    return Object.prototype.toString.call(o) === '[object Array]'
}

function UnBoxer (properties){
    this.properties = properties || null;
    this.entityMap = new Map();

    this.unbox=function(obj, tobeObject) {
        if (typeof (obj) === 'object') {
            if (isArray(obj)) {
                tobeObject = obj.some(entity => entity != null && entity['@id'] != null) || tobeObject;
                return obj.map(entity => this.unbox(entity, tobeObject))
            } else {
                if (obj != null && obj['@id'] != null) {
                    this.entityMap[obj['@id']] = obj
                }
                for (const key in obj) {
                    if (this.properties.some(p => p === key)) {
                        obj[key] = this.unbox(obj[key], true)
                    } else {
                        obj[key] = this.unbox(obj[key], false)
                    }
                }
                return obj
            }
        } else if (tobeObject && Number.isInteger(obj)) {
            return this.entityMap[obj]
        } else {
            return obj
        }
    };
    return this;
}


activitiModule.controller('KisBpmTextPropertyPopupCtrl', ['$scope', '$http', function($scope, $http) {
    /*$scope.names = [
        {"serviceId":1,"serviceName":"api1","serviceCategory":1,"providerId":2,"textDescription":"生成一个0-100的随机数","version":"0.0.1","inputs":[{"parameterName":"range_from","hasInput":"xsd:int"},{"parameterName":"range_to","hasInput":"xsd:int"}]},
        {"serviceId":2,"serviceName":"api2","serviceCategory":1,"providerId":2,"textDescription":"通过UI，根据用户选择进行一次计算","version":"0.0.1","inputs":[{"parameterName":"current","hasInput":"xsd:int"}]}
    ];*/


    $scope.serviceName = "";
    $scope.serviceCategory = "";
    $scope.serviceProvider = "";
    $scope.categories = [];

    //http://10.111.1.244:30003/serviceCategory/list
    $http({method:'GET',url:'http://192.168.244.128:8090/serviceCategory/list'})
        .then(function(data){
            console.log(data.data);
            var unboxer = new UnBoxer(['categories', 'parent',
                'children', 'provider', 'deployment', 'roles', 'apis', 'hasInput', 'hasOutput'])
            if (typeof (data.data) !== 'string') {
                $scope.categories = unboxer.unbox(data.data)
            }else
                $scope.categories = data.data;
            console.log($scope.categories);
        });

    $scope.save = function() {
        $scope.updatePropertyInModel($scope.property);
        $scope.close();
    };

    $scope.getCatelogy = function(categories){
        return categories.map(function (c) {
            console.log(c)
            return c.categoryName
        }).join(',')
    };

    $scope.close = function() {
        $scope.property.mode = 'read';
        $scope.$hide();
    };

    $scope.search = function(){
        $http({method:'GET',url:'http://192.168.244.128:8090/service/query?name=' + $scope.serviceName + "&category=" + $scope.serviceCategory + "&provider=" + $scope.serviceProvider})
            .then(function(data){
                console.log(data.data);
                var unboxer = new UnBoxer(['categories', 'parent',
                    'children', 'provider', 'deployment', 'roles', 'apis', 'hasInput', 'hasOutput'])
                if (typeof (data.data) !== 'string') {
                    $scope.names = unboxer.unbox(data.data.content)
                }else
                    $scope.names = data.data.content;
                console.log($scope.names);
            });
    };

    $scope.select = function(x,y){
        console.log(y);
        $scope.property.value = y.serviceId;
        alert("选择成功")
    }
}]);
