%%%--------------------------------------
%%% @Module  : db_agent_award
%%% @Author  : xws
%%% @Created : 2016.09.14
%%% @Description:
%%%--------------------------------------
-module(db_agent_award).
-include("common.hrl").
-include("record.hrl").
-include("debug.hrl").
-include("award.hrl").

-define(TABLE_NAME, player_award).
-define(RECORD_NAME, player_award).

-compile(export_all).

%% 获取玩家奖励数据
get_player_award_data(PlayerId) ->
	case ?DB_MODULE:select_row(?TABLE_NAME, "*", [{player_id, PlayerId}], [], [1]) of
		[] ->
			init_data(PlayerId);
		ValueList ->
			Data = list_to_tuple([?TABLE_NAME|ValueList]),
			decode_data(Data)
	end.

%% 更新玩家奖励数据
update_player_award(PlayerAward) ->
    PlayerAward1 = encode_data(PlayerAward),
    ValueList = erlang:tl(erlang:tuple_to_list(PlayerAward1)),
    ?DB_MODULE:replace(?TABLE_NAME, record_info(fields, ?RECORD_NAME), ValueList).

init_data(PlayerId) ->
	Data = #player_award{player_id = PlayerId, next_refresh_day = util:get_after_today_seconds(1, {6,0,0})},
	update_player_award(Data),
	Data.

encode_data(Data) ->
	Data.

decode_data(Data) ->
	Data.












