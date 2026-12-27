%%%--------------------------------------
%%% @Module  : db_agent_id_global
%%% @Author  :
%%% @Created :
%%% @Description: 
%%%--------------------------------------
-module(db_agent_id_global).

-include("common.hrl").
-include("record.hrl").

-define(TABLE_NAME, id_global).

-compile(export_all).


%% 获取所有globalId
load_id_global() ->
    ?DB_MODULE:select_all(?TABLE_NAME, "id_kind, id_value", [{id_value, ">", 1}]).

%% 全球 ID 数据存档
save_id_global(Kind, Id) ->
    StrKind = util:term_to_string(Kind),
    ?DB_MODULE:replace(?TABLE_NAME, [{id_kind, StrKind}, {id_value, Id}]).