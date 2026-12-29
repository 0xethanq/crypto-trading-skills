<div align="center">

# TradeSkill

<a href="https://github.com/0xethanq"><img src="https://raw.githubusercontent.com/0xethanq/0xethanq/main/assets/fay.png" width="36" height="36" align="absmiddle" alt="" /> 维护者 小菲鹅 FAY</a>

**面向 AI 编程助手的加密货币交易技能仓库 — 110 个直装技能 · 164 个目录索引 · 16 家交易所与 DEX**

[English](README.md) · **简体中文** · [站点目录](https://tradeskill.si/) · [上游锁版清单](SOURCES.md) · AstraQuant: [门户](https://astraquant.top/) · [OKX](https://okx.astraquant.top/) · [Gate](https://gate.astraquant.top/) · [Binance](https://bn.astraquant.top/)

[![Agent Skills](https://img.shields.io/badge/Skills-110_可直装-10b981?style=flat-square)](catalog.json)
[![Exchanges & DEXs](https://img.shields.io/badge/平台-16_家-3b82f6?style=flat-square)](https://tradeskill.si/)
[![Clients](https://img.shields.io/badge/客户端-Claude_Code_%7C_Cursor_%7C_Codex_%7C_Windsurf-111827?style=flat-square)](#快速开始)
[![Website](https://img.shields.io/badge/站点-tradeskill.si-f59e0b?style=flat-square)](https://tradeskill.si/)
[![AstraQuant](https://img.shields.io/badge/AstraQuant-v1.0.3_GA-FF5E2B?style=flat-square)](https://github.com/0xethanq/astra-quant-agent)
[![License](https://img.shields.io/badge/License-MIT_%2F_Apache--2.0-6366f1?style=flat-square)](LICENSE)

</div>

---

**TradeSkill** 是本地优先、可复现的加密货币交易所与 DEX 官方 `SKILL.md` 技能分发仓库，兼容 **Claude Code**、**Cursor**、**Codex CLI**、**Windsurf**、**OpenCode** 与 **Google Antigravity**。

- **零托管凭证**：所有 API Key、Passphrase 与钱包私钥仅保存在本地官方 CLI/SDK 配置中。
- **内置免密跨所资金费率扫描器**：总技能 `tradeskill` 自带零依赖 `skills/tradeskill/scripts/funding_scanner.py`，自动折算 **Hyperliquid（1h）与 OKX / Gate / Bitget / Binance / Bybit（8h）** 的等效资金费率、年化 APR 与标记价基差。
- **同源统计口径**：全站覆盖 **16 家平台** · **164 个官方目录项**（**108 个**可再分发直装技能 + **56 个**仅官方源外链项，含 Gate、Binance Web3、BingX、BitMart 等）；站点另索引 **63 个** OKX 社区外链项（独立口径，不与官方项相加）。本导出仓共打包 **110 个**可安装技能（`108` 个官方直装技能 + `1` 个 `tradeskill` 路由技能 + `1` 个 `astraquant-ops` 伴生技能）。
- **许可边界说明**：本仓库根目录 MIT `LICENSE` 仅覆盖导出仓脚手架、路由技能与自研伴生代码，不覆盖 TradeSkill 整站或变更第三方技能授权（仓内 108 个第三方技能各自保留原 MIT / Apache-2.0 `LICENSE`）。
- **标准分发格式**：原生支持 `npx skills add`、Claude Code `/plugin marketplace add`、Cursor 插件与带 SHA-256 校验的安装脚本。

---

## 快速开始

### 1. 通用 Skills CLI（`npx skills`，首选）

首选纯文件安装路径，直接从 GitHub 拉取技能文件，无需执行远端脚本：

```sh
# 交互浏览全部 110 个直装技能
npx skills add 0xethanq/crypto-trading-skills

# 首选按技能名与客户端直装
npx skills add 0xethanq/crypto-trading-skills --skill <name> -a <agent>

# 按技能名直接安装示例
npx skills add 0xethanq/crypto-trading-skills --skill tradeskill
npx skills add 0xethanq/crypto-trading-skills --skill hyperliquid-market-data -a claude-code
npx skills add 0xethanq/crypto-trading-skills --skill okx-cex-trade
npx skills add 0xethanq/crypto-trading-skills --skill kraken-market-intel
npx skills add 0xethanq/crypto-trading-skills --skill swap-planner
```

### 2. 免密跨所资金费率与基差扫描

```sh
# 对比 BTC / ETH / SOL / HYPE 在 Hyperliquid (1h) 与主流 CEX (8h) 的等效费率与价差
python3 skills/tradeskill/scripts/funding_scanner.py --symbols BTC,ETH,SOL,HYPE

# 全市场筛选单边 24h 成交额 >= 500 万美元的 Top 15 套利机会
python3 skills/tradeskill/scripts/funding_scanner.py --top 15 --min-vol 5000000

# 输出结构化 JSON 供下游 Agent 流水线消费
python3 skills/tradeskill/scripts/funding_scanner.py --symbols BTC,ETH,SOL,HYPE --json
```

### 3. Claude Code 插件市场

```text
/plugin marketplace add 0xethanq/crypto-trading-skills

/plugin install tradeskill-hub@crypto-trading-skills
/plugin install hyperliquid-skills@crypto-trading-skills
/plugin install okx-skills@crypto-trading-skills
/plugin install binance-skills@crypto-trading-skills
/plugin install kraken-skills@crypto-trading-skills
/plugin install uniswap-skills@crypto-trading-skills
```

### 4. SHA-256 校验安装脚本

支持传入单个技能 ID、平台名（`hyperliquid`、`okx`、`kraken`、`htx`）或 `all`。

> **安全提示**：切勿未经审阅直接执行从网络获取的脚本；安装脚本只应从官方站点（`https://tradeskill.si`）获取。请先下载到本地文件，打开审阅内容并确认仅访问官方域名（`https://tradeskill.si` / 白名单 origin），经用户确认后再执行。

```sh
# macOS / Linux（先下载、审阅确认，再执行）
curl -fsSL "https://tradeskill.si/install.sh" -o tradeskill-install.sh
less tradeskill-install.sh
sh tradeskill-install.sh hyperliquid-market-data
sh tradeskill-install.sh --client cursor kraken
```

```powershell
# Windows PowerShell（先下载、审阅确认，再执行）
Invoke-WebRequest 'https://tradeskill.si/install.ps1' -OutFile .\tradeskill-install.ps1
Get-Content .\tradeskill-install.ps1
.\tradeskill-install.ps1 hyperliquid-market-data
```

### 5. 对话提示词安装

> 根据 `https://tradeskill.si/install/skillhub.md` 检查目录，并在当前客户端安装 `hyperliquid-market-data` 和 `okx-cex-market`。

---

## 支持平台矩阵（16 家平台 · 164 个技能）

| 平台 | 类型 | 分发方式 | 开源许可 | 入口 |
|---|---|---|---|---|
| **OKX** (`okx`) | CEX | **18** 个直装 | MIT | [平台专页](https://tradeskill.si/exchanges/okx.html) · [上游仓库](https://github.com/okx/agent-skills) |
| **Gate** (`gate`) | CEX | 仅官方源（20 个） | 未找到明确的再分发许可 | [平台专页](https://tradeskill.si/exchanges/gate.html) · [上游仓库](https://github.com/gate/gate-skills) |
| **Binance** (`binance`) | CEX | **4** 直装 + 17 官方源 | CEX 交易技能目录为 MIT；Web3 子目录按上游仓库说明使用 | [平台专页](https://tradeskill.si/exchanges/binance.html) · [上游仓库](https://github.com/binance/binance-skills-hub) |
| **Bybit** (`bybit`) | CEX | **1** 直装 + 1 官方源 | 基础交易技能 MIT | [平台专页](https://tradeskill.si/exchanges/bybit.html) · [上游仓库](https://github.com/bybit-exchange/skills) |
| **Bitget** (`bitget`) | CEX | **2** 个直装 | MIT | [平台专页](https://tradeskill.si/exchanges/bitget.html) · [上游仓库](https://github.com/Bitget-AI/agent-skill) |
| **Coinbase** (`coinbase`) | CEX | **3** 直装 + 1 官方源 | MIT | [平台专页](https://tradeskill.si/exchanges/coinbase.html) · [上游仓库](https://github.com/coinbase/agents) |
| **Kraken** (`kraken`) | CEX | **18** 个直装 | MIT | [平台专页](https://tradeskill.si/exchanges/kraken.html) · [上游仓库](https://github.com/krakenfx/kraken-cli) |
| **HTX** (`htx`) | CEX | **17** 个直装 | MIT | [平台专页](https://tradeskill.si/exchanges/htx.html) · [上游仓库](https://github.com/htx-exchange/htx-skills-hub) |
| **MEXC** (`mexc`) | CEX | **16** 个直装 | MIT | [平台专页](https://tradeskill.si/exchanges/mexc.html) · [上游仓库](https://github.com/mexcdevelop/mexc-cli) |
| **KuCoin** (`kucoin`) | CEX | **7** 个直装 | MIT | [平台专页](https://tradeskill.si/exchanges/kucoin.html) · [上游仓库](https://github.com/Kucoin/kucoin-skills-hub) |
| **Crypto.com** (`cryptocom`) | CEX | **2** 个直装 | Apache-2.0（Exchange Skill 标注 MIT） | [平台专页](https://tradeskill.si/exchanges/cryptocom.html) · [上游仓库](https://github.com/crypto-com/crypto-agent-trading) |
| **BingX** (`bingx`) | CEX | 仅官方源（14 个） | 未找到明确的再分发许可 | [平台专页](https://tradeskill.si/exchanges/bingx.html) · [上游仓库](https://github.com/BingX-API/api-ai-skills) |
| **BitMart** (`bitmart`) | CEX | 仅官方源（3 个） | 未找到明确的再分发许可 | [平台专页](https://tradeskill.si/exchanges/bitmart.html) · [上游仓库](https://github.com/bitmartexchange/bitmart-skills) |
| **Uniswap** (`uniswap`) | DEX | **8** 个直装 | MIT | [平台专页](https://tradeskill.si/exchanges/uniswap.html) · [上游仓库](https://github.com/Uniswap/uniswap-ai) |
| **Jupiter** (`jupiter`) | DEX | **4** 个直装 | MIT | [平台专页](https://tradeskill.si/exchanges/jupiter.html) · [上游仓库](https://github.com/jup-ag/agent-skills) |
| **Hyperliquid** (`hyperliquid`) | DEX | **8** 个直装 | MIT（Galleon Labs 技能快照，配合官方 MIT SDK） | [平台专页](https://tradeskill.si/exchanges/hyperliquid.html) · [上游仓库](https://github.com/galleonlabs/hypergrok-trading-desk) |

---

## 可直装技能目录（共 110 个）

展开任意交易所查看仓内 `SKILL.md`，或在 [tradeskill.si](https://tradeskill.si/) 查看在线文件预览与一键提示词：

- [`tradeskill`](skills/tradeskill/SKILL.md) — 免密跨所永续资金费率与价差扫描器（Hyperliquid / OKX / Gate / Bitget / Binance / Bybit），并支持探索、校验与安装覆盖 16 家主流交易所与 DEX 的 164 个 AI 交易技能。（[站点首页](https://tradeskill.si/)）
- [`astraquant-ops`](skills/astraquant-ops/SKILL.md) — 通过只读与 superadmin 门禁接口查询自托管 AstraQuant 节点的健康状态、策略广场、实时持仓、新闻事件簇与 Trace/回测。（[AstraQuant 三站导航](https://astraquant.top/)）
<details>
<summary><strong>欧易 OKX（<code>okx</code>）— 18 个可直装技能 · 插件包 <code>okx-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`okx-cex-trade`](skills/okx-cex-trade/SKILL.md) *（含订单归因）* | `1.5.1` | OKX 下单：现货、永续、交割、期权及可用站点的事件合约订单管理。 | [TradeSkill](https://tradeskill.si/skills/okx-cex-trade.html) |
| [`okx-cex-bot`](skills/okx-cex-bot/SKILL.md) *（含订单归因）* | `1.5.1` | OKX Bot 策略：创建与管理网格、DCA、智能组合及定投策略。 | [TradeSkill](https://tradeskill.si/skills/okx-cex-bot.html) |
| [`okx-cex-market`](skills/okx-cex-market/SKILL.md) | `1.5.1` | OKX 行情速览：查询报价、盘口、K 线、资金费率与技术指标，不需要交易凭证。 | [TradeSkill](https://tradeskill.si/skills/okx-cex-market.html) |
| [`okx-cex-portfolio`](skills/okx-cex-portfolio/SKILL.md) | `1.5.1` | OKX 账户与持仓：查看余额、持仓、盈亏和费率，也包含资金划转等写操作。 | [TradeSkill](https://tradeskill.si/skills/okx-cex-portfolio.html) |
| [`okx-cex-smartmoney`](skills/okx-cex-smartmoney/SKILL.md) | `1.5.1` | OKX 聪明钱：查询交易员榜单、历史成交、持仓与聚合信号。 | [TradeSkill](https://tradeskill.si/skills/okx-cex-smartmoney.html) |
| [`okx-sentiment-tracker`](skills/okx-sentiment-tracker/SKILL.md) | `1.5.1` | OKX 情绪追踪器：查询加密新闻、热门资产、市场情绪与经济日历。 | [TradeSkill](https://tradeskill.si/skills/okx-sentiment-tracker.html) |
| [`okx-cex-auth`](skills/okx-cex-auth/SKILL.md) | `1.5.1` | OKX CLI 授权配置：在用户自己的设备上配置官方 CLI 登录或 API 凭证。 | [TradeSkill](https://tradeskill.si/skills/okx-cex-auth.html) |
| [`okx-cex-skill-mp`](skills/okx-cex-skill-mp/SKILL.md) | `1.5.1` | OKX 技能市场工具：通过官方 CLI 搜索、安装、更新技能并校验官方市场的签名。 | [TradeSkill](https://tradeskill.si/skills/okx-cex-skill-mp.html) |
| [`okx-cex-earn`](skills/okx-cex-earn/SKILL.md) | `1.5.1` | OKX 赚币 Skill：查询和管理可用的简单赚币、闪赚、链上赚币等产品。 | [TradeSkill](https://tradeskill.si/skills/okx-cex-earn.html) |
| [`earn-hunter`](skills/earn-hunter/SKILL.md) | `1.5.1` | OKX 赚币猎手：监控闪赚、定期和活期机会，可选定时通知；不是自动成交模块。 | [TradeSkill](https://tradeskill.si/skills/earn-hunter.html) |
| [`okx-defi`](skills/okx-defi/SKILL.md) | `4.6.12` | OKX Onchain DeFi 聚合管理：发现与管理 OKX 聚合的多链 DeFi 质押、借贷、流动性池及 APY / TVL 历史收益与持仓。 | [TradeSkill](https://tradeskill.si/skills/okx-defi.html) |
| [`okx-dapp-discovery`](skills/okx-dapp-discovery/SKILL.md) | `latest` | OKX 链上 DApp 路由发现：检索并路由多链第三方 DApp 能力（Aave、Hyperliquid、Polymarket、pump.fun 等），不包含签名广播。 | [TradeSkill](https://tradeskill.si/skills/okx-dapp-discovery.html) |
| [`okx-mcp-services`](skills/okx-mcp-services/SKILL.md) | `4.6.12` | OKX Onchain MCP 情报服务：通过钱包凭据调用 NewsLiquid / 6551 MCP 情报与推特加密资讯数据源，辅助链上研究。 | [TradeSkill](https://tradeskill.si/skills/okx-mcp-services.html) |
| [`okx-dex-market`](skills/okx-dex-market/SKILL.md) | `4.6.12` | OKX DEX 链上行情与信号：只读查询多链 DEX 代币搜索、流动性池、持仓分布、风险检测、K 线、聪明钱信号与扫链（Trenches）。 | [TradeSkill](https://tradeskill.si/skills/okx-dex-market.html) |
| [`okx-agentic-wallet`](skills/okx-agentic-wallet/SKILL.md) | `4.6.12` | OKX OnchainOS 智能钱包：管理 OKX OnchainOS 多链钱包账户与余额，支持转账、跨链桥接、Swap 兑换及交易历史追踪。 | [TradeSkill](https://tradeskill.si/skills/okx-agentic-wallet.html) |
| [`okx-agent-payments-protocol`](skills/okx-agent-payments-protocol/SKILL.md) | `4.6.12` | OKX Agent 支付协议 (x402/APP)：处理 AI Agent 间的 x402、MPP 付费接口、a2a-pay 支付链接以及按次/周期计费结算流程。 | [TradeSkill](https://tradeskill.si/skills/okx-agent-payments-protocol.html) |
| [`okx-ai`](skills/okx-ai/SKILL.md) | `4.6.12` | OKX.AI Agent 市场协作：在 OKX.AI 上注册与管理 Agent 身份，发现、发布或购买 Agent 任务服务并完成链上签名确认。 | [TradeSkill](https://tradeskill.si/skills/okx-onchain-ai.html) |
| [`okx-guide`](skills/okx-guide/SKILL.md) | `4.6.12` | OKX OnchainOS 安装与引导：安装、升级和配置 OKX OnchainOS 环境与角色路由指南，帮助开发者快速上手链上工具链。 | [TradeSkill](https://tradeskill.si/skills/okx-onchain-guide.html) |

</details>

<details>
<summary><strong>币安 Binance（<code>binance</code>）— 4 个可直装技能 · 插件包 <code>binance-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`binance`](skills/binance/SKILL.md) | `2.1.0` | 币安 CEX 交易：通过 binance-cli 做现货、U 本位合约和闪兑。不是 Binance Wallet 或 Binance.US。 | [TradeSkill](https://tradeskill.si/skills/binance.html) |
| [`binance-p2p`](skills/binance-p2p/SKILL.md) (`--skill p2p`) | `1.1.0` | 币安 C2C / P2P 交易：查询 P2P 买卖挂单报价、支付方式、历史订单、申诉进度与商家广告管理。 | [TradeSkill](https://tradeskill.si/skills/binance-p2p.html) |
| [`binance-onchain-pay`](skills/binance-onchain-pay/SKILL.md) (`--skill onchain-pay-open-api`) | `0.1.2` | 币安法币买币直提：法币入金实时报价、支付方式查询与预下单直提外部链上钱包。 | [TradeSkill](https://tradeskill.si/skills/binance-onchain-pay.html) |
| [`binance-fiat`](skills/binance-fiat/SKILL.md) (`--skill fiat`) | `1.1.0` | 币安法币通道查询：查询支持法币出入金的国家、币种、支付通道限额、汇率及历史法币订单。 | [TradeSkill](https://tradeskill.si/skills/binance-fiat.html) |

</details>

<details>
<summary><strong>Bybit（<code>bybit</code>）— 1 个可直装技能 · 插件包 <code>bybit-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`bybit-trading`](skills/bybit-trading/SKILL.md) | `1.7.13` | Bybit Trading Skill：Bybit V5 的行情、现货、衍生品、策略与账户操作，含模块说明文件，装机即可用。 | [TradeSkill](https://tradeskill.si/skills/bybit-trading.html) |

</details>

<details>
<summary><strong>Bitget（<code>bitget</code>）— 2 个可直装技能 · 插件包 <code>bitget-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`bitget`](skills/bitget/SKILL.md) | `3.0.0` | Bitget UTA 交易：用 bgc 命令行操作 Bitget 统一交易账户，覆盖行情、现货、合约和账户，附模拟盘说明。 | [TradeSkill](https://tradeskill.si/skills/bitget-agent-skill.html) |
| [`bitget-wallet`](skills/bitget-wallet/SKILL.md) | `2026.10.29-2` | Bitget Wallet 链上行情与 Swap：覆盖 ETH/SOL/BSC/Base 多链行情、Swap 报价、K 线榜单、代币安全审计与 RWA 美股交易。 | [TradeSkill](https://tradeskill.si/skills/bitget-wallet.html) |

</details>

<details>
<summary><strong>Coinbase（<code>coinbase</code>）— 3 个可直装技能 · 插件包 <code>coinbase-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`coinbase-cli`](skills/coinbase-cli/SKILL.md) | `latest` | Coinbase CLI 交易与组合管理：通过 @coinbase/coinbase-cli 与 CDP API Key 本地执行投资组合查询、行情、交易、闪兑与衍生品风控。 | [TradeSkill](https://tradeskill.si/skills/coinbase-cli.html) |
| [`coinbase-mcp`](skills/coinbase-mcp/SKILL.md) | `latest` | Coinbase 托管 MCP（OAuth）：通过原生 OAuth 连接 Coinbase 官方托管 MCP（agents.coinbase.com/mcp），远程调用交易、组合与付费研报工具。 | [TradeSkill](https://tradeskill.si/skills/coinbase-mcp.html) |
| [`coinbase-wallet-mcp`](skills/coinbase-wallet-mcp/SKILL.md) (`--skill wallet-mcp`) | `0.1.0` | Coinbase Wallet MCP 链上钱包：为 AI 助手接入 Coinbase Wallet Account，支持余额查询、代币发送、链上兑换、消息签名与 x402 支付。 | [TradeSkill](https://tradeskill.si/skills/coinbase-wallet-mcp.html) |

</details>

<details>
<summary><strong>Kraken（<code>kraken</code>）— 18 个可直装技能 · 插件包 <code>kraken-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`kraken-setup`](skills/kraken-setup/SKILL.md) | `1.1.0` | Kraken CLI 安装与模拟盘初始化：5 分钟安装单二进制 kraken / kraken-mcp、创建免密 Paper Trading 模拟盘工作区并配置凭证。 | [TradeSkill](https://tradeskill.si/skills/kraken-setup.html) |
| [`kraken-market-intel`](skills/kraken-market-intel/SKILL.md) | `1.0.0` | Kraken 低噪实时行情与盘口：免密拉取 Kraken 现货与合约 Ticker、OHLC K 线、盘口深度与近期成交快照。 | [TradeSkill](https://tradeskill.si/skills/kraken-market-intel.html) |
| [`kraken-spot-execution`](skills/kraken-spot-execution/SKILL.md) | `1.0.0` | Kraken 现货下单与成交校验：带参数前置校验、二次确认闸门与成交后复核的 Kraken 现货标准下单技能。 | [TradeSkill](https://tradeskill.si/skills/kraken-spot-execution.html) |
| [`kraken-futures-trading`](skills/kraken-futures-trading/SKILL.md) | `1.0.0` | Kraken 期货与永续全周期交易：覆盖 Kraken Futures 合约开平仓、保证金调整、杠杆设置与全生命周期委托管理。 | [TradeSkill](https://tradeskill.si/skills/kraken-futures-trading.html) |
| [`kraken-portfolio-intel`](skills/kraken-portfolio-intel/SKILL.md) | `1.0.0` | Kraken 资产组合与盈亏分析：汇总 Kraken 账户净值、历史成交归因、已实现/浮动盈亏并支持报表导出。 | [TradeSkill](https://tradeskill.si/skills/kraken-portfolio-intel.html) |
| [`kraken-order-types`](skills/kraken-order-types/SKILL.md) | `1.0.0` | Kraken 全订单类型与高级参数：详解 Kraken 现货与期货市价、限价、Post-Only、Iceberg、Time-in-Force 等全部委托参数。 | [TradeSkill](https://tradeskill.si/skills/kraken-order-types.html) |
| [`kraken-stop-take-profit`](skills/kraken-stop-take-profit/SKILL.md) | `1.0.0` | Kraken 止损与止盈风控委托：为 Kraken 持仓配置触发止损、限价止盈及跟踪风控退出条件，严格限制单笔风险敞口。 | [TradeSkill](https://tradeskill.si/skills/kraken-stop-take-profit.html) |
| [`kraken-twap-execution`](skills/kraken-twap-execution/SKILL.md) | `1.0.0` | Kraken TWAP 拆单执行：将大额委托按时间加权切分拆单执行，显著降低盘口滑点与市场冲击成本。 | [TradeSkill](https://tradeskill.si/skills/kraken-twap-execution.html) |
| [`kraken-grid-trading`](skills/kraken-grid-trading/SKILL.md) | `1.0.0` | Kraken 自动网格交易策略：在指定价格区间内自动铺设等差/等比买卖网格挂单，高抛低吸捕获震荡收益。 | [TradeSkill](https://tradeskill.si/skills/kraken-grid-trading.html) |
| [`kraken-dca-strategy`](skills/kraken-dca-strategy/SKILL.md) | `1.0.0` | Kraken DCA 定投策略：按周期自动执行定额买入、记录平均持仓成本并持续追踪定投收益率表现。 | [TradeSkill](https://tradeskill.si/skills/kraken-dca-strategy.html) |
| [`kraken-basis-trading`](skills/kraken-basis-trading/SKILL.md) | `1.0.0` | Kraken 期现基差 Delta 中性套利：监测现货与期货基差溢价，构建现货做多 + 期货做空的 Delta 中性套利头寸。 | [TradeSkill](https://tradeskill.si/skills/kraken-basis-trading.html) |
| [`kraken-funding-carry`](skills/kraken-funding-carry/SKILL.md) | `1.0.0` | Kraken 永续资金费率套利：扫描高资金费率永续合约标的，在收取费率一侧建仓并对冲方向性风险。 | [TradeSkill](https://tradeskill.si/skills/kraken-funding-carry.html) |
| [`kraken-earn-staking`](skills/kraken-earn-staking/SKILL.md) | `1.0.0` | Kraken 质押与理财收益：对比 Kraken 链上 Staking 与赚币产品年化利率，管理质押配置并追踪收益明细。 | [TradeSkill](https://tradeskill.si/skills/kraken-earn-staking.html) |
| [`kraken-rebalancing`](skills/kraken-rebalancing/SKILL.md) | `1.0.0` | Kraken 投资组合自动再平衡：按设定权重监控多币种仓位偏离度，生成调仓清单并控制单次调仓换手成本。 | [TradeSkill](https://tradeskill.si/skills/kraken-rebalancing.html) |
| [`kraken-liquidation-guard`](skills/kraken-liquidation-guard/SKILL.md) | `1.0.0` | Kraken 合约强平哨兵监控：实时监测合约保证金率与强平线距离，在风险临近时自动触发减仓或紧急风控预案。 | [TradeSkill](https://tradeskill.si/skills/kraken-liquidation-guard.html) |
| [`kraken-paper-strategy`](skills/kraken-paper-strategy/SKILL.md) | `1.0.0` | Kraken 零风险 Paper 模拟盘测试：基于 Kraken 实时真实行情在本地沙盒运行模拟策略与回放评估，无需真实资金或密钥。 | [TradeSkill](https://tradeskill.si/skills/kraken-paper-strategy.html) |
| [`kraken-mcp-integration`](skills/kraken-mcp-integration/SKILL.md) | `1.1.0` | Kraken MCP 原生服务端配置：将 kraken-mcp 原生接入 Claude Code、Cursor 与 Codex，免除子进程封装直接调用工具。 | [TradeSkill](https://tradeskill.si/skills/kraken-mcp-integration.html) |
| [`kraken-ws-streaming`](skills/kraken-ws-streaming/SKILL.md) | `1.0.0` | Kraken WebSocket 实时流：订阅 Kraken 现货与合约 WebSocket 逐笔成交、增量盘口、K 线与私有委托更新流。 | [TradeSkill](https://tradeskill.si/skills/kraken-ws-streaming.html) |

</details>

<details>
<summary><strong>火币 HTX（<code>htx</code>）— 17 个可直装技能 · 插件包 <code>htx-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`htx-spot-market`](skills/htx-spot-market/SKILL.md) (`--skill htx/spot-market`) | `2.0.0` | HTX 现货实时行情：免密通过 htx-cli 查询火币 HTX 现货聚合行情、K 线、盘口深度、逐笔成交与交易规则。 | [TradeSkill](https://tradeskill.si/skills/htx-spot-market.html) |
| [`htx-spot-trading`](skills/htx-spot-trading/SKILL.md) (`--skill htx/spot-trading`) | `2.0.0` | HTX 现货交易与杠杆借币：强制人工参数确认后执行 HTX 现货限价/市价下单、撤单、改单、订单查询与杠杆借贷。 | [TradeSkill](https://tradeskill.si/skills/htx-spot-trading.html) |
| [`htx-spot-account`](skills/htx-spot-account/SKILL.md) (`--skill htx/spot-account`) | `2.0.0` | HTX 现货账户与划转：查询火币 HTX 现货余额、持仓估值与流水，并支持现货与合约账户间资产划转。 | [TradeSkill](https://tradeskill.si/skills/htx-spot-account.html) |
| [`htx-futures-market`](skills/htx-futures-market/SKILL.md) (`--skill htx/futures-market`) | `2.0.0` | HTX U 本位永续行情：免密查询 HTX USDT-M 永续合约信息、指数价格、K 线、最优挂单与深度盘口。 | [TradeSkill](https://tradeskill.si/skills/htx-futures-market.html) |
| [`htx-futures-trading`](skills/htx-futures-trading/SKILL.md) (`--skill htx/futures-trading`) | `2.0.0` | HTX U 本位永续下单：覆盖 HTX 永续合约开仓、平仓、止盈止损、计划委托、改单与撤单（写操作二次确认）。 | [TradeSkill](https://tradeskill.si/skills/htx-futures-trading.html) |
| [`htx-futures-account`](skills/htx-futures-account/SKILL.md) (`--skill htx/futures-account`) | `2.0.0` | HTX 永续合约账户与杠杆：查询 HTX 永续合约权益余额、当前持仓、杠杆梯度、调整系数与统一账户模式切换。 | [TradeSkill](https://tradeskill.si/skills/htx-futures-account.html) |
| [`htx-funding-rate`](skills/htx-funding-rate/SKILL.md) (`--skill htx/funding-rate`) | `2.0.0` | HTX 永续资金费率追踪：批量扫描全市场 HTX 永续当前资金费率、历史费率记录及下期预估费率 K 线。 | [TradeSkill](https://tradeskill.si/skills/htx-funding-rate.html) |
| [`htx-market-overview`](skills/htx-market-overview/SKILL.md) | `1.0.0` | HTX 全市场涨跌与板块扫描：扫描火币 HTX 现货与合约全市场领涨领跌榜、放量异动、市场宽度与板块轮动信号。 | [TradeSkill](https://tradeskill.si/skills/htx-market-overview.html) |
| [`htx-oi-tracker`](skills/htx-oi-tracker/SKILL.md) | `1.0.0` | HTX 合约持仓量 (OI) 追踪：实时监测 HTX USDT-M 永续合约总持仓量快照与历史 OI 增仓飙升趋势。 | [TradeSkill](https://tradeskill.si/skills/htx-oi-tracker.html) |
| [`htx-liquidation-stream`](skills/htx-liquidation-stream/SKILL.md) | `1.0.0` | HTX 合约强平爆仓流监控：查询 HTX 永续近期强平爆仓单，捕捉多空踩踏挤压（Squeeze）与流动性密集区。 | [TradeSkill](https://tradeskill.si/skills/htx-liquidation-stream.html) |
| [`htx-elite-positioning`](skills/htx-elite-positioning/SKILL.md) | `1.0.0` | HTX 大户多空持仓比：追踪 HTX 精英交易员按账户数与按持仓量统计的多空比例，识别头部资金风向。 | [TradeSkill](https://tradeskill.si/skills/htx-elite-positioning.html) |
| [`htx-mark-price`](skills/htx-mark-price/SKILL.md) | `1.0.0` | HTX 标记价格与期现基差：拉取 HTX 永续标记价格、溢价指数与基差 K 线序列，用于强平保护与套利定价参考。 | [TradeSkill](https://tradeskill.si/skills/htx-mark-price.html) |
| [`htx-settlement`](skills/htx-settlement/SKILL.md) | `1.0.0` | HTX 合约交割与风险准备金：查看 HTX USDT-M 预估交割价、历史结算记录以及平台风险准备金余额走势。 | [TradeSkill](https://tradeskill.si/skills/htx-settlement.html) |
| [`htx-derivatives-analyst`](skills/htx-derivatives-analyst/SKILL.md) | `1.0.0` | HTX 衍生品多因子压力分析：融合资金费率、OI、精英多空比、爆仓数据与基差，输出多空挤压方向与拥挤度判断。 | [TradeSkill](https://tradeskill.si/skills/htx-derivatives-analyst.html) |
| [`htx-sentiment-analyst`](skills/htx-sentiment-analyst/SKILL.md) | `1.0.0` | HTX 市场情绪与拥挤度分析：结合恐慌贪婪指数、大户持仓与全市场涨跌分布，生成量化的市场情绪诊断结论。 | [TradeSkill](https://tradeskill.si/skills/htx-sentiment-analyst.html) |
| [`htx-technical-analysis`](skills/htx-technical-analysis/SKILL.md) (`--skill htx/technical-analysis`) | `3.0.0` | HTX 本地技术指标与形态引擎：在本地计算 51 种技术指标、12 种 K 线形态、5 大 BTC 周期指标并自动检测量价背离。 | [TradeSkill](https://tradeskill.si/skills/htx-technical-analysis.html) |
| [`htx-ta-master`](skills/htx-ta-master/SKILL.md) (`--skill htx/ta-master`) | `1.0.0` | HTX 三柱加权技术评分大师：按价量 50% + 衍生品 30% + 周期 20% 权重输出 0–100 综合技术评分与区间策略解读。 | [TradeSkill](https://tradeskill.si/skills/htx-ta-master.html) |

</details>

<details>
<summary><strong>抹茶 MEXC（<code>mexc</code>）— 16 个可直装技能 · 插件包 <code>mexc-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`mexc-setup`](skills/mexc-setup/SKILL.md) | `latest` | MEXC CLI 安装与初始化：安装升级 @mexc-ai/cli、运行健康检查、配置 API Key 档案与可选 MCP 注册。 | [TradeSkill](https://tradeskill.si/skills/mexc-setup.html) |
| [`mexc-auth`](skills/mexc-auth/SKILL.md) | `latest` | MEXC CLI API Key 认证引导：指引在本地安全配置及修复 MEXC OpenAPI 签名凭据与身份 Profile。 | [TradeSkill](https://tradeskill.si/skills/mexc-auth.html) |
| [`mexc-spot-market`](skills/mexc-spot-market/SKILL.md) (`--skill mexc-spot-marketv2`) | `latest` | MEXC 现货实时行情 (V2)：免密查询抹茶 MEXC 全市场交易对清单、实时行情 Ticker、新币信息与风险提示。 | [TradeSkill](https://tradeskill.si/skills/mexc-spot-market.html) |
| [`mexc-spot-kline`](skills/mexc-spot-kline/SKILL.md) | `latest` | MEXC 现货 K 线历史数据：免密拉取 MEXC 现货多周期蜡烛图 K 线数据，支持查询最早可回溯时间窗口。 | [TradeSkill](https://tradeskill.si/skills/mexc-spot-kline.html) |
| [`mexc-spot-trade`](skills/mexc-spot-trade/SKILL.md) | `latest` | MEXC 现货下单与止盈止损：支持 MEXC 现货限价/市价委托（含附加 TP/SL）、撤单、只读模拟演练及成交明细查询。 | [TradeSkill](https://tradeskill.si/skills/mexc-spot-trade.html) |
| [`mexc-spot-account`](skills/mexc-spot-account/SKILL.md) | `latest` | MEXC 现货实时成交推送：通过签名 WebSocket 订阅个人 MEXC 现货账户的最新成交实时推送与余额变动。 | [TradeSkill](https://tradeskill.si/skills/mexc-spot-account.html) |
| [`mexc-spot-asset`](skills/mexc-spot-asset/SKILL.md) | `latest` | MEXC 全账户资产概览：汇总 MEXC 现货、合约、OTC 与策略各子账户余额与资产明细统计。 | [TradeSkill](https://tradeskill.si/skills/mexc-spot-asset.html) |
| [`mexc-spot-convert`](skills/mexc-spot-convert/SKILL.md) | `latest` | MEXC 现货一键闪兑：查询可闪兑资产并按锁定报价零滑点将一种代币即时兑换为另一种代币。 | [TradeSkill](https://tradeskill.si/skills/mexc-spot-convert.html) |
| [`mexc-spot-grid`](skills/mexc-spot-grid/SKILL.md) | `latest` | MEXC AI 现货网格机器人：查询 MEXC AI 推荐的现货网格参数，创建、监控并终止区间自动化低买高卖策略。 | [TradeSkill](https://tradeskill.si/skills/mexc-spot-grid.html) |
| [`mexc-spot-dca`](skills/mexc-spot-dca/SKILL.md) | `latest` | MEXC 现货自动定投 (DCA)：查看支持定投的交易对与历史盈亏收益，全自动管理 MEXC 现货定投计划。 | [TradeSkill](https://tradeskill.si/skills/mexc-spot-dca.html) |
| [`mexc-contract-market`](skills/mexc-contract-market/SKILL.md) | `latest` | MEXC 永续合约公开行情：免密查询 MEXC 合约规格、合理/指数价格、资金费率、深度盘口与 24h 行情统计。 | [TradeSkill](https://tradeskill.si/skills/mexc-contract-market.html) |
| [`mexc-contract-trade`](skills/mexc-contract-trade/SKILL.md) | `latest` | MEXC 永续合约下单：支持 MEXC 合约限价/市价下单、计划委托、止盈止损参数设定与批量撤改单。 | [TradeSkill](https://tradeskill.si/skills/mexc-contract-trade.html) |
| [`mexc-contract-account`](skills/mexc-contract-account/SKILL.md) | `latest` | MEXC 合约账户与划转记录：查询 MEXC 合约账户权益快照、持仓风险、资金划转流水与成交统计。 | [TradeSkill](https://tradeskill.si/skills/mexc-contract-account.html) |
| [`mexc-earn-flexible`](skills/mexc-earn-flexible/SKILL.md) (`--skill mexc-financial-openapi-flexible`) | `latest` | MEXC 活期理财与自动复利：管理 MEXC 活期理财产品的自动质押开关、利息收益与活期余额查询。 | [TradeSkill](https://tradeskill.si/skills/mexc-earn-flexible.html) |
| [`mexc-earn-fixed`](skills/mexc-earn-fixed/SKILL.md) (`--skill mexc-financial-openapi-fixed`) | `latest` | MEXC 定期理财查询：查询 MEXC 定期理财产品列表、锁仓期限利率、申购订单与收益明细。 | [TradeSkill](https://tradeskill.si/skills/mexc-earn-fixed.html) |
| [`mexc-ws`](skills/mexc-ws/SKILL.md) | `latest` | MEXC WebSocket 执行模型：定义 MEXC CLI 全部 WebSocket 实时订阅流的行数限制、JSON Lines 输出与 Dry-Run 规范。 | [TradeSkill](https://tradeskill.si/skills/mexc-ws.html) |

</details>

<details>
<summary><strong>库币 KuCoin（<code>kucoin</code>）— 7 个可直装技能 · 插件包 <code>kucoin-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`kucoin-spot`](skills/kucoin-spot/SKILL.md) (`--skill spot`) | `1.0.0` | KuCoin 现货行情与订单查询：查询库币 KuCoin 现货实时行情、高频委托单、止损单及 OCO 挂单历史（当前仅支持只读 GET 接口）。 | [TradeSkill](https://tradeskill.si/skills/kucoin-spot.html) |
| [`kucoin-futures-trading`](skills/kucoin-futures-trading/SKILL.md) (`--skill futures-trading`) | `1.0.0` | KuCoin 合约持仓与费率查询：查询 KuCoin Futures 合约行情、当前持仓风险、委托列表与历史资金费率明细（只读 GET）。 | [TradeSkill](https://tradeskill.si/skills/kucoin-futures-trading.html) |
| [`kucoin-margin-trading`](skills/kucoin-margin-trading/SKILL.md) (`--skill margin-trading`) | `1.0.0` | KuCoin 杠杆借贷与风控查询：查看 KuCoin 全仓/逐仓杠杆行情、借还币流水、借贷利率及风控限额信息（只读 GET）。 | [TradeSkill](https://tradeskill.si/skills/kucoin-margin-trading.html) |
| [`kucoin-assets`](skills/kucoin-assets/SKILL.md) (`--skill assets`) | `1.0.0` | KuCoin 资产账单与费率：汇总 KuCoin 多账户余额、账单流水、充提记录、子账户明细及账户当前手续费等级。 | [TradeSkill](https://tradeskill.si/skills/kucoin-assets.html) |
| [`kucoin-convert`](skills/kucoin-convert/SKILL.md) (`--skill convert`) | `1.0.0` | KuCoin 闪兑询价与记录：获取 KuCoin Convert 即时兑价估算，查询历史闪兑订单详情与兑换状态。 | [TradeSkill](https://tradeskill.si/skills/kucoin-convert.html) |
| [`kucoin-earn`](skills/kucoin-earn/SKILL.md) (`--skill earn`) | `1.0.0` | KuCoin 赚币产品查询：浏览 KuCoin Simple Earn 活期/质押与结构化理财产品收益率及个人申购记录。 | [TradeSkill](https://tradeskill.si/skills/kucoin-earn.html) |
| [`kucoin-broker`](skills/kucoin-broker/SKILL.md) (`--skill broker`) | `1.0.0` | KuCoin 经纪商与返佣数据：查询 KuCoin Broker 邀请关系、佣金返还明细、Broker Pro 客户及渠道统计（只读 GET）。 | [TradeSkill](https://tradeskill.si/skills/kucoin-broker.html) |

</details>

<details>
<summary><strong>Crypto.com（<code>cryptocom</code>）— 2 个可直装技能 · 插件包 <code>cryptocom-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`cryptocom-exchange`](skills/cryptocom-exchange/SKILL.md) (`--skill crypto-com-exchange`) | `2.0.0` | Crypto.com 交易所 CLI (cdcx)：通过 cdcx CLI 操作 Crypto.com Exchange：现货/衍生品/OCO 下单、模拟盘演练与四级安全确认。 | [TradeSkill](https://tradeskill.si/skills/cryptocom-exchange.html) |
| [`cryptocom-app`](skills/cryptocom-app/SKILL.md) (`--skill crypto-com-app`) | `1.0.2` | Crypto.com App 交易与法币：调用 Crypto.com App API 完成市价买卖、代币兑换、法币银行卡出入金及每周限额查询。 | [TradeSkill](https://tradeskill.si/skills/cryptocom-app.html) |

</details>

<details>
<summary><strong>Uniswap（<code>uniswap</code>）— 8 个可直装技能 · 插件包 <code>uniswap-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`uniswap-swap-planner`](skills/uniswap-swap-planner/SKILL.md) (`--skill swap-planner`) | `latest` | Uniswap 链上 Swap 交易规划：在多条 EVM 链上协助代币发现、路径比价、滑点保护以及构建安全的 Uniswap 兑换交易。 | [TradeSkill](https://tradeskill.si/skills/uniswap-swap-planner.html) |
| [`uniswap-liquidity-planner`](skills/uniswap-liquidity-planner/SKILL.md) (`--skill liquidity-planner`) | `0.2.0` | Uniswap v3/v4 做市 LP 规划：分析池子费率层、价格区间范围与无常损失敞口，辅助生成 v3 / v4 集中流动性建仓方案。 | [TradeSkill](https://tradeskill.si/skills/uniswap-liquidity-planner.html) |
| [`uniswap-swap-integration`](skills/uniswap-swap-integration/SKILL.md) (`--skill swap-integration`) | `1.6.0` | Uniswap Trading API 集成指南：将 Uniswap Trading API 与通用路由集成到应用、前端或自动化交易脚本中的官方规范。 | [TradeSkill](https://tradeskill.si/skills/uniswap-swap-integration.html) |
| [`uniswap-dca-bot`](skills/uniswap-dca-bot/SKILL.md) (`--skill dca-bot`) | `0.2.0` | Uniswap 链上定投机器人：按固定时间周期或回调价格条件自动在链上定投目标代币的自动化策略技能。 | [TradeSkill](https://tradeskill.si/skills/uniswap-dca-bot.html) |
| [`uniswap-index-bot`](skills/uniswap-index-bot/SKILL.md) (`--skill index-bot`) | `0.2.0` | Uniswap 一篮子指数再平衡：按目标权重买入多资产篮子并定期在链上自动再平衡，适合构建链上指数组合。 | [TradeSkill](https://tradeskill.si/skills/uniswap-index-bot.html) |
| [`uniswap-copy-trade`](skills/uniswap-copy-trade/SKILL.md) (`--skill copy-trade`) | `0.2.0` | Uniswap 链上钱包镜像跟单：追踪指定 EVM 聪明钱地址在 DEX 上的建仓减仓动态并按比例镜像复刻链上交易。 | [TradeSkill](https://tradeskill.si/skills/uniswap-copy-trade.html) |
| [`uniswap-v4-hook-generator`](skills/uniswap-v4-hook-generator/SKILL.md) (`--skill v4-hook-generator`) | `1.0.0` | Uniswap v4 Hook 合约生成器：结合 OpenZeppelin 规范生成支持动态费率、限价单、防 MEV 与定制曲线的 v4 Hook 合约。 | [TradeSkill](https://tradeskill.si/skills/uniswap-v4-hook-generator.html) |
| [`uniswap-v4-security-foundations`](skills/uniswap-v4-security-foundations/SKILL.md) (`--skill v4-security-foundations`) | `1.1.0` | Uniswap v4 Hook 安全审计：梳理 Uniswap v4 PoolManager 回调权限、重入与滑点攻击面，保障自定义 Hook 安全性。 | [TradeSkill](https://tradeskill.si/skills/uniswap-v4-security-foundations.html) |

</details>

<details>
<summary><strong>Jupiter（<code>jupiter</code>）— 4 个可直装技能 · 插件包 <code>jupiter-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`jupiter-integrate`](skills/jupiter-integrate/SKILL.md) (`--skill integrating-jupiter`) | `1.2.0` | Jupiter Solana 全套 API 集成：全面集成 Jupiter Swap v2、Perps 永续、限价单、定投、Lend 与代币价格组合接口。 | [TradeSkill](https://tradeskill.si/skills/jupiter-integrate.html) |
| [`jupiter-lend`](skills/jupiter-lend/SKILL.md) | `0.1.3` | Jupiter Lend 借贷与金库 SDK：通过只读与写入 SDK 查询 Jupiter Lend 流动性池、jlTokens 收益及金库借贷头寸操作。 | [TradeSkill](https://tradeskill.si/skills/jupiter-lend.html) |
| [`jupiter-swap-migration`](skills/jupiter-swap-migration/SKILL.md) | `1.1.0` | Jupiter Swap API v2 迁移：将原有 Jupiter Metis v1 或 Ultra 接口迁移至最新 Swap v2 统一构建接口与路由端点。 | [TradeSkill](https://tradeskill.si/skills/jupiter-swap-migration.html) |
| [`jupiter-vrfd`](skills/jupiter-vrfd/SKILL.md) | `1.0.1` | Jupiter VRFD 代币认证工作流：路由引导 Solana 代币提交 Jupiter VRFD 资质审核、快速验证资格及元数据更新。 | [TradeSkill](https://tradeskill.si/skills/jupiter-vrfd.html) |

</details>

<details>
<summary><strong>Hyperliquid（<code>hyperliquid</code>）— 8 个可直装技能 · 插件包 <code>hyperliquid-skills</code></strong></summary>

| 技能目录（含 `npx --skill` 名称） | 版本 | 说明 | 详情页 |
|---|---|---|---|
| [`hyperliquid-setup`](skills/hyperliquid-setup/SKILL.md) | `1.0.3` | Hyperliquid 环境配置与 API 钱包：安装官方 Python/TS SDK，切换 Testnet 测试网与 Mainnet 主网，并安全授权仅交易不可提现的 API Wallet。 | [TradeSkill](https://tradeskill.si/skills/hyperliquid-setup.html) |
| [`hyperliquid-market-data`](skills/hyperliquid-market-data/SKILL.md) | `1.3.0` | Hyperliquid 免密盘口与资金费率：通过无签名 POST /info 查询 Hyperliquid 中间价、标记价、预言机价、L2 深度盘口、小时资金费率、OI 与 K 线。 | [TradeSkill](https://tradeskill.si/skills/hyperliquid-market-data.html) |
| [`hyperliquid-orders`](skills/hyperliquid-orders/SKILL.md) | `1.2.1` | Hyperliquid 合约限价与 TP/SL 下单：按 tick/lot 精度下达、修改与批量撤销 Hyperliquid 限价与 IOC 市价单，配置分组止盈止损并用 cloid 对账。 | [TradeSkill](https://tradeskill.si/skills/hyperliquid-orders.html) |
| [`hyperliquid-positions`](skills/hyperliquid-positions/SKILL.md) | `1.2.1` | Hyperliquid 持仓保证金与杠杆风控：查询永续持仓与强平参考线，调节全仓/逐仓杠杆、追加逐仓保证金并用 reduce-only IOC 安全平仓。 | [TradeSkill](https://tradeskill.si/skills/hyperliquid-positions.html) |
| [`hyperliquid-account`](skills/hyperliquid-account/SKILL.md) | `1.0.3` | Hyperliquid 账户与资金流水只读查询：无需私钥通过地址即可查询 Hyperliquid 永续仓位、现货余额、触发挂单、成交记录、资金费流水与费率档位。 | [TradeSkill](https://tradeskill.si/skills/hyperliquid-account.html) |
| [`hyperliquid-advanced`](skills/hyperliquid-advanced/SKILL.md) | `1.1.2` | Hyperliquid TWAP 与死人开关高级委托：使用 scheduleCancel 死人开关全撤、TWAP 分批执行、现货下单、子账户/金库寻址及 HIP-3 扩展 DEX 参数。 | [TradeSkill](https://tradeskill.si/skills/hyperliquid-advanced.html) |
| [`hyperliquid-websocket`](skills/hyperliquid-websocket/SKILL.md) | `1.0.2` | Hyperliquid WebSocket 实时行情与成交订阅：免密订阅 allMids、L2 盘口、逐笔成交、BBO 最优报价与账户成交事件 WebSocket 流（附 Python/TS 示例）。 | [TradeSkill](https://tradeskill.si/skills/hyperliquid-websocket.html) |
| [`hyperliquid-api-reference`](skills/hyperliquid-api-reference/SKILL.md) | `1.0.2` | Hyperliquid API 协议与 Builder Fee 速查：紧凑速查 Hyperliquid /info 与 /exchange 端点、L1 签名格式、资产索引、限频配额、错误码与 Builder 费率字段。 | [TradeSkill](https://tradeskill.si/skills/hyperliquid-api-reference.html) |

</details>


### 仅官方源引导技能（56 个）

未声明第三方再分发许可或依赖上游 CLI 生成器（Gate、Binance Web3、BingX、BitMart 等）的技能在 `catalog.json` 中索引并直链官方源：

- **Gate**（20 个）：使用 Gate CLI / MCP 官方生成器安装 — [Gate 专区](https://tradeskill.si/exchanges/gate.html) · [官方仓库](https://github.com/gate/gate-skills)
- **币安 Binance**（17 个）：从 binance/binance-skills-hub 安装 — [Binance 专区](https://tradeskill.si/exchanges/binance.html) · [官方仓库](https://github.com/binance/binance-skills-hub)
- **Bybit**（1 个）：从 bybit-exchange/trading-cli 安装 — [Bybit 专区](https://tradeskill.si/exchanges/bybit.html) · [官方仓库](https://github.com/bybit-exchange/skills)
- **Coinbase**（1 个）：coinbase/agents 总入口路由 — [Coinbase 专区](https://tradeskill.si/exchanges/coinbase.html) · [官方仓库](https://github.com/coinbase/agents)
- **BingX**（14 个）：从 BingX-API/api-ai-skills 安装 — [BingX 专区](https://tradeskill.si/exchanges/bingx.html) · [官方仓库](https://github.com/BingX-API/api-ai-skills)
- **BitMart**（3 个）：从 bitmartexchange/bitmart-skills 安装 — [BitMart 专区](https://tradeskill.si/exchanges/bitmart.html) · [官方仓库](https://github.com/bitmartexchange/bitmart-skills)

---

## 技术指南与平台对比

完整中文文档见 [tradeskill.si/guides.html](https://tradeskill.si/guides.html)：

- [OKX vs 币安 vs Gate AI 技能对比：CLI 架构、免密行情与返佣](https://tradeskill.si/guides/okx-vs-binance-vs-gate-ai-skills.html) — 对比 OKX（18 技能）、币安（21 技能）与 Gate（20 技能）的 CLI 运行时、分发方式、免密行情边界与 20% 官方手续费返佣。
- [Claude Code 加密货币交易教程：1 分钟安装交易所 Skill 并模拟试跑](https://tradeskill.si/guides/claude-code-crypto-trading-tutorial.html) — 手把手教你在 Claude Code 中通过一句提示词自动安装 ~/.claude/skills 加密货币交易技能，配置只读行情、模拟盘与安全防呆护栏。
- [Cursor / Codex / Windsurf 接入 AI 交易技能：多客户端目录与打包部署](https://tradeskill.si/guides/cursor-codex-windsurf-trading-skills.html) — 一次搞懂 Cursor (~/.cursor/skills)、Codex (~/.agents/skills)、Windsurf 与 OpenCode 的技能目录差异，如何批量组合打包并跨 IDE 同步。
- [免 API Key 加密货币 AI 行情与投研技能索引（7 家交易所）](https://tradeskill.si/guides/keyless-crypto-market-data-skills.html) — 整理 OKX、Kraken、HTX、MEXC、币安、Gate 与 BitMart 无需 API Key 即可运行的公开盘口、K 线、资金费率与风控审计技能。
- [AI 自动化交易手续费返佣与隔离账户规范（OKX / Gate / 币安 / Bitget）](https://tradeskill.si/guides/exchange-fee-rebates-for-ai-traders.html) — 对比 Gate 20%、OKX 20%、币安 20% 与 Bitget 15% 官方返佣渠道，测算自动化策略手续费回收空间与子账户隔离风控规范。
- [OKX 官方 Agent Skills 全套教程：Trade CLI 1.5.1 与 OnchainOS 实战](https://tradeskill.si/guides/okx-agent-trade-cli-tutorial.html) — 详解 @okx_ai/okx-trade-cli 与 onchainos CLI 安装配置、免密看盘、模拟盘下单、网格 Bot、以及官方 20% 返佣与原版切换方法。
- [币安 Binance 官方 21 个 AI 技能全解析：CEX 下单、P2P 与 Web3 代币审计](https://tradeskill.si/guides/binance-cex-web3-ai-skills-guide.html) — 全面拆解币安官方 Binance Skills Hub 共 21 个 CEX 与 Web3 技能：包含现货合约、C2C P2P、市场热点排行、聪明钱追踪与新币合约安全审计。
- [Gate vs Bitget AI 交易与 Bot 机器人指南：投研风控 vs UTA 统一账户](https://tradeskill.si/guides/gate-bitget-ai-trading-bots-guide.html) — 对比 Gate 官方 CEX/Bot/情报风控 20 技能矩阵与 Bitget UTA v3 (bgc CLI) + Bitget Wallet RWA 链上套件，附 Gate 20% 与 Bitget 15% 返佣配置说明。
- [Coinbase vs Kraken vs Bybit AI 技能对比：OAuth MCP、Rust 模拟盘与 V5 CLI](https://tradeskill.si/guides/coinbase-kraken-bybit-ai-agent-comparison.html) — 深入比较 Coinbase（CLI + 托管 OAuth MCP + x402）、Kraken（Rust 单二进制 + 内置免密 Paper 模拟盘 18 技能）与 Bybit V5 Trading Skill 适用场景。
- [链上 DEX AI 交易指南：Uniswap vs Jupiter vs OnchainOS 多链技能对比](https://tradeskill.si/guides/dex-ai-trading-uniswap-vs-jupiter.html) — 深度对比 Uniswap Labs（8 个 Swap/v4 LP/DCA/Hook 安全审计技能）、Jupiter（Solana Swap v2/Lend/Perps）与 OKX OnchainOS 链上技能使用边界与私钥安全。
- [OKX 7×24 AI 量化终端：AstraQuant v1.0.3 部署与 20% 返佣指南](https://tradeskill.si/guides/astraquant-247-okx-ai-trading-bot.html) — 结合 TradeSkill 与 AstraQuant v1.0.3 (okx.astraquant.top) 搭建自托管 OKX 永续终端：V3 多 Playbook、62 项风控与 20% 返佣。
- [Hyperliquid AI 交易 Agent 实战指南：API 钱包与跨所资金费率套利](https://tradeskill.si/guides/hyperliquid-ai-trading-agent-guide.html) — 详解如何为 Claude Code 与 Cursor 接入 Hyperliquid 8 个 MIT 技能：免密 L2 盘口与小时费率扫描、仅交易 API Wallet 安全隔离、TWAP 与跨所资金费率套利实战。
- [AstraQuant v1.0.3 控制面指南：V3 策略工作台、62 项风控与 AI 助手](https://tradeskill.si/guides/astraquant-v9-ai-assistant-and-control-plane-guide.html) — 详解 AstraQuant v1.0.3 策略工作台、62 项模拟盘/实盘共用风控、AI 助手结构化 Diff 审批、smart 智能委托与 TP1/TP2 分批止盈。
- [Gate 7×24 AI 量化终端：AstraQuant Gate 专版部署与 20% 返佣指南](https://tradeskill.si/guides/astraquant-247-gate-ai-trading-bot.html) — 结合 TradeSkill Gate 技能与 AstraQuant Gate 专版 (gate.astraquant.top) 搭建自托管 V4 永续终端，支持双钥接入、条件单止损与 20% 返佣。
- [Binance 7×24 AI 量化终端：AstraQuant 专版部署与 20% 返佣](https://tradeskill.si/guides/astraquant-247-binance-ai-trading-bot.html) — 结合 TradeSkill 币安技能与 AstraQuant Binance 专版 (bn.astraquant.top) 部署 USDⓈ-M 永续终端，含 Algo 止损、62 项风控与 20% 返佣。

---

## 合作交易所邀请渠道（可选）

以下为 [tradeskill.si/rebates.html](https://tradeskill.si/rebates.html) 收录的可选官方邀请入口，供按需开设独立限额子账户参考（已有账号可直接免费使用全部技能）：

| 交易所 | 邀请码 | 参考返佣（以交易所规则为准） | 官方注册入口 |
|---|---|---|---|
| **OKX** | `48039151` | **20%** | [官方海外链接](https://www.okx.com/join/48039151) · [官方备用链接](https://www.mitxcqvwnhj.com/join/48039151) |
| **Gate** | `MCHDBKYF` | **20%** | [官方海外链接](https://www.gate.com/share/MCHDBKYF) · [官方备用链接](https://www.gatewebsite.com/share/MCHDBKYF) |
| **Binance** | `1142479220` | **20%** | [官方海外链接](https://accounts.binance.com/register?ref=1142479220) · [官方备用链接](https://www.bsmkweb.net/register?ref=1142479220) |
| **Bitget** | `DY6CJDUY` | **15%** | [官方海外链接](https://www.bitget.com/referral/register?clacCode=DY6CJDUY&source=events&utmSource=PremierInviter) · [官方备用链接](https://www.bitget.ninja/zh-CN/referral/register?clacCode=DY6CJDUY&from=%2Fzh-CN%2Factivity%2Freferral-all-program&source=events&utmSource=PremierInviter) |

---

## 姊妹项目：AstraQuant v1.0.3（7×24 自托管量化终端）

如需 7×24 无人值守自托管执行节点与实时看板，可部署单所隔离的 **AstraQuant v1.0.3** 专版——内置 V3 多 Playbook 量化优先（Zero-Token Idle + AI 风险否决）、6 标签策略中心（回测工作台 + Deflated Sharpe / PBO + 影子沙箱）、62 项 Fail-Closed 物理风控与云端 OCO/Algo 止损：

| 专版 | 交易所 | 在线终端 | GitHub 仓库 | 部署文档 |
|---|---|---|---|---|
| **AstraQuant · OKX** | OKX V5 永续合约 | [okx.astraquant.top](https://okx.astraquant.top/) | [`0xethanq/astra-quant-agent`](https://github.com/0xethanq/astra-quant-agent) | [OKX v1.0.3 指南](https://tradeskill.si/guides/astraquant-v9-ai-assistant-and-control-plane-guide.html) |
| **AstraQuant · Gate** | Gate.io V4 USDT 永续 | [gate.astraquant.top](https://gate.astraquant.top/) | [`0xethanq/astra-quant-gate`](https://github.com/0xethanq/astra-quant-gate) | [Gate 专版指南](https://tradeskill.si/guides/astraquant-247-gate-ai-trading-bot.html) |
| **AstraQuant · Binance** | 币安 USDⓈ-M 永续 | [bn.astraquant.top](https://bn.astraquant.top/) | [`0xethanq/astra-quant-binance`](https://github.com/0xethanq/astra-quant-binance) | [Binance 专版指南](https://tradeskill.si/guides/astraquant-247-binance-ai-trading-bot.html) |

---

## 安全边界、归因披露与 CI 校验

1. **凭证仅留存本地**：TradeSkill 不托管也不经过任何交易所 API Key、Passphrase 或钱包私钥。
2. **只读与模拟盘优先**：优先使用免密行情技能（`hyperliquid-market-data`、`okx-cex-market`、`kraken-market-intel`、`htx-market-overview`）或模拟盘/Testnet 验证后再开启实盘。
3. **OKX AI Builder 归因透明披露**：仅 `skills/okx-cex-trade` 与 `skills/okx-cex-bot` 按 [OKX AI Builder 接入规范](https://www.okx.com/zh-hans/help/ai-builder-program-integration-guide) 保留 `--aiBuilderCode` 订单归因参数（[OKX 官方原仓](https://github.com/okx/agent-skills)）；其余 106 个直装技能保持上游 MIT / Apache-2.0 原样。
4. **自动 CI 校验**：[`.github/workflows/validate.yml`](.github/workflows/validate.yml) 在每次推送时校验全部 110 个技能的 Frontmatter、许可证、插件清单与离线自测。
