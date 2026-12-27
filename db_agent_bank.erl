%%--------------------------------------
%% @Module  : db_agent_bank
%% @Author  : water
%% @Created : 2013.02.06
%% @Description: 银行系统
%%--------------------------------------
-module(db_agent_bank).

-include("common.hrl").
-include("record.hrl").

-compile(export_all).

%% 更新玩家的银行密码
update_player_bank_pwd(PlayerId, BankPwd) ->
    ?DB_MODULE:update(player,[{bank_pwd, BankPwd}],[{id, PlayerId}]).

%% 更新玩家的银行金额
update_player_bank_coin(PlayerId, BankCoin) ->
    ?DB_MODULE:update(player,[{bank_coin, BankCoin}],[{id, PlayerId}]).

%% 更新玩家的金币,银行金额
update_player_bank_coin(PlayerId, Coin, BankCoin) ->
    ?DB_MODULE:update(player,[{coin, Coin}, {bank_coin, BankCoin}],[{id, PlayerId}]).

%% 更新银行金额,提现次数,账户状态
update_player_by_cash(PlayerId, BankCoin, CashCount, AccountState) ->
    ?DB_MODULE:update(player,[{bank_coin, BankCoin}, {daily_cash_count, CashCount}, {account_state, AccountState}],[{id, PlayerId}]).

%% 查询玩家转账日志记录
get_log_bank_transfer(PlayerId, Page) when is_integer(Page) andalso Page > 0 ->
	?DB_LOG_MODULE:select_all(log_bank_transfer, "*", 
		[{uid, PlayerId}], [{create_time, desc}], [(Page-1)*6, Page*6]);

get_log_bank_transfer(_PlayerId, _Page) ->
	error.

%% 更新玩家的支付宝账号和姓名
update_player_alipay_info(PlayerId, Alipay, AlipayName) ->
    ?DB_MODULE:update(player,[{alipay, Alipay}, {alipay_name, AlipayName}],[{id, PlayerId}]).

%% 获取当前ali账号条数
get_alipay_info(Alipay)->
	 ?DB_MODULE:select_one(player, "count(*)", [{alipay, Alipay}]).

get_player_bank_coin(PlayerId)->
	 ?DB_MODULE:select_one(player, "bank_coin", [{id, PlayerId}]).

%% 获取用户充值总额
get_pay_money(PlayerId)->
	 ?DB_MODULE:select_one(player_pay, "sum(amount)", [{player_id, PlayerId}]).

%% 获取用户提现总额
get_cash_money(PlayerId)->
	 % ?DB_MODULE:select_one(bank_cash, "sum(money)", [{uid, PlayerId}, {cash_state, 4}]).
	 ?DB_MODULE:select_one(bank_cash, "sum(money)", [{uid, PlayerId}]).

%% 获取玩家营商转入金额
get_transfer_money(PlayerId)->
	 ?DB_LOG_MODULE:select_one(log_bank_transfer, "sum(money)", [{type, 2}, {uid, PlayerId}]).
	 
%% 查询代理信息
get_agent_info(Page) when is_integer(Page) andalso Page > 0 ->
	?DB_MODULE:select_all(agent_account, "agent_id, agent_name, qq, wechat, star_level, click_count", 
		[{state, 0}], [], [(Page-1)*6, Page*6]);

get_agent_info(_Page) ->
	error.

%% 代理充值评价
insert_agent_comment(AgentId, Publisher, Comment) ->
	?DB_MODULE:insert(agent_comment, [agent_id, publisher, comment, create_time], 
						  [AgentId, Publisher, Comment, util:unixtime()]).

%% 联系客户
insert_service_comment(PlayerId, Comment) ->
	?DB_MODULE:insert(service_comment, [uid, comment, create_time], 
						  [PlayerId, Comment, util:unixtime()]).

%% 玩家提现记录
insert_bank_cash(Uid, BankCoin, Money, Alipay, AlipayName) ->
	?DB_MODULE:insert(bank_cash, [uid, bank_coin, money, alipay, alipay_name, create_time], 
						  [Uid, BankCoin, Money, Alipay, AlipayName, util:unixtime()]).

%% 写入后台提现审批表（客户端提现申请镜像）
insert_withdraw_order(Uid, Alipay, AlipayName, Money) ->
	try ?DB_MODULE:insert(ky_withdraw_orders, [player_id,account,account_name,amount,status,apply_time,operator,remark,source],
		[Uid, Alipay, AlipayName, Money, 0, util:unixtime(), "client", "", "client"]) catch _:_ -> ok end.

% %% 查询玩家转账记录点赞数量
% get_player_transfer_click(Id) ->
% 	?DB_LOG_MODULE:select_row(log_bank_transfer,"click_count",[{id,Id}],[],[1]).

% %% 更新玩家转账记录点赞数量
% update_player_transfer_click(Id) ->
% 	[[OldClickCount]] = get_player_transfer_click(Id),
%     ?DB_LOG_MODULE:update(log_bank_transfer,[{click_count, OldClickCount+1}],[{id, Id}]).
