
<a name="paths"></a>
## Paths

<a name="getallrequirementusingget"></a>
### 获取某个时间段内的所有用户的所有意图树
```
GET /api/all-requests
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**end**  <br>*optional*|截止时间(yyyy-MM-dd)|string|
|**Query**|**start**  <br>*optional*|开始时间(yyyy-MM-dd)|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|< [RequireResponse](#requireresponse) > array|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* require-controller


<a name="updaterequiresusingpost"></a>
### 存储所有意图树（用于向中心节点备份意图树）
```
POST /api/back-up-requires
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Body**|**requires**  <br>*optional*|意图树|< [RequireResponse](#requireresponse) > array|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|No Content|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* require-controller


<a name="deleterequireusingget_1"></a>
### 删除意图树
```
GET /api/delete-require
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**requireId**  <br>*optional*|意图树Id|integer (int32)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* require-controller


<a name="getuserrequestusingget"></a>
### 获取某用户的所有意图树
```
GET /api/get-all-requests
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**userId**  <br>*optional*|用户名|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|< [RequireResponse](#requireresponse) > array|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* require-controller


<a name="getallrpusingget"></a>
### 获取所有模式
```
GET /api/get-all-rps
```


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|< [RequirePattern](#requirepattern) > array|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* require-pattern-controller


<a name="getfreshusingpost"></a>
### 获取一组意图树的新鲜度（时间戳中位数）
```
POST /api/get-fresh
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Body**|**requireIds**  <br>*optional*|意图树列表|< integer (int32) > array|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string (date-time)|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* search-controller


<a name="getrequireusingget"></a>
### 根据id获取意图树
```
GET /api/get-require
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**id**  <br>*optional*|需求id|integer (int32)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[RequireResponse](#requireresponse)|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* require-controller


<a name="helloworldusingget"></a>
### 测试接口
```
GET /api/hello
```


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* require-controller


<a name="itreematchingusingpost"></a>
### 根据意图树匹配需求模式
```
POST /api/itree-matching
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Body**|**require**  <br>*optional*|意图树相关信息|[RequireResponse](#requireresponse)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[MatchedResult](#matchedresult)|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* matching-controller


<a name="setmatchresultusingpost"></a>
### 设置匹配结果
```
POST /api/match-result
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Body**|**request**  <br>*optional*|需求id与匹配结果|[MatchRequest](#matchrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* matching-controller


<a name="getmatchresultusingget"></a>
### 获取匹配结果
```
GET /api/match-result
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**requireId**  <br>*optional*|需求Id|integer (int32)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[MatchedResult](#matchedresult)|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* matching-controller


<a name="matchingusingpost"></a>
### 根据意图树id匹配需求模式
```
POST /api/matching
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Body**|**request**  <br>*optional*|仅需填写需求id即可|[MatchRequest](#matchrequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|[MatchedResult](#matchedresult)|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* matching-controller


<a name="modifyrequireusingpost"></a>
### 修改意图树
```
POST /api/modify-require
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**requireId**  <br>*optional*|意图树Id|integer (int32)|
|**Body**|**require**  <br>*optional*|意图树数据|[RequireRequest](#requirerequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* require-controller


<a name="modifyrpusingpost"></a>
### 修改模式
```
POST /api/modify-rp
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**rpId**  <br>*optional*|需求Id|integer (int32)|
|**Body**|**requirePattern**  <br>*optional*|需求模式|[RequirePattern](#requirepattern)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* require-pattern-controller


<a name="modifyrequirestateusingpost_1"></a>
### 修改意图树状态
```
POST /api/modify-state
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**nodeId**  <br>*required*|nodeId|string|
|**Query**|**requireId**  <br>*optional*|意图树Id|integer (int32)|
|**Query**|**url**  <br>*optional*|服务方案url|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* require-controller


<a name="recommendresbyinputusingget"></a>
### 根据输入产生推荐
```
GET /api/recommend-req-by-input
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**input**  <br>*optional*|输入|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|< string > array|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* recommend-controller


<a name="recommendreqbyparentusingget"></a>
### 根据父节点意图产生推荐
```
GET /api/recommend-req-by-parent
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**parentReq**  <br>*optional*|父节点意图内容|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|< string > array|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* recommend-controller


<a name="resrecommendusingget"></a>
### 根据意图产生约束推荐
```
GET /api/recommend-res
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**req**  <br>*optional*|意图|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|< [Restrict](#restrict) > array|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* recommend-controller


<a name="rewriteusingpost"></a>
### 需求重写
```
POST /api/rewrite
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Body**|**require**  <br>*optional*|意图树|[Require](#require)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|< [Require](#require) > array|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* rewrite-controller


<a name="rewritecontentusingpost"></a>
### 需求重写-意图（根据约束补全意图）
```
POST /api/rewrite-content
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Body**|**restricts**  <br>*optional*|约束|< [Restrict](#restrict) > array|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* rewrite-controller


<a name="searchuserrequireusingget"></a>
### 搜索某用户的所有意图树
```
GET /api/search-goal
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**detail**  <br>*optional*|搜索内容|string|
|**Query**|**option**  <br>*optional*|选项：1-未生成方案；2-已经生成方案|string|
|**Query**|**userId**  <br>*optional*|用户名|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|< [RequireResponse](#requireresponse) > array|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* search-controller


<a name="searchrequireusingget"></a>
### 在某个时间段内搜索所有用户的意图树
```
GET /api/search-goal-all
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**detail**  <br>*optional*|搜索内容|string|
|**Query**|**end**  <br>*optional*|截止时间(yyyy-MM-dd)|string|
|**Query**|**start**  <br>*optional*|开始时间(yyyy-MM-dd)|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|< [RequireResponse](#requireresponse) > array|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* search-controller


<a name="searchrpusingget"></a>
### 搜索模式
```
GET /api/search-rp
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**detail**  <br>*optional*|搜索内容|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|< [RequirePattern](#requirepattern) > array|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* search-controller


<a name="searchsamerpusingget"></a>
### 根据hash查找是否有相同的rp
```
GET /api/search-same-rp
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**md5**  <br>*optional*|模式hash|string|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|integer (int32)|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Produces

* `\*/*`


#### Tags

* require-pattern-controller


<a name="tempsaveitreeusingpost"></a>
### 临时存储意图树
```
POST /api/temp-save-itree
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Query**|**requireId**  <br>*required*|requireId|integer (int32)|
|**Body**|**require**  <br>*required*|require|[RequireRequest](#requirerequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* require-controller


<a name="updaterpinfousingpost"></a>
### 更新RP相关信息
```
POST /api/update-rp-info
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Body**|**jsonObject**  <br>*required*|jsonObject|< string, object > map|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* require-pattern-controller


<a name="requiretreeusingpost"></a>
### 新增意图树
```
POST /api/upload-goal-tree
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Body**|**requireForest**  <br>*optional*|意图树相关信息|[RequireRequest](#requirerequest)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* require-controller


<a name="uploadrequirepatternusingpost"></a>
### 新增模式
```
POST /api/upload-require-pattern
```


#### Parameters

|Type|Name|Description|Schema|
|---|---|---|---|
|**Body**|**requirePattern**  <br>*optional*|需求模式|[RequirePattern](#requirepattern)|


#### Responses

|HTTP Code|Description|Schema|
|---|---|---|
|**200**|OK|string|
|**201**|Created|No Content|
|**401**|Unauthorized|No Content|
|**403**|Forbidden|No Content|
|**404**|Not Found|No Content|


#### Consumes

* `application/json`


#### Produces

* `\*/*`


#### Tags

* require-pattern-controller



