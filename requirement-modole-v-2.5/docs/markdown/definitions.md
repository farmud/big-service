
<a name="definitions"></a>
## Definitions

<a name="goal"></a>
### Goal

|Name|Schema|
|---|---|
|**content**  <br>*optional*|string|
|**goalId**  <br>*optional*|integer (int32)|
|**hasMatched**  <br>*optional*|boolean|
|**nodeId**  <br>*optional*|string|
|**optTargets**  <br>*optional*|< [OptTarget](#opttarget) > array|
|**parentId**  <br>*optional*|integer (int32)|
|**requireId**  <br>*optional*|integer (int32)|
|**restricts**  <br>*optional*|< [Restrict](#restrict) > array|
|**rpId**  <br>*optional*|integer (int32)|


<a name="matchrequest"></a>
### MatchRequest

|Name|Schema|
|---|---|
|**requireId**  <br>*optional*|integer (int32)|
|**result**  <br>*optional*|[MatchedResult](#matchedresult)|


<a name="matchedgoal"></a>
### MatchedGoal

|Name|Schema|
|---|---|
|**goals**  <br>*optional*|< [Require](#require) > array|
|**rps**  <br>*optional*|[RequirePattern](#requirepattern)|


<a name="matchedrestrict"></a>
### MatchedRestrict

|Name|Schema|
|---|---|
|**goalId**  <br>*optional*|integer (int32)|
|**restrictedGoalIds**  <br>*optional*|< integer (int32) > array|
|**restrictedRpIds**  <br>*optional*|< integer (int32) > array|
|**restricts**  <br>*optional*|< [Restrict](#restrict) > array|


<a name="matchedresult"></a>
### MatchedResult

|Name|Schema|
|---|---|
|**contexts**  <br>*optional*|< string, string > map|
|**extra**  <br>*optional*|< [Require](#require) > array|
|**requireRootName**  <br>*optional*|string|
|**restricts**  <br>*optional*|< [MatchedRestrict](#matchedrestrict) > array|
|**success**  <br>*optional*|< [MatchedGoal](#matchedgoal) > array|
|**targetTree**  <br>*optional*|[Require](#require)|


<a name="opttarget"></a>
### OptTarget

|Name|Schema|
|---|---|
|**goalId**  <br>*optional*|integer (int32)|
|**name**  <br>*optional*|string|
|**nodeId**  <br>*optional*|string|
|**weight**  <br>*optional*|number (float)|


<a name="require"></a>
### Require

|Name|Schema|
|---|---|
|**children**  <br>*optional*|< [Require](#require) > array|
|**goal**  <br>*optional*|[Goal](#goal)|
|**id**  <br>*optional*|integer (int32)|


<a name="requireinfo"></a>
### RequireInfo

|Name|Schema|
|---|---|
|**nodeId**  <br>*optional*|string|
|**requireId**  <br>*optional*|integer (int32)|
|**serviceSchemeUrl**  <br>*optional*|string|
|**state**  <br>*optional*|integer (int32)|
|**timestamp**  <br>*optional*|string (date-time)|
|**userId**  <br>*optional*|string|


<a name="requirepattern"></a>
### RequirePattern

|Name|Schema|
|---|---|
|**data**  <br>*optional*|< [Require](#require) > array|
|**goalNum**  <br>*optional*|integer (int32)|
|**info**  <br>*optional*|[RequirePatternInfo](#requirepatterninfo)|


<a name="requirepatterninfo"></a>
### RequirePatternInfo

|Name|Schema|
|---|---|
|**description**  <br>*optional*|string|
|**domain**  <br>*optional*|string|
|**frequency**  <br>*optional*|integer (int32)|
|**fresh**  <br>*optional*|string (date-time)|
|**md5**  <br>*optional*|string|
|**name**  <br>*optional*|string|
|**rpId**  <br>*optional*|integer (int32)|
|**support**  <br>*optional*|integer (int32)|
|**timestamp**  <br>*optional*|string (date-time)|


<a name="requirerequest"></a>
### RequireRequest

|Name|Schema|
|---|---|
|**contexts**  <br>*optional*|< string, string > map|
|**data**  <br>*optional*|< [Require](#require) > array|
|**user**  <br>*optional*|string|


<a name="requireresponse"></a>
### RequireResponse

|Name|Schema|
|---|---|
|**children**  <br>*optional*|< [Require](#require) > array|
|**contexts**  <br>*optional*|< string, string > map|
|**goal**  <br>*optional*|[Goal](#goal)|
|**id**  <br>*optional*|integer (int32)|
|**requireInfo**  <br>*optional*|[RequireInfo](#requireinfo)|


<a name="restrict"></a>
### Restrict

|Name|Schema|
|---|---|
|**goalId**  <br>*optional*|integer (int32)|
|**key**  <br>*optional*|string|
|**maxValue**  <br>*optional*|number (float)|
|**minValue**  <br>*optional*|number (float)|
|**nodeId**  <br>*optional*|string|
|**unit**  <br>*optional*|string|
|**value**  <br>*optional*|string|
|**valueType**  <br>*optional*|string|



