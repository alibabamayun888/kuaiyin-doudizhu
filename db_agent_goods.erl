%%%--------------------------------------
%%% @Module  : db_agent_goods
%%% @Author  :
%%% @Created :
%%% @Description: 物品处理模块
%%%--------------------------------------
-module(db_agent_goods).

-include("common.hrl").
-include("record.hrl").

-compile(export_all).



%% 获取商城模版数据
get_all_shop_goods() ->
	case ?DB_MODULE:select_all(temp_shop, "*", []) of
		DataList when is_list(DataList) andalso length(DataList) >  0 ->
			Fun = fun(DataItem) ->
						  list_to_tuple([temp_shop|DataItem])
				  end ,
			lists:map(Fun,DataList);
		_ ->
			[]
	end.

%%获取在线玩家背包物品表
%%玩家登陆成功后获取
get_player_goods_by_uid(PlayerId) ->	
    case ?DB_MODULE:select_all(goods, "*", [{uid, PlayerId}]) of
        DataList when is_list(DataList) andalso length(DataList) >  0 ->
            Fun = fun(DataItem) ->
                          Info = list_to_tuple([goods|DataItem]),
						  Info
						  %%Info#goods{other = util:bitstring_to_term(Info#goods.other)}
                  end ,
            lists:map(Fun,DataList);
        _ ->
            []
    end .

			
%%分页获取玩家背包物品数量
get_player_goods_by_uid(PlayerId,Offset,Limit) ->
    case  ?DB_MODULE:select_all(goods, "*", [{uid,PlayerId}],[],[Offset,Limit]) of
        DataList when is_list(DataList) andalso length(DataList) >  0 ->
            Fun = fun(DataItem) ->
                          Info = list_to_tuple([goods|DataItem]),
						  Info
						  %%Info#goods{other = util:bitstring_to_term(Info#goods.other)}                       
                  end ,
            lists:map(Fun,DataList);
        _ ->
            []
    end.

%%获取玩家物品列表
get_player_goods_by_uid(PlayerId, Location) ->	
    case ?DB_MODULE:select_all(goods, "*", [{uid, PlayerId}, {location, Location}]) of
        DataList when is_list(DataList) andalso length(DataList) >  0 ->
            Fun = fun(DataItem) ->
                          Info = list_to_tuple([goods|DataItem]),
						  Info
						  %%Info#goods{other = util:bitstring_to_term(Info#goods.other)}
                  end ,
            lists:map(Fun,DataList);
        _ ->
            []
    end .

%%删除物品
delete_goods(GoodsId) ->
	?DB_MODULE:delete(goods, [{id, GoodsId}]).

%%添加新物品
add_goods(GoodsInfo) ->   
    ValueList = lists:nthtail(2, tuple_to_list(GoodsInfo)),
    [id | FieldList] = record_info(fields, goods),
	Ret = ?DB_MODULE:insert_get_id(goods, FieldList, ValueList),
    Ret.

%% 获取物品ID的信息
%% 对要判断物品是否存在时查询
get_goods_by_id(GoodsId) ->
	?DB_MODULE:select_row(goods, "*",
								 [{id, GoodsId}],
								 [],
								 [1]).
%% 获取物品ID的信息(交易时批量查询)
get_goods_by_ids(GoodsIdList) ->
	?DB_MODULE:select_all(goods, "*", [{id, "in", GoodsIdList}]).

%% 更新物品信息
update_goods(Field, Data, Key, Value) ->
	?DB_MODULE:update(goods, Field, Data, Key, Value).





