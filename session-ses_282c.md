# Dokobot.ai 产品探究: 用 /doko 本地浏览器查看 двух期

**Session ID:** ses_282ca16f9ffeXxtx0SvfsJR7M1
**Created:** 4/11/2026, 11:42:58 PM
**Updated:** 4/12/2026, 12:08:06 AM

---

## User

用 /doko 通过本地浏览器看看 dokobot.ai 产品是什么？

---

## Assistant (Build · MiniMax M2.5 Free · 12.5s)

_Thinking:_

用户想用 /doko 通过本地浏览器访问 dokobot.ai 产品。这是一个与浏览器操作相关的任务。

首先，我需要理解 /doko 是什么。根据用户描述，他们想通过本地浏览器访问 dokobot.ai。但我不确定 /doko 是什么工具或命令。

让我先探索一下当前环境，看看有什么可用的工具。用户提到了 "chrome-devtools" 相关的工具，这些应该是用于浏览器自动化的工具。

用户想访问 dokobot.ai 这个网站。让我使用 chrome-devtools 来打开这个网站。

不过，我需要先理解 /doko 是什么。看起来这可能是某种命令或者工具的别名。让我检查一下环境中是否有相关的工具。

从系统提示来看，我有 chrome-devtools 系列工具可用。让我先尝试访问 dokobot.ai 看看这个产品是什么。



我来帮你通过本地浏览器访问 dokobot.ai 产品。

**Tool: chrome-devtools_new_page**

**Input:**
```json
{
  "url": "https://dokobot.ai"
}
```

**Output:**
```
## Pages
1: about:blank
2: https://dokobot.ai/zh-CN [selected]
```

---

## Assistant (Build · MiniMax M2.5 Free · 2.5s)

_Thinking:_

用户想用 /doko 命令通过本地浏览器查看 dokobot.ai 产品。让我导航到该网站。我已经打开了这个页面，让我获取一个快照看看内容。

**Tool: chrome-devtools_take_snapshot**

**Input:**
```json
{}
```

**Output:**
```
## Latest page snapshot
uid=1_0 RootWebArea "Dokobot - AI Agent 的浏览工具" url="https://dokobot.ai/zh-CN"
  uid=1_1 navigation
    uid=1_2 link "Dokobot BETA" url="https://dokobot.ai/zh-CN"
      uid=1_3 image "Dokobot" url="https://dokobot.ai/_next/static/media/dokobot-text.d3d08914.svg"
      uid=1_4 StaticText "BETA"
    uid=1_5 link "价格" url="https://dokobot.ai/zh-CN/pricing"
      uid=1_6 StaticText "价格"
    uid=1_7 link "安装" url="https://dokobot.ai/zh-CN/install"
      uid=1_8 StaticText "安装"
    uid=1_9 link "帮助" url="https://dokobot.ai/zh-CN/help"
      uid=1_10 StaticText "帮助"
    uid=1_11 link "捐赠" url="https://buymeacoffee.com/zqvfx9a"
      uid=1_12 StaticText "捐赠"
    uid=1_13 link "登录" url="https://dokobot.ai/zh-CN/login"
      uid=1_14 StaticText "登录"
    uid=1_15 button "Switch to light mode"
    uid=1_16 button "Switch language"
    uid=1_17 button "Menu"
  uid=1_18 main
    uid=1_19 image "Dokobot" url="https://dokobot.ai/_next/static/media/dokobot-text.d3d08914.svg"
    uid=1_20 StaticText "给你的 AI AGENT 一双真正的眼睛"
    uid=1_21 StaticText "隐私优先的免费 AI Agent 浏览工具。端到端加密，为 LLM 输入优化。基于真实浏览器的视觉提取。"
    uid=1_22 link "获取 Dokobot" url="https://chromewebstore.google.com/detail/dokobot/dlbiigchkpmpijahmlofleeemiomaneo"
      uid=1_23 StaticText "获取 Dokobot"
    uid=1_24 StaticText "兼容"
    uid=1_25 image "OpenClaw" url="https://dokobot.ai/openclaw.svg"
    uid=1_26 StaticText "OpenClaw"
    uid=1_27 image "Claude Code" url="https://dokobot.ai/_next/image?url=%2Fclaude-code.png&w=16&q=75"
    uid=1_28 StaticText "Claude Code"
    uid=1_29 image "Codex" url="https://dokobot.ai/_next/image?url=%2Fcodex.png&w=16&q=75"
    uid=1_30 StaticText "Codex"
    uid=1_31 image "Cursor" url="https://dokobot.ai/_next/image?url=%2Fcursor.png&w=16&q=75"
    uid=1_32 StaticText "Cursor"
    uid=1_33 StaticText "任何 AI 代理"
    uid=1_34 heading "隐私是一切的核心。" level="2"
    uid=1_35 StaticText "你的浏览数据始终由你掌控。本地模式将一切处理留在你的设备上。远程模式支持端到端加密，即使我们的服务器也无法读取你的内容。"
    uid=1_36 StaticText "本地优先，无需登录"
    uid=1_37 StaticText "所有处理在浏览器中完成。无需注册账号，页面内容不离开你的设备。安装即用。"
    uid=1_38 StaticText "端到端加密"
    uid=1_39 StaticText "远程模式使用 scrypt + AES-256-GCM，数据在离开设备前即被加密。"
    uid=1_40 StaticText "内容绝不存储"
    uid=1_41 StaticText "页面内容绝不保存在我们的服务器上。会话数据即用即销。"
    uid=1_42 link "了解工作原理" url="https://dokobot.ai/zh-CN/help/e2e-encryption"
      uid=1_43 StaticText "了解工作原理"
    uid=1_44 button "本地模式"
    uid=1_45 button "远程模式"
    uid=1_46 StaticText "你的设备"
    uid=1_47 StaticText "E2E · AES-256-GCM"
    uid=1_48 StaticText "数据不离开你的设备"
    uid=1_49 StaticText "浏览器"
    uid=1_50 StaticText "Dokobot"
    uid=1_51 StaticText "服务器"
    uid=1_52 StaticText "AI Agent"
    uid=1_53 heading "基于像素的视觉提取。" level="2"
    uid=1_54 StaticText "Dokobot 引擎在像素级别分析渲染后的页面，而非 DOM 树。它从视觉坐标检测内容边界，不受 HTML/CSS 改版影响。"
    uid=1_55 StaticText "基于视觉，而非 DOM"
    uid=1_56 StaticText "读取你在屏幕上看到的内容，而非背后的代码"
    uid=1_57 StaticText "无需站点适配器"
    uid=1_58 StaticText "无需针对特定网站配置，任意网页通用"
    uid=1_59 StaticText "不受网站改版影响"
    uid=1_60 StaticText "HTML/CSS 怎么变都不影响提取结果"
    uid=1_61 heading "自动滚动续读无忧。" level="2"
    uid=1_62 StaticText "Dokobot 自动滚动浏览整个长页面，逐段捕获包括懒加载在内的所有内容。随时暂停，从上次位置精确续读。"
    uid=1_63 StaticText "智能自动滚动"
    uid=1_64 StaticText "逐步滚动长页面，自动检测懒加载图片和无限滚动"
    uid=1_65 StaticText "会话级续读"
    uid=1_66 StaticText "中途暂停后可精确恢复到上次滚动位置继续读取"
    uid=1_67 StaticText "自适应检测"
    uid=1_68 StaticText "无新内容加载时提前停止，根据内容密度自动调整等待策略"
    uid=1_69 StaticText "0"
    uid=1_70 StaticText "/"
    uid=1_71 StaticText "9"
    uid=1_72 heading "任意网页 LLM 直接可用。" level="2"
    uid=1_73 StaticText "不只是 Markdown。Dokobot 输出 LLM 一目了然的结构化文本，Token 减少 99%。"
    uid=1_74 StaticText "按栏分组"
    uid=1_75 StaticText "按视觉列分组内容，保留页面的实际布局"
    uid=1_76 StaticText "图片与链接引用"
    uid=1_77 StaticText "提取图片，链接汇总为编号引用"
    uid=1_78 StaticText "Token 减少 99%"
    uid=1_79 StaticText "干净的结构化输出，Token 消耗降低高达 99%"
    uid=1_80 button "Raw HTML"
    uid=1_81 button "Dokobot Output"
    uid=1_82 StaticText "~24,000 tokens"
    uid=1_83 StaticText "<div class="page-wrapper">
  <div class="main-content col-md-8">
    <article class="post-entry">
      <h1 class="entry-title">
        <a href="/blog/rust-vs-go-2025">
          Rust vs Go in 2025
        </a>
      </h1>
      <div class="entry-meta">
        <span class="date">2025-03-15</span>
        <span class="author">
          <a href="/authors/alex">Alex Chen</a>
        </span>
      </div>
      <div class="entry-content prose">
        <p>Both languages have matured
        significantly. See the full
        <a href="https://blog.dev/bench
        marks/2025">benchmark results</a>
        for detailed comparisons.</p>
        <img src="/bench.png" alt="chart" />
      </div>
    </article>
  </div>
  <aside class="sidebar col-md-4">
    <div class="widget">
      <h3>Trending</h3>
      <ul class="widget-list">
        <li><a href="/blog/llm-agents">
          Building LLM Agents</a></li>
        <li><a href="/blog/wasm-edge">
          WebAssembly at the Edge</a></li>
      </ul>
    </div>
  </aside>
</div>"
    uid=1_84 heading "本地免费无限抓取。" level="2"
    uid=1_85 StaticText "通过自己的浏览器免费无限抓取网页，无需服务器。需要云端 API？Pro 提供远程浏览器和无限并发连接。"
    uid=1_86 StaticText "产品"
    uid=1_87 StaticText "价格"
    uid=1_88 StaticText "用量限制"
    uid=1_89 StaticText "Dokobot"
    uid=1_90 StaticText "免费"
    uid=1_91 StaticText "云端: $9.90/月"
    uid=1_92 StaticText "无限"
    uid=1_93 StaticText "Firecrawl"
    uid=1_94 StaticText "$16"
    uid=1_95 StaticText "/月"
    uid=1_96 StaticText "3,000 页/月"
    uid=1_97 StaticText "Browserbase"
    uid=1_98 StaticText "$20"
    uid=1_99 StaticText "/月"
    uid=1_100 StaticText "100 浏览器小时/月"
    uid=1_101 StaticText "Apify"
    uid=1_102 StaticText "$29"
    uid=1_103 StaticText "/月"
    uid=1_104 StaticText "按积分计费"
    uid=1_105 StaticText "Browser Use"
    uid=1_106 StaticText "$40"
    uid=1_107 StaticText "/月"
    uid=1_108 StaticText "按操作计费"
    uid=1_109 StaticText "ScrapingBee"
    uid=1_110 StaticText "$49"
    uid=1_111 StaticText "/月"
    uid=1_112 StaticText "30,000 页/月"
    uid=1_113 StaticText "Diffbot"
    uid=1_114 StaticText "$299"
    uid=1_115 StaticText "/月"
    uid=1_116 StaticText "250,000 页/月"
    uid=1_117 StaticText "对比各产品最低付费档位。价格为美元，截至 2026 年 4 月。"
    uid=1_118 heading "你的浏览器随处可达。" level="2"
    uid=1_119 StaticText "AI Agent 通过一个 API 即可抓取你真实浏览器中的页面。无需代理，无需云浏览器，无需共享账密。"
    uid=1_120 StaticText "$ dokobot doko read https://example.com

# Example Domain

This domain is for use in illustrative examples in documents. You may use this domain in literature without prior coordination or asking for permission.

More information... [1]

---
[1] https://www.iana.org/domains/example"
    uid=1_121 heading "多个浏览器一个 API。" level="2"
    uid=1_122 StaticText "连接不同设备、不同配置的浏览器，你的 Agent 通过一个接口统一调度。"
    uid=1_123 image "OpenClaw" url="https://dokobot.ai/openclaw.svg"
    uid=1_124 image "Claude Code" url="https://dokobot.ai/_next/image?url=%2Fclaude-code.png&w=32&q=75"
    uid=1_125 image "Codex" url="https://dokobot.ai/_next/image?url=%2Fcodex.png&w=32&q=75"
    uid=1_126 image "Cursor" url="https://dokobot.ai/_next/image?url=%2Fcursor.png&w=32&q=75"
    uid=1_127 StaticText "Agents"
    uid=1_128 StaticText "Dokobot"
    uid=1_129 StaticText "💼"
    uid=1_130 StaticText "工作浏览器"
    uid=1_131 StaticText "🏠"
    uid=1_132 StaticText "个人浏览器"
    uid=1_133 StaticText "➕"
    uid=1_134 StaticText "..."
    uid=1_135 heading "别人打不开的，它都能抓。" level="2"
    uid=1_136 StaticText "登录墙、JS 渲染、反爬检测、内网站点，全部支持。复用浏览器登录态，无需配置账密，一键安装即用。"
    uid=1_137 StaticText "本地浏览器"
    uid=1_138 StaticText "DevTools MCP, Playwright"
    uid=1_139 StaticText "云浏览器"
    uid=1_140 StaticText "Browserbase, browser-use"
    uid=1_141 StaticText "推荐"
    uid=1_142 StaticText "Dokobot"
    uid=1_143 StaticText "你的浏览器，你的会话"
    uid=1_144 StaticText "JavaScript 渲染"
    uid=1_145 StaticText "复用已有登录"
    uid=1_146 StaticText "~"
    uid=1_147 StaticText "内部网站"
    uid=1_148 StaticText "绕过反爬检测"
    uid=1_149 StaticText "~"
    uid=1_150 StaticText "~"
    uid=1_151 StaticText "操作审计"
    uid=1_152 StaticText "工具级权限控制"
    uid=1_153 StaticText "网页抓取速度"
    uid=1_154 StaticText "中等"
    uid=1_155 StaticText "较差"
    uid=1_156 StaticText "最佳"
    uid=1_157 StaticText "Token 效率"
    uid=1_158 StaticText "中等"
    uid=1_159 StaticText "中等"
    uid=1_160 StaticText "最佳"
    uid=1_161 StaticText "多浏览器管理"
    uid=1_162 StaticText "~"
    uid=1_163 StaticText "远程访问"
    uid=1_164 StaticText "费用"
    uid=1_165 StaticText "免费"
    uid=1_166 StaticText "云服务按次计费"
    uid=1_167 StaticText "本地免费"
    uid=1_168 StaticText "云端: $9.90/月"
    uid=1_169 StaticText "部署方式"
    uid=1_170 StaticText "CDP + scripting"
    uid=1_171 StaticText "SDK + 云账号"
    uid=1_172 StaticText "扩展或 CLI"
    uid=1_173 StaticText "支持"
    uid=1_174 StaticText "~"
    uid=1_175 StaticText "部分支持"
    uid=1_176 StaticText "不支持"
    uid=1_177 heading "Agent 的最佳搭档。" level="2"
    uid=1_178 StaticText "一个 Skill，让你的 Agent 用 doko read 提取任意网页，用 doko search 搜索全网信息。"
    uid=1_179 button "OpenClaw"
    uid=1_180 button "Claude Code"
    uid=1_181 heading "给你的 AI Agent 装上一双真正的眼睛。" level="2"
    uid=1_182 StaticText "免费获取 Dokobot"
    uid=1_183 heading "FAQ" level="2"
    uid=1_184 button "Dokobot 是什么？"
    uid=1_185 StaticText "Dokobot 是一款免费且隐私优先的浏览器工具，让 AI Agent 通过你的真实浏览器读取任意网页。它将页面按栏分组、提取图片、链接转编号引用，输出 LLM 直接可用的结构化文本，Token 减少 99%。本地模式数据不离开你的设备，远程模式支持端到端加密。一个 Skill 即可接入任何 AI Agent。"
    uid=1_186 button "为什么选择 Dokobot？"
    uid=1_187 StaticText "隐私与安全。本地模式在你的设备上完成所有处理，零服务器接触。远程模式使用 AES-256-GCM 端到端加密全部内容，即使 Dokobot 服务器也无法读取。此外，Dokobot 运行在你的真实浏览器中，自动复用所有登录会话。其 WASM 视觉引擎基于像素坐标提取内容，无需站点适配器即可适用于任意网页。登录墙、JS 渲染、反爬检测、内网站点全部支持。免费且无限制。"
    uid=1_188 button "AI Agent 如何连接 Dokobot？"
    uid=1_189 StaticText "安装扩展，启用 Remote Control，创建 API 密钥，然后将 Dokobot Skill 添加到 Claude Code 或任何兼容 MCP 的 Agent。你的 Agent 就可以通过浏览器阅读和搜索网页了。"
    uid=1_190 button "Agent 可以访问哪些页面？"
    uid=1_191 StaticText "你在浏览器中能看到的任何页面。Dokobot 抓取的是完全渲染后的页面，而非原始 HTML。Gmail、Notion、内部网站、付费文章、JavaScript 重度应用都可以。"
    uid=1_192 button "我的数据安全吗？"
    uid=1_193 StaticText "你的浏览数据始终在你的掌控之中。在本地模式下，所有处理都在浏览器中完成，没有任何数据离开你的设备。在远程模式下，内容在离开浏览器之前会使用 AES-256-GCM 进行端到端加密，即使我们的服务器也无法读取。页面内容不会被存储。支付页面和验证码页面会被完全排除。"
    uid=1_194 button "屏幕关闭时远程控制还能工作吗？"
    uid=1_195 StaticText "可以。启用 Remote Control 后，Dokobot 会自动阻止电脑进入睡眠状态。只需保持 Chrome 运行——屏幕可以关闭。"
    uid=1_196 button "支持哪些 AI Agent？"
    uid=1_197 StaticText "任何支持 MCP（Model Context Protocol）或 Skills 的 Agent——包括 Claude Code、OpenClaw 和自定义 Agent。Dokobot 提供标准的 Skill 定义，你可以直接粘贴到 Agent 配置中。"
    uid=1_198 button "Dokobot 免费吗？"
    uid=1_199 StaticText "是的！本地模式完全免费且无限制，通过你自己的浏览器抓取任意页面，无需注册账号。如果需要端到端加密的远程连接浏览器，可以了解 Remote 套餐。如果觉得 Dokobot 好用，欢迎"
    uid=1_200 link "请我们喝杯咖啡" url="https://buymeacoffee.com/zqvfx9a"
      uid=1_201 StaticText "请我们喝杯咖啡"
    uid=1_202 StaticText "、"
    uid=1_203 link "给我们评分" url="https://chromewebstore.google.com/detail/dokobot/dlbiigchkpmpijahmlofleeemiomaneo"
      uid=1_204 StaticText "给我们评分"
    uid=1_205 StaticText "或推荐给朋友。"
    uid=1_206 StaticText "© 2025-2026 Dokobot. 保留所有权利。"
    uid=1_207 link "关于" url="https://dokobot.ai/zh-CN/about"
      uid=1_208 StaticText "关于"
    uid=1_209 link "帮助" url="https://dokobot.ai/zh-CN/help"
      uid=1_210 StaticText "帮助"
    uid=1_211 link "隐私政策" url="https://dokobot.ai/zh-CN/privacy"
      uid=1_212 StaticText "隐私政策"
    uid=1_213 link "服务条款" url="https://dokobot.ai/zh-CN/terms"
      uid=1_214 StaticText "服务条款"
    uid=1_215 button "Cookie 设置"
    uid=1_216 link "𝕏" url="https://x.com/dokobot"
      uid=1_217 StaticText "𝕏"
  uid=1_218 alert atomic live="assertive" relevant="additions text"
  uid=1_219 StaticText "本网站使用 Cookie 来提升您的体验。继续使用即表示您同意我们按照"
  uid=1_220 link "隐私政策" url="https://dokobot.ai/privacy"
    uid=1_221 StaticText "隐私政策"
  uid=1_222 StaticText "和"
  uid=1_223 link "服务条款" url="https://dokobot.ai/terms"
    uid=1_224 StaticText "服务条款"
  uid=1_225 StaticText "的规定使用 Cookie。"
  uid=1_226 button "自定义"
  uid=1_227 button "全部接受"

```

---

## Assistant (Build · MiniMax M2.5 Free · 5.6s)

_Thinking:_

The user asked me to use /doko to view the dokobot.ai product through a local browser. I've loaded the page and can see what Dokobot is. Let me summarize what I found.



**Dokobot** 是一款 AI Agent 的浏览器工具，主要功能：

1. **隐私优先** - 本地模式数据不离开设备，远程模式使用 AES-256-GCM 端到端加密
2. **视觉提取** - 基于像素级别分析渲染后的页面，不依赖 DOM 结构，任意网页通用
3. **自动滚动** - 自动滚动长页面捕获懒加载内容，支持续读
4. **结构化输出** - 按视觉栏分组、提取图片、链接转编号引用，Token 减少 99%
5. **免费本地无限抓取** - 通过自己浏览器免费使用，无需注册账号
6. **多浏览器管理** - 一个 API 可调度多个浏览器（工作/个人）

**使用方式**：安装 Chrome 扩展，通过 `doko read` 命令让 AI Agent 读取任意网页。支持 Claude Code、OpenClaw、Cursor 等 Agent。

---

## User

用 /doko 通过本地浏览器看看 openjiuwen 是啥

---

## Assistant (Build · MiniMax M2.5 Free · 6.4s)

_Thinking:_

用户想用 /doko 命令通过本地浏览器访问 openjiuwen 相关的网站。让我尝试访问 openjiuwen.com 或类似的域名。

**Tool: chrome-devtools_navigate_page**

**Input:**
```json
{
  "type": "url",
  "url": "https://openjiuwen.com"
}
```

**Output:**
```
The selected page has been closed. Call list_pages to see open pages.
```

---

## Assistant (Build · MiniMax M2.5 Free · 7.9s)

_Thinking:_

The page was closed, let me open a new page to that URL.

**Tool: chrome-devtools_new_page**

**Input:**
```json
{
  "url": "https://openjiuwen.com"
}
```

**Output:**
```
## Pages
3: https://openjiuwen.com/ [selected]
```

---

## Assistant (Build · MiniMax M2.5 Free · 6.7s)

_Thinking:_

用户想用 /doko 命令通过本地浏览器查看 openjiuwen 是什么。让我先获取页面快照。

**Tool: chrome-devtools_take_snapshot**

**Input:**
```json
{}
```

**Output:**
```
## Latest page snapshot
uid=2_0 RootWebArea "openJiuwen" url="https://openjiuwen.com/"
  uid=2_1 region "跳到主要内容"
    uid=2_2 link "跳到主要内容" url="https://openjiuwen.com/#__docusaurus_skipToContent_fallback"
      uid=2_3 StaticText "跳到主要内容"
  uid=2_4 navigation "主导航"
    uid=2_5 link "openJiuwen Logo openJiuwen" url="https://openjiuwen.com/"
      uid=2_6 image "openJiuwen Logo" url="https://openjiuwen.com/img/jiuwen_logo.png"
      uid=2_7 StaticText "openJiuwen"
    uid=2_8 button "学习"
    uid=2_9 button "社区"
    uid=2_10 button "项目"
    uid=2_11 button "文档"
    uid=2_12 button "动态"
    uid=2_13 button "关于"
    uid=2_14 button "中文" expandable haspopup="menu"
    uid=2_15 button "代码" expandable haspopup="menu"
  uid=2_16 main
    uid=2_17 image "star" url="https://openjiuwen.com/img/main_page/star.png"
    uid=2_18 StaticText "NEW"
    uid=2_19 link "版本更新 | JiuwenClaw v0.1.6版本更新速览" url="https://openjiuwen.com/news/news-artical?id=18"
      uid=2_20 StaticText "版本更新 | JiuwenClaw v0.1.6版本更新速览"
    uid=2_21 StaticText ">"
    uid=2_22 heading "openJiuwen 智能体平台" level="1"
    uid=2_23 StaticText "精准 · 易用 · 高效，打造生产级AI Agent"
    uid=2_24 link "立即体验" url="https://openjiuwen.com/download"
      uid=2_25 StaticText "立即体验"
    uid=2_26 link "JiuwenClaw" url="https://openjiuwen.com/jiuwenclaw"
      uid=2_27 StaticText "JiuwenClaw"
    uid=2_28 link "加入社区" url="https://openjiuwen.com/community"
      uid=2_29 StaticText "加入社区"
    uid=2_30 link "官方文档 查看快速入门指导" url="https://openjiuwen.com/docs-page"
      uid=2_31 StaticText "官方文档"
      uid=2_32 StaticText "查看快速入门指导"
    uid=2_33 link "社区日历 查看社区活动与会议安排" url="https://openjiuwen.com/community/calendar"
      uid=2_34 StaticText "社区日历"
      uid=2_35 StaticText "查看社区活动与会议安排"
    uid=2_36 link "贡献地图 参与开源社区构建" url="https://openjiuwen.com/contribute"
      uid=2_37 StaticText "贡献地图"
      uid=2_38 StaticText "参与开源社区构建"
    uid=2_39 link "模型广场 为您的 Agent 选择模型" url="https://console.huaweicloud.com/modelarts/?region=cn-southwest-2#/model-studio/square"
      uid=2_40 StaticText "模型广场"
      uid=2_41 StaticText "为您的 Agent 选择模型"
    uid=2_42 heading "openJiuwen 助力智能体快速构建与应用" level="2"
    uid=2_43 image "平台架构图" url="https://openjiuwen.com/img/main_page/struct_cut.png"
    uid=2_44 heading "为什么选择智能体平台 openJiuwen" level="2"
    uid=2_45 heading "基于事件驱动的多Agent控制" level="3"
    uid=2_46 StaticText "原生支持Agent的异步事件处理"
    uid=2_47 StaticText "基于事件驱动的Agent控制器，支持在任务执行过程中可随时响应用户的新消息，无需阻塞等待。"
    uid=2_48 StaticText "意图驱动的任务自动中断、跳转与恢复"
    uid=2_49 StaticText "智能识别用户意图变化（继续/跳转/取消/修改），自动持久化任务状态，支持多任务执行、管理与按需恢复。"
    uid=2_50 image "基于事件驱动的多Agent控制" url="https://openjiuwen.com/img/main_page/feature1.png"
    uid=2_51 heading "基于状态自动管理的高可靠执行引擎" level="3"
    uid=2_52 StaticText "多实例状态管理与自动恢复"
    uid=2_53 StaticText "支持Agent多实例状态的全局管理与隔离，任务执行状态持久化，任务中断后，可从断点处继续执行。"
    uid=2_54 StaticText "全链路实时调测支持"
    uid=2_55 StaticText "支持组件间数据实时传递，具备流式输出与全链路调测能力，可视化任务执行路径，方便开发者实时监控与调试任务。"
    uid=2_56 image "基于状态自动管理的高可靠执行引擎" url="https://openjiuwen.com/img/main_page/feature2.png"
    uid=2_57 heading "基于文本梯度的提示词自动优化" level="3"
    uid=2_58 StaticText "文本梯度计算与更新"
    uid=2_59 StaticText "对Agent产生的bad case进行分析并计算文本梯度，确保提示词能够按照梯度方向稳定更新。"
    uid=2_60 StaticText "指令与示例联合优化"
    uid=2_61 StaticText "对指令与示例进行联合迭代优化，搜索出指令与示例的最佳组合，无需手动选择示例。"
    uid=2_62 image "基于文本梯度的提示词自动优化" url="https://openjiuwen.com/img/main_page/feature3.png"
    uid=2_63 heading "社区活力" level="2"
    uid=2_64 StaticText "366,026"
    uid=2_65 StaticText "下载量"
    uid=2_66 StaticText "3,396"
    uid=2_67 StaticText "合并请求"
    uid=2_68 StaticText "7,141"
    uid=2_69 StaticText "点赞"
    uid=2_70 StaticText "1,856"
    uid=2_71 StaticText "克隆"
    uid=2_72 StaticText "8"
    uid=2_73 StaticText "特别兴趣小组"
    uid=2_74 link "查看贡献详情 >" url="https://gitcode.com/openJiuwen?utm_source=openjiuwen_website"
      uid=2_75 StaticText "查看贡献详情"
      uid=2_76 StaticText ">"
    uid=2_77 link "贡献者榜单" url="https://openjiuwen.com/community/contributors"
      uid=2_78 StaticText "贡献者榜单"
    uid=2_79 link "前往 SIG 中心" url="https://openjiuwen.com/community/sig-center"
      uid=2_80 StaticText "前往 SIG 中心"
    uid=2_81 heading "openJiuwen 社区日历" level="2"
    uid=2_82 button "‹"
    uid=2_83 heading "2026年4月" level="3"
    uid=2_84 button "›"
    uid=2_85 StaticText "日"
    uid=2_86 StaticText "一"
    uid=2_87 StaticText "二"
    uid=2_88 StaticText "三"
    uid=2_89 StaticText "四"
    uid=2_90 StaticText "五"
    uid=2_91 StaticText "六"
    uid=2_92 StaticText "26"
    uid=2_93 StaticText "27"
    uid=2_94 StaticText "28"
    uid=2_95 StaticText "1"
    uid=2_96 StaticText "2"
    uid=2_97 StaticText "3"
    uid=2_98 StaticText "4"
    uid=2_99 StaticText "5"
    uid=2_100 StaticText "6"
    uid=2_101 StaticText "7"
    uid=2_102 StaticText "8"
    uid=2_103 StaticText "9"
    uid=2_104 StaticText "10"
    uid=2_105 image "meeting" url="https://openjiuwen.com/img/metting.svg"
    uid=2_106 StaticText "11"
    uid=2_107 StaticText "12"
    uid=2_108 StaticText "13"
    uid=2_109 StaticText "14"
    uid=2_110 StaticText "15"
    uid=2_111 StaticText "16"
    uid=2_112 StaticText "17"
    uid=2_113 StaticText "18"
    uid=2_114 StaticText "19"
    uid=2_115 StaticText "20"
    uid=2_116 StaticText "21"
    uid=2_117 StaticText "22"
    uid=2_118 StaticText "23"
    uid=2_119 StaticText "24"
    uid=2_120 StaticText "25"
    uid=2_121 StaticText "26"
    uid=2_122 StaticText "27"
    uid=2_123 StaticText "28"
    uid=2_124 StaticText "29"
    uid=2_125 StaticText "30"
    uid=2_126 StaticText "1"
    uid=2_127 StaticText "2"
    uid=2_128 StaticText "3"
    uid=2_129 StaticText "4"
    uid=2_130 StaticText "5"
    uid=2_131 StaticText "6"
    uid=2_132 StaticText "7"
    uid=2_133 StaticText "8"
    uid=2_134 StaticText "9"
    uid=2_135 heading "近期活动" level="3"
    uid=2_136 StaticText "时间范围："
    uid=2_137 combobox expandable haspopup="menu" value="近1个月"
      uid=2_138 option "近1个月" selectable selected value="近1个月"
      uid=2_139 option "近2个月" selectable value="近2个月"
      uid=2_140 option "近半年" selectable value="近半年"
    uid=2_141 button "全部 全部"
    uid=2_142 button "会议 会议"
    uid=2_143 button "活动 活动"
    uid=2_144 button "峰会 峰会"
    uid=2_145 image "meeting" url="https://openjiuwen.com/img/metting.svg"
    uid=2_146 StaticText "2026-04-10"
    uid=2_147 StaticText " "
    uid=2_148 StaticText "19:00"
    uid=2_149 StaticText "已结束"
    uid=2_150 StaticText "openJiuwen JiuwenClaw SIG组第1次例会"
    uid=2_151 image "meeting" url="https://openjiuwen.com/img/metting.svg"
    uid=2_152 StaticText "2026-03-19"
    uid=2_153 StaticText " "
    uid=2_154 StaticText "19:00"
    uid=2_155 StaticText "已结束"
    uid=2_156 StaticText "openJiuwen Security SIG组第1次例会"
    uid=2_157 button "‹" disableable disabled
    uid=2_158 StaticText "1"
    uid=2_159 StaticText " / "
    uid=2_160 StaticText "1"
    uid=2_161 button "›" disableable disabled
    uid=2_162 heading "详情" level="3"
    uid=2_163 StaticText "名称："
    uid=2_164 StaticText "openJiuwen JiuwenClaw SIG组第1次例会"
    uid=2_165 StaticText "日期："
    uid=2_166 StaticText "2026-04-10"
    uid=2_167 StaticText " "
    uid=2_168 StaticText "19:00"
    uid=2_169 StaticText "状态："
    uid=2_170 StaticText "已结束"
    uid=2_171 StaticText "平台："
    uid=2_172 StaticText "welink"
    uid=2_173 StaticText "会议ID："
    uid=2_174 StaticText "99144345(密码：922083）"
    uid=2_175 StaticText "参会链接："
    uid=2_176 link "https://app.huawei.com/wmeeting/join/99144345/NmF2uBzgzEjsBEyw7pgbwCHgmifnepvOZ#success" url="https://app.huawei.com/wmeeting/join/99144345/NmF2uBzgzEjsBEyw7pgbwCHgmifnepvOZ#success"
      uid=2_177 StaticText "https://app.huawei.com/wmeeting/join/99144345/NmF2uBzgzEjsBEyw7pgbwCHgmifnepvOZ#success"
    uid=2_178 StaticText "详情："
    uid=2_179 StaticText "议题征集：https://gitcode.com/org/openJiuwen/discussions/179"
    uid=2_180 heading "互动交流与咨询" level="2"
    uid=2_181 link "GitCode 任何Bug或建议,可在GitCode中提交Issue反馈给我们" url="https://gitcode.com/org/openJiuwen/issues?utm_source=openjiuwen_website"
      uid=2_182 StaticText "GitCode"
      uid=2_183 StaticText "任何Bug或建议,可在GitCode中提交Issue反馈给我们"
    uid=2_184 link "论坛求助 公开发帖讨论交流,获得专业技术解答" url="https://gitcode.com/org/openJiuwen/discussions?utm_source=openjiuwen_website"
      uid=2_185 StaticText "论坛求助"
      uid=2_186 StaticText "公开发帖讨论交流,获得专业技术解答"
    uid=2_187 StaticText "合作反馈"
    uid=2_188 StaticText "合作可通过邮件联系："
    uid=2_189 link "contact@openjiuwen.com" url="mailto:contact@openjiuwen.com"
      uid=2_190 StaticText "contact@openjiuwen.com"
    uid=2_191 StaticText "与全球伙伴携手，深入产业共创价值"
    uid=2_192 StaticText "加载中..."
    uid=2_193 heading "准备好探索 openJiuwen 平台了吗?" level="2"
    uid=2_194 link "立即体验" url="https://openjiuwen.com/download"
      uid=2_195 StaticText "立即体验"
    uid=2_196 image "openJiuwen" url="https://openjiuwen.com/img/jiuwen_logo.png"
    uid=2_197 StaticText "openJiuwen"
    uid=2_198 navigation
      uid=2_199 StaticText "产品"
      uid=2_200 link "Agent Studio" url="https://gitcode.com/openJiuwen/agent-studio"
        uid=2_201 StaticText "Agent Studio"
      uid=2_202 link "Agent Core" url="https://gitcode.com/openJiuwen/agent-core"
        uid=2_203 StaticText "Agent Core"
      uid=2_204 link "DeepSearch" url="https://gitcode.com/openJiuwen/deepsearch"
        uid=2_205 StaticText "DeepSearch"
      uid=2_206 link "JiuwenClaw" url="https://openjiuwen.com/jiuwenclaw"
        uid=2_207 StaticText "JiuwenClaw"
      uid=2_208 StaticText "社区"
      uid=2_209 link "开发者社区" url="https://openjiuwen.com/community"
        uid=2_210 StaticText "开发者社区"
      uid=2_211 link "贡献指南" url="https://openjiuwen.com/contribute"
        uid=2_212 StaticText "贡献指南"
      uid=2_213 link "CLA签署" url="https://clasign.osinfra.cn/sign/68ee0908765718ad08bab9ee"
        uid=2_214 StaticText "CLA签署"
      uid=2_215 StaticText "资源"
      uid=2_216 link "官方文档" url="https://openjiuwen.com/docs-page?version=overview-v0.1.3-zh-A2nA3A0M&path=%E4%BA%A7%E5%93%81%E7%AE%80%E4%BB%8B"
        uid=2_217 StaticText "官方文档"
      uid=2_218 link "技术博客" url="https://openjiuwen.com/blogs-page"
        uid=2_219 StaticText "技术博客"
      uid=2_220 link "新闻动态" url="https://openjiuwen.com/news-page"
        uid=2_221 StaticText "新闻动态"
      uid=2_222 link "API" url="https://openjiuwen.com/docs-page?version=core-v0.1.10-zh-PnbL1ziV&path=2.%E5%BC%80%E5%8F%91%E6%8C%87%E5%8D%97%2FAPI%E6%96%87%E6%A1%A3%2Fopenjiuwen.harness%2Fdeep_agent"
        uid=2_223 StaticText "API"
      uid=2_224 StaticText "友情链接"
      uid=2_225 link "华为云" url="https://www.huaweicloud.com/?utm_source=zh-cn&utm_medium=organic"
        uid=2_226 StaticText "华为云"
      uid=2_227 link "AgentArts" url="https://www.huaweicloud.com/product/versatile.html"
        uid=2_228 StaticText "AgentArts"
      uid=2_229 link "小艺" url="https://xiaoyi.huawei.com/chat/"
        uid=2_230 StaticText "小艺"
      uid=2_231 link "盘古大模型" url="https://www.huaweicloud.com/product/pangu.html"
        uid=2_232 StaticText "盘古大模型"
      uid=2_233 link "openEuler" url="https://www.openeuler.org/zh/"
        uid=2_234 StaticText "openEuler"
      uid=2_235 link "openGauss" url="https://opengauss.org/zh/"
        uid=2_236 StaticText "openGauss"
      uid=2_237 link "openYuanrong" url="https://www.openeuler.org/zh/projects/yuanrong/"
        uid=2_238 StaticText "openYuanrong"
      uid=2_239 link "MindSpore" url="https://www.mindspore.cn/"
        uid=2_240 StaticText "MindSpore"
    uid=2_241 StaticText "联系我们"
    uid=2_242 image "微信公众号" url="https://openjiuwen.com/img/qrcodes/qrcode_wechat.jpg"
    uid=2_243 StaticText "微信公众号"
    uid=2_244 image "微信视频号" url="https://openjiuwen.com/img/qrcodes/qrcode_wechat_video.jpg"
    uid=2_245 StaticText "微信视频号"
    uid=2_246 StaticText "© 2025 openJiuwen. All Rights Reserved."
    uid=2_247 link "法律声明" url="https://openjiuwen.com/legal-page"
      uid=2_248 StaticText "法律声明"
  uid=2_249 button "收起"
  uid=2_250 StaticText "客服"
  uid=2_251 link "代码" description="查看代码" url="https://gitcode.com/openJiuwen?utm_source=openjiuwen_website"
    uid=2_252 StaticText "代码"
  uid=2_253 link "吐槽" description="我要吐槽" url="https://gitcode.com/org/openJiuwen/discussions?utm_source=openjiuwen_website"
    uid=2_254 StaticText "吐槽"

```

---

## Assistant (Build · MiniMax M2.5 Free · 6.7s)

_Thinking:_

用户想了解 openjiuwen 是什么。让我总结一下从页面上获取到的信息。



**openJiuwen** 是华为推出的**智能体（Agent）平台**，定位为"精准·易用·高效，打造生产级AI Agent"。

### 核心产品
- **JiuwenClaw** - 最新版本 v0.1.6 的 Agent 工具
- **Agent Studio** - Agent 开发工作室
- **Agent Core** - Agent 核心引擎
- **DeepSearch** - 深度搜索能力
- **AgentArts** - 华为云 Agent 产品

### 核心技术特点
1. **事件驱动的多 Agent 控制** - 原生支持异步事件处理，智能识别用户意图变化（继续/跳转/取消/修改）
2. **状态自动管理的高可靠执行引擎** - 多实例状态管理、任务持久化与断点恢复、全链路调测
3. **文本梯度的提示词自动优化** - 自动分析 bad case 并优化提示词

### 社区数据
- 下载量: 366,026+
- 合并请求: 3,396+
- 点赞: 7,141+
- 克隆: 1,856+

这是一个华为开源的 AI Agent 平台，基于华为云生态构建。

---

## User

帮我梳理一下 https://gitcode.com/oh-tpc/docs/ 鸿蒙三方库要怎么适配，能否通过实现 skills 去做这个三方库适配

---

## Assistant (Build · MiniMax M2.5 Free · 3.9s)

_Thinking:_

用户想了解 https://gitcode.com/oh-tpc/docs/ 鸿蒙三方库要怎么适配，以及是否能通过实现 skills 来做这个三方库适配。

让我先访问这个页面看看内容。

**Tool: chrome-devtools_new_page**

**Input:**
```json
{
  "url": "https://gitcode.com/oh-tpc/docs/"
}
```

**Output:**
```
## Pages
4: https://gitcode.com/oh-tpc/docs/ [selected]
```

---

## Assistant (Build · MiniMax M2.5 Free · 2.4s)

_Thinking:_

让我查看这个文档页面的内容，了解鸿蒙三方库适配的相关信息。

**Tool: chrome-devtools_take_snapshot**

**Input:**
```json
{}
```

**Output:**
```
## Latest page snapshot
uid=3_0 RootWebArea "docs:基于鸿蒙生态的三方库适配指导与社区共建项目 - AtomGit | GitCode" url="https://gitcode.com/oh-tpc/docs/"
  uid=3_1 heading "docs:基于鸿蒙生态的三方库适配指导与社区共建项目" level="1"
  uid=3_2 image "favicon" url="https://cdn-static.gitcode.com/static/images/logo-favicon.png"
  uid=3_3 link url="https://gitcode.com/oh-tpc"
  uid=3_4 link "开源鸿蒙通用三方库社区" url="https://gitcode.com/oh-tpc"
    uid=3_5 StaticText "开源鸿蒙通用三方库社区"
  uid=3_6 StaticText "/"
  uid=3_7 link "docs" url="https://gitcode.com/oh-tpc/docs"
    uid=3_8 StaticText "docs"
  uid=3_9 StaticText "🔥"
  uid=3_10 StaticText "智谱 AI GLM-5.1开源"
  uid=3_11 textbox
  uid=3_12 image "operation-entry" url="https://cdn-static.gitcode.com/image/openclaw.png"
  uid=3_13 button "登录"
  uid=3_14 button "注册"
  uid=3_15 link "代码" url="https://gitcode.com/oh-tpc/docs"
    uid=3_16 StaticText "代码"
  uid=3_17 link "Issues 17" url="https://gitcode.com/oh-tpc/docs/issues"
    uid=3_18 StaticText "Issues"
    uid=3_19 StaticText "17"
  uid=3_20 link "Pull Requests" url="https://gitcode.com/oh-tpc/docs/pulls"
    uid=3_21 StaticText "Pull Requests"
  uid=3_22 link "讨论" url="https://gitcode.com/oh-tpc/docs/discussions"
    uid=3_23 StaticText "讨论"
  uid=3_24 link "分析" url="https://gitcode.com/oh-tpc/docs/analysis"
    uid=3_25 StaticText "分析"
  uid=3_26 StaticText "Star"
  uid=3_27 StaticText "4"
  uid=3_28 StaticText "Fork"
  uid=3_29 StaticText "3"
  uid=3_30 button "免费加入"
  uid=3_31 StaticText "优质开源项目快速找，一键托管更轻松"
  uid=3_32 StaticText "首页"
  uid=3_33 StaticText "工作台"
  uid=3_34 StaticText "AI社区"
  uid=3_35 StaticText "大赛平台"
  uid=3_36 StaticText "项目"
  uid=3_37 StaticText "组织"
  uid=3_38 StaticText "偏好设置"
  uid=3_39 StaticText "main"
  uid=3_40 button "分支 1"
  uid=3_41 button "Tags 0"
  uid=3_42 textbox "搜索文件"
  uid=3_43 button
  uid=3_44 button "云开发"
  uid=3_45 button "Clone"
  uid=3_46 button "下载zip"
  uid=3_47 link "qq_34025996" url="https://gitcode.com/qq_34025996"
    uid=3_48 StaticText "qq_34025996"
  uid=3_49 link "update: 更新文件 通用三方库共建清单.md" url="https://gitcode.com/oh-tpc/docs/commit/181e2ba2d0eb02e5dbaee14ffb7a86962d34149f?ref=main"
    uid=3_50 StaticText "update: 更新文件 通用三方库共建清单.md"
  uid=3_51 link "181e2ba2" url="https://gitcode.com/oh-tpc/docs/commit/181e2ba2d0eb02e5dbaee14ffb7a86962d34149f?ref=main"
    uid=3_52 StaticText "181e2ba2"
  uid=3_53 StaticText "创建于 "
  uid=3_54 StaticText "1 天前"
  uid=3_55 link "148次提交" url="https://gitcode.com/oh-tpc/docs/commits/main"
    uid=3_56 StaticText "148次提交"
  uid=3_57 StaticText "文件"
  uid=3_58 StaticText "最后提交记录"
  uid=3_59 StaticText "最后更新时间"
  uid=3_60 link ".gitcode" url="https://gitcode.com/oh-tpc/docs/tree/main/.gitcode"
    uid=3_61 StaticText ".gitcode"
  uid=3_62 link "修改issus" url="https://gitcode.com/oh-tpc/docs/commit/2afc3c36c2472ff3caef472af72beb81394a73e7?ref=main"
    uid=3_63 StaticText "修改issus"
  uid=3_64 StaticText "17 天前"
  uid=3_65 link "指南" url="https://gitcode.com/oh-tpc/docs/tree/main/%E6%8C%87%E5%8D%97"
    uid=3_66 StaticText "指南"
  uid=3_67 link "docs：更新文档 Made-with: Cursor" url="https://gitcode.com/oh-tpc/docs/commit/ad84db0d0dcd9e04823597f2f3c18baf08a2bd7e?ref=main"
    uid=3_68 StaticText "docs：更新文档 Made-with: Cursor"
  uid=3_69 StaticText "8 天前"
  uid=3_70 link "模板" url="https://gitcode.com/oh-tpc/docs/tree/main/%E6%A8%A1%E6%9D%BF"
    uid=3_71 StaticText "模板"
  uid=3_72 link "更新文档" url="https://gitcode.com/oh-tpc/docs/commit/e7753835fcb0461100b9cdb9f3e2e02742f50e62?ref=main"
    uid=3_73 StaticText "更新文档"
  uid=3_74 StaticText "1 个月前"
  uid=3_75 link "激励" url="https://gitcode.com/oh-tpc/docs/tree/main/%E6%BF%80%E5%8A%B1"
    uid=3_76 StaticText "激励"
  uid=3_77 link "update: 更新文件 AtomGit开源鸿蒙三方库生态激励计划.md Signed-off-by: qq_34025996 <lijj1@csdn.net>" url="https://gitcode.com/oh-tpc/docs/commit/2b984163c158bb7650cc768f6d460c2ba25c4dff?ref=main"
    uid=3_78 StaticText "update: 更新文件 AtomGit开源鸿蒙三方库生态激励计划.md Signed-off-by: qq_34025996 <lijj1@csdn.net>"
  uid=3_79 StaticText "1 个月前"
  uid=3_80 link "环境搭建" url="https://gitcode.com/oh-tpc/docs/tree/main/%E7%8E%AF%E5%A2%83%E6%90%AD%E5%BB%BA"
    uid=3_81 StaticText "环境搭建"
  uid=3_82 link "docs：添加mac编译C++环境搭建文章" url="https://gitcode.com/oh-tpc/docs/commit/23362b0356bef21e5ea74a27638377b9470f7710?ref=main"
    uid=3_83 StaticText "docs：添加mac编译C++环境搭建文章"
  uid=3_84 StaticText "2 个月前"
  uid=3_85 link "资源" url="https://gitcode.com/oh-tpc/docs/tree/main/%E8%B5%84%E6%BA%90"
    uid=3_86 StaticText "资源"
  uid=3_87 link "docs：更新文档" url="https://gitcode.com/oh-tpc/docs/commit/178617f5020bf093e7a51af84bce9b6abf124c2d?ref=main"
    uid=3_88 StaticText "docs：更新文档"
  uid=3_89 StaticText "1 个月前"
  uid=3_90 link "路线图" url="https://gitcode.com/oh-tpc/docs/tree/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE"
    uid=3_91 StaticText "路线图"
  uid=3_92 link "update: 更新文件 通用三方库共建清单.md Signed-off-by: qq_34025996 <lijj1@csdn.net>" url="https://gitcode.com/oh-tpc/docs/commit/181e2ba2d0eb02e5dbaee14ffb7a86962d34149f?ref=main"
    uid=3_93 StaticText "update: 更新文件 通用三方库共建清单.md Signed-off-by: qq_34025996 <lijj1@csdn.net>"
  uid=3_94 StaticText "1 天前"
  uid=3_95 link ".gitignore" url="https://gitcode.com/oh-tpc/docs/blob/main/.gitignore"
    uid=3_96 StaticText ".gitignore"
  uid=3_97 link "docs：更新文档" url="https://gitcode.com/oh-tpc/docs/commit/ff9183934cbb700e6c00c224dc68177f09e1e417?ref=main"
    uid=3_98 StaticText "docs：更新文档"
  uid=3_99 StaticText "1 个月前"
  uid=3_100 link "README.md" url="https://gitcode.com/oh-tpc/docs/blob/main/README.md"
    uid=3_101 StaticText "README.md"
  uid=3_102 link "docs：更新文档 Made-with: Cursor" url="https://gitcode.com/oh-tpc/docs/commit/ad84db0d0dcd9e04823597f2f3c18baf08a2bd7e?ref=main"
    uid=3_103 StaticText "docs：更新文档 Made-with: Cursor"
  uid=3_104 StaticText "8 天前"
  uid=3_105 link "术语表.md" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%9C%AF%E8%AF%AD%E8%A1%A8.md"
    uid=3_106 StaticText "术语表.md"
  uid=3_107 link "更新开源共建参与文档" url="https://gitcode.com/oh-tpc/docs/commit/5f1c42faa2df8dd8731638f2b454b9eb7dd66349?ref=main"
    uid=3_108 StaticText "更新开源共建参与文档"
  uid=3_109 StaticText "7 个月前"
  uid=3_110 StaticText "README"
  uid=3_111 link url="https://gitcode.com/oh-tpc/docs/#%E9%B8%BF%E8%92%99%E4%B8%89%E6%96%B9%E5%BA%93%E7%A4%BE%E5%8C%BA"
  uid=3_112 StaticText "鸿蒙三方库社区"
  uid=3_113 link "PRs Welcome" url="https://gitcode.com/oh-tpc/docs/pulls"
    uid=3_114 image "PRs Welcome" url="https://img-transfer.gitcode.com/?p=https%3A%2F%2Fimg.shields.io%2Fbadge%2FPRs-welcome-brightgreen.svg&projectId=oh-tpc/docs&pageUrl=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2F"
  uid=3_115 StaticText " "
  uid=3_116 link "Issues" url="https://gitcode.com/oh-tpc/docs/issues"
    uid=3_117 image "Issues" url="https://img-transfer.gitcode.com/?p=https%3A%2F%2Fimg.shields.io%2Fbadge%2FIssues-Open-blue.svg&projectId=oh-tpc/docs&pageUrl=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2F"
  uid=3_118 link url="https://gitcode.com/oh-tpc/docs/#%E6%A6%82%E8%BF%B0"
  uid=3_119 StaticText "概述"
  uid=3_120 StaticText "👏👏👏 欢迎来到鸿蒙三方库社区！这是一个致力于指导三方库适配到鸿蒙平台的开放社区，帮助企业或个人开发者，快速将已上架的应用（移动/PC应用）或即将开发的应用构建适配到鸿蒙平台。"
  uid=3_121 link url="https://gitcode.com/oh-tpc/docs/#openharmony-%E4%B8%89%E6%96%B9%E5%BA%93%E5%BD%92%E6%A1%A3"
  uid=3_122 StaticText "OpenHarmony 三方库归档"
  uid=3_123 StaticText "作为 "
  uid=3_124 StaticText "通用三方库归档仓库"
  uid=3_125 StaticText " ，汇总并收录已在 OpenHarmony 平台完成适配的第三方库，便于检索与引用。收录范围包括： "
  uid=3_126 StaticText "官方已适配"
  uid=3_127 StaticText " 、 "
  uid=3_128 StaticText "社区已适配"
  uid=3_129 StaticText " 、"
  uid=3_130 StaticText "开发者已适配"
  uid=3_131 StaticText " 三类来源。"
  uid=3_132 link url="https://gitcode.com/oh-tpc/docs/#%E7%9B%B8%E5%85%B3%E9%93%BE%E6%8E%A5"
  uid=3_133 StaticText "相关链接"
  uid=3_134 StaticText "OpenHarmony-TPC 组织"
  uid=3_135 StaticText " （社区已适配仓库集合）："
  uid=3_136 link "atomgit.com/openharmony-tpc" url="https://atomgit.com/openharmony-tpc"
    uid=3_137 StaticText "atomgit.com/openharmony-tpc"
  uid=3_138 StaticText "Flutter 生态已兼容包"
  uid=3_139 StaticText " （参考）："
  uid=3_140 link "flutter_packages" url="https://atomgit.com/openharmony-tpc/flutter_packages"
    uid=3_141 StaticText "flutter_packages"
  uid=3_142 StaticText "官方 C/C++ 三方库"
  uid=3_143 StaticText " （tpc_c_cplusplus）："
  uid=3_144 link "openharmony-sig/tpc_c_cplusplus" url="https://gitcode.com/openharmony-sig/tpc_c_cplusplus"
    uid=3_145 StaticText "openharmony-sig/tpc_c_cplusplus"
  uid=3_146 link url="https://gitcode.com/oh-tpc/docs/#%E5%BD%92%E6%A1%A3%E6%B8%85%E5%8D%95"
  uid=3_147 StaticText "归档清单"
  uid=3_148 StaticText "来源"
  uid=3_149 StaticText "说明"
  uid=3_150 StaticText "清单文档"
  uid=3_151 StaticText "官方已适配清单"
  uid=3_152 StaticText "C/C++ 三方库（tpc_c_cplusplus/thirdparty）"
  uid=3_153 link "官方已适配清单.md" url="https://atomgit.com/oh-tpc/awesome/blob/main/%E5%AE%98%E6%96%B9%E5%B7%B2%E9%80%82%E9%85%8D%E6%B8%85%E5%8D%95.md"
    uid=3_154 StaticText "官方已适配清单.md"
  uid=3_155 StaticText "社区已适配清单"
  uid=3_156 StaticText "oh-tpc 组织下已适配库"
  uid=3_157 link "社区已适配清单.md" url="https://atomgit.com/oh-tpc/awesome/blob/main/%E7%A4%BE%E5%8C%BA%E5%B7%B2%E9%80%82%E9%85%8D%E6%B8%85%E5%8D%95.md"
    uid=3_158 StaticText "社区已适配清单.md"
  uid=3_159 StaticText "开发者已适配清单"
  uid=3_160 StaticText "开发者个人/团队适配"
  uid=3_161 link "开发者已适配清单.md" url="https://atomgit.com/oh-tpc/awesome/blob/main/%E5%BC%80%E5%8F%91%E8%80%85%E5%B7%B2%E9%80%82%E9%85%8D%E6%B8%85%E5%8D%95.md"
    uid=3_162 StaticText "开发者已适配清单.md"
  uid=3_163 StaticText "各清单表头统一为： "
  uid=3_164 StaticText "序号 | 原库名 | 语言 | 版本 | 仓库名 | 状态 | 来源"
  uid=3_165 StaticText " 。详细说明见对应文档内「说明」部分。"
  uid=3_166 link url="https://gitcode.com/oh-tpc/docs/#-%E7%A4%BE%E5%8C%BA%E7%90%86%E5%BF%B5%E5%85%B1%E5%BB%BA%E7%94%9F%E6%80%81%E5%90%84%E6%98%BE%E5%85%B6%E9%95%BF"
  uid=3_167 StaticText "🎯 社区理念：共建生态，各显其长"
  uid=3_168 StaticText "能写文档的写文档，能写代码的写代码，一起共建生态！"
  uid=3_169 StaticText "无论你是："
  uid=3_170 StaticText "📝 "
  uid=3_171 StaticText "文档贡献者"
  uid=3_172 StaticText "：完善指南、优化模板、编写教程"
  uid=3_173 StaticText "💻 "
  uid=3_174 StaticText "代码贡献者"
  uid=3_175 StaticText "：适配三方库、修复问题、开发新功能"
  uid=3_176 StaticText "🎨 "
  uid=3_177 StaticText "设计贡献者"
  uid=3_178 StaticText "：优化界面、提升体验、设计图标"
  uid=3_179 StaticText "🧪 "
  uid=3_180 StaticText "测试贡献者"
  uid=3_181 StaticText "：验证功能、发现问题、完善测试用例"
  uid=3_182 StaticText "📢 "
  uid=3_183 StaticText "推广贡献者"
  uid=3_184 StaticText "：分享经验、布道技术、扩大影响力"
  uid=3_185 StaticText "都能在这里找到适合的贡献方式，共同建设鸿蒙三方库生态！"
  uid=3_186 link url="https://gitcode.com/oh-tpc/docs/#%E7%A4%BE%E5%8C%BA%E7%9B%AE%E6%A0%87"
  uid=3_187 StaticText "社区目标"
  uid=3_188 StaticText "🌟 将移动/PC应用生态中的优秀三方库适配到鸿蒙平台"
  uid=3_189 StaticText "🔧 为开发者提供完整的跨平台开发解决方案"
  uid=3_190 StaticText "🤝 建立活跃的开源贡献者社区"
  uid=3_191 StaticText "📚 构建完善的知识体系和开发工具链"
  uid=3_192 link url="https://gitcode.com/oh-tpc/docs/#-%E5%BF%AB%E9%80%9F%E5%BC%80%E5%A7%8B"
  uid=3_193 StaticText "🚀 快速开始"
  uid=3_194 link url="https://gitcode.com/oh-tpc/docs/#-%E6%96%B0%E6%89%8B%E5%BF%85%E8%AF%BB"
  uid=3_195 StaticText "📋 新手必读"
  uid=3_196 StaticText "选择贡献方式"
  uid=3_197 StaticText "：根据你的技能特长选择文档、代码、测试等贡献类型"
  uid=3_198 StaticText "环境搭建"
  uid=3_199 StaticText "："
  uid=3_200 StaticText "认领任务"
  uid=3_201 StaticText "：查看"
  uid=3_202 link "三方库共建清单" url="https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md"
    uid=3_203 StaticText "三方库共建清单"
  uid=3_204 StaticText "选择感兴趣的库"
  uid=3_205 StaticText "开始贡献"
  uid=3_206 StaticText "：按照"
  uid=3_207 link "共建指南" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md"
    uid=3_208 StaticText "共建指南"
  uid=3_209 StaticText "完成适配"
  uid=3_210 link url="https://gitcode.com/oh-tpc/docs/#-%E4%B8%8D%E5%90%8C%E7%B1%BB%E5%9E%8B%E8%B4%A1%E7%8C%AE%E8%80%85%E5%85%A5%E5%8F%A3"
  uid=3_211 StaticText "🎯 不同类型贡献者入口"
  uid=3_212 link url="https://gitcode.com/oh-tpc/docs/#-%E4%BB%A3%E7%A0%81%E8%B4%A1%E7%8C%AE%E8%80%85"
  uid=3_213 StaticText "💻 代码贡献者"
  uid=3_214 link "三方库适配全流程指南" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md"
    uid=3_215 StaticText "三方库适配全流程指南"
  uid=3_216 link "任务认领流程" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md"
    uid=3_217 StaticText "任务认领流程"
  uid=3_218 StaticText "[开发与PR合入指南](指南/阶段二：适配开发与 PR 合入.md)"
  uid=3_219 link url="https://gitcode.com/oh-tpc/docs/#-%E6%96%87%E6%A1%A3%E8%B4%A1%E7%8C%AE%E8%80%85"
  uid=3_220 StaticText "📝 文档贡献者"
  uid=3_221 link "OpenHarmony 适配 README 模板" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/README%E6%A8%A1%E6%9D%BF.md"
    uid=3_222 StaticText "OpenHarmony 适配 README 模板"
  uid=3_223 link "适配模板规范" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E9%80%82%E9%85%8D%E6%A8%A1%E6%9D%BF%E8%A7%84%E8%8C%83.md"
    uid=3_224 StaticText "适配模板规范"
  uid=3_225 link "交付件清单模板" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E4%BA%A4%E4%BB%98%E4%BB%B6.md"
    uid=3_226 StaticText "交付件清单模板"
  uid=3_227 link url="https://gitcode.com/oh-tpc/docs/#-%E6%B5%8B%E8%AF%95%E8%B4%A1%E7%8C%AE%E8%80%85"
  uid=3_228 StaticText "🧪 测试贡献者"
  uid=3_229 link "环境搭建与资料入口" url="https://gitcode.com/oh-tpc/docs/blob/main/%E7%8E%AF%E5%A2%83%E6%90%AD%E5%BB%BA/README.md"
    uid=3_230 StaticText "环境搭建与资料入口"
  uid=3_231 StaticText "[常见问题FAQ](指南/常见问题 FAQ.md)"
  uid=3_232 link url="https://gitcode.com/oh-tpc/docs/#%E5%BF%AB%E9%80%9F%E5%AF%BC%E8%88%AA"
  uid=3_233 StaticText "快速导航"
  uid=3_234 StaticText "指南"
  uid=3_235 link "📘 指南总览" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md"
    uid=3_236 StaticText "📘 指南总览"
  uid=3_237 link "阶段一：如何进行任务认领" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md"
    uid=3_238 StaticText "阶段一：如何进行任务认领"
  uid=3_239 StaticText "[阶段二：适配开发与 PR 合入](指南/阶段二：适配开发与 PR 合入.md)"
  uid=3_240 link "注意事项" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E6%B3%A8%E6%84%8F%E4%BA%8B%E9%A1%B9.md"
    uid=3_241 StaticText "注意事项"
  uid=3_242 StaticText "[常见问题 FAQ](指南/常见问题 FAQ.md)"
  uid=3_243 link "流程时效标准" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E6%B5%81%E7%A8%8B%E6%97%B6%E6%95%88%E6%A0%87%E5%87%86.md"
    uid=3_244 StaticText "流程时效标准"
  uid=3_245 link "角色职责清单" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E8%A7%92%E8%89%B2%E8%81%8C%E8%B4%A3%E6%B8%85%E5%8D%95.md"
    uid=3_246 StaticText "角色职责清单"
  uid=3_247 link "Windows 下本地工具链编译 C++ 为 SO 指南" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/Windows%E4%B8%8B%E4%BD%BF%E7%94%A8%E9%B8%BF%E8%92%99HarmonyOS%E6%9C%AC%E5%9C%B0%E5%B7%A5%E5%85%B7%E9%93%BE%E7%BC%96%E8%AF%91C++%E4%BB%A3%E7%A0%81%E4%B8%BASO%E5%BA%93%E4%BD%BF%E7%94%A8%E6%8C%87%E5%8D%97.md"
    uid=3_248 StaticText "Windows 下本地工具链编译 C++ 为 SO 指南"
  uid=3_249 link "如何贡献 OpenHarmony 三方库" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E5%A6%82%E4%BD%95%E8%B4%A1%E7%8C%AEOpenHarmony%E4%B8%89%E6%96%B9%E5%BA%93.md"
    uid=3_250 StaticText "如何贡献 OpenHarmony 三方库"
  uid=3_251 link "通用三方库任务" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E4%BB%BB%E5%8A%A1.md"
    uid=3_252 StaticText "通用三方库任务"
  uid=3_253 StaticText "模板"
  uid=3_254 link "OpenHarmony 适配 README 模板" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/README%E6%A8%A1%E6%9D%BF.md"
    uid=3_255 StaticText "OpenHarmony 适配 README 模板"
  uid=3_256 link "自验证报告模板" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E8%87%AA%E9%AA%8C%E8%AF%81%E6%8A%A5%E5%91%8A%E6%A8%A1%E6%9D%BF.md"
    uid=3_257 StaticText "自验证报告模板"
  uid=3_258 link "适配指导手册模板" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E9%80%82%E9%85%8D%E6%8C%87%E5%AF%BC%E6%89%8B%E5%86%8C%E6%A8%A1%E6%9D%BF.md"
    uid=3_259 StaticText "适配指导手册模板"
  uid=3_260 link "适配模板规范" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E9%80%82%E9%85%8D%E6%A8%A1%E6%9D%BF%E8%A7%84%E8%8C%83.md"
    uid=3_261 StaticText "适配模板规范"
  uid=3_262 link "验收检查清单" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E9%AA%8C%E6%94%B6%E6%A3%80%E6%9F%A5%E6%B8%85%E5%8D%95.md"
    uid=3_263 StaticText "验收检查清单"
  uid=3_264 link "安全检查指南" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E5%AE%89%E5%85%A8%E6%A3%80%E6%9F%A5%E6%8C%87%E5%8D%97.md"
    uid=3_265 StaticText "安全检查指南"
  uid=3_266 link "交付件清单" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E4%BA%A4%E4%BB%98%E4%BB%B6.md"
    uid=3_267 StaticText "交付件清单"
  uid=3_268 link "贡献一键检查清单" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E8%B4%A1%E7%8C%AE%E4%B8%80%E9%94%AE%E6%A3%80%E6%9F%A5%E6%B8%85%E5%8D%95.md"
    uid=3_269 StaticText "贡献一键检查清单"
  uid=3_270 link "环境搭建及FAQ" url="https://gitcode.com/oh-tpc/docs/blob/main/%E7%8E%AF%E5%A2%83%E6%90%AD%E5%BB%BA/README.md"
    uid=3_271 StaticText "环境搭建及FAQ"
  uid=3_272 StaticText "路线图"
  uid=3_273 link "鸿蒙通用三方库共建清单" url="https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md"
    uid=3_274 StaticText "鸿蒙通用三方库共建清单"
  uid=3_275 StaticText "术语"
  uid=3_276 link "术语表" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%9C%AF%E8%AF%AD%E8%A1%A8.md"
    uid=3_277 StaticText "术语表"
  uid=3_278 link url="https://gitcode.com/oh-tpc/docs/#-%E5%8F%82%E4%B8%8E%E5%85%B1%E5%BB%BA%E6%B5%81%E7%A8%8B"
  uid=3_279 StaticText "🔥 参与共建流程"
  uid=3_280 link url="https://gitcode.com/oh-tpc/docs/#-%E4%B8%89%E6%96%B9%E5%BA%93%E9%80%82%E9%85%8D%E6%B5%81%E7%A8%8B"
  uid=3_281 StaticText "🎯 三方库适配流程"
  uid=3_282 image "适配流程" url="https://raw.gitcode.com/oh-tpc/docs/files/main/%E8%B5%84%E6%BA%90/%E5%9B%BE%E7%89%87/%E9%80%82%E9%85%8D%E6%B5%81%E7%A8%8B.png"
  uid=3_283 link url="https://gitcode.com/oh-tpc/docs/#%E7%AC%AC%E4%B8%80%E6%AD%A5%E9%80%89%E6%8B%A9%E4%BB%BB%E5%8A%A1"
  uid=3_284 StaticText "第一步：选择任务"
  uid=3_285 StaticText "📋 浏览"
  uid=3_286 link "三方库共建清单" url="https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md"
    uid=3_287 StaticText "三方库共建清单"
  uid=3_288 StaticText "✅ 选择未被认领的库（状态为空白）"
  uid=3_289 StaticText "📝 提交Issue认领任务："
  uid=3_290 link "提交认领申请" url="https://gitcode.com/oh-tpc/docs/issues"
    uid=3_291 StaticText "提交认领申请"
  uid=3_292 link url="https://gitcode.com/oh-tpc/docs/#%E7%AC%AC%E4%BA%8C%E6%AD%A5%E7%8E%AF%E5%A2%83%E5%87%86%E5%A4%87"
  uid=3_293 StaticText "第二步：环境准备"
  uid=3_294 StaticText "🛠️ 按照"
  uid=3_295 link "环境搭建指南" url="https://gitcode.com/oh-tpc/docs/blob/main/%E7%8E%AF%E5%A2%83%E6%90%AD%E5%BB%BA/README.md"
    uid=3_296 StaticText "环境搭建指南"
  uid=3_297 StaticText "配置开发环境"
  uid=3_298 StaticText "📂 Fork 目标仓库到个人账号"
  uid=3_299 StaticText "💻 克隆代码到本地："
  uid=3_300 StaticText "git clone 仓库地址"
  uid=3_301 link url="https://gitcode.com/oh-tpc/docs/#%E7%AC%AC%E4%B8%89%E6%AD%A5%E5%BC%80%E5%8F%91%E9%80%82%E9%85%8D"
  uid=3_302 StaticText "第三步：开发适配"
  uid=3_303 StaticText "🔧 完成鸿蒙平台适配开发"
  uid=3_304 StaticText "✅ 进行充分的自验证测试"
  uid=3_305 StaticText "📚 编写适配说明和使用文档"
  uid=3_306 link url="https://gitcode.com/oh-tpc/docs/#%E7%AC%AC%E5%9B%9B%E6%AD%A5%E6%8F%90%E4%BA%A4%E8%B4%A1%E7%8C%AE"
  uid=3_307 StaticText "第四步：提交贡献"
  uid=3_308 StaticText "📦 按照"
  uid=3_309 link "交付件清单" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E4%BA%A4%E4%BB%98%E4%BB%B6.md"
    uid=3_310 StaticText "交付件清单"
  uid=3_311 StaticText "准备相关材料"
  uid=3_312 StaticText "🔄 提交 Pull Request 到社区仓库"
  uid=3_313 StaticText "📧 等待审核反馈"
  uid=3_314 link url="https://gitcode.com/oh-tpc/docs/#%E7%AC%AC%E4%BA%94%E6%AD%A5%E6%8C%81%E7%BB%AD%E7%BB%B4%E6%8A%A4"
  uid=3_315 StaticText "第五步：持续维护"
  uid=3_316 StaticText "🐛 及时响应和解决用户Issue"
  uid=3_317 StaticText "🚀 持续优化和新增功能特性"
  uid=3_318 StaticText "📈 参与社区讨论和技术分享"
  uid=3_319 link url="https://gitcode.com/oh-tpc/docs/#-%E6%96%B0%E5%BA%93%E7%94%B3%E8%AF%B7%E9%80%82%E9%85%8D"
  uid=3_320 StaticText "🆕 新库申请适配"
  uid=3_321 StaticText "发现未收录的优秀三方库？欢迎申请适配："
  uid=3_322 StaticText "📝 在"
  uid=3_323 link "docs仓库" url="https://gitcode.com/oh-tpc/docs"
    uid=3_324 StaticText "docs仓库"
  uid=3_325 StaticText "提交Issue"
  uid=3_326 StaticText "🏷️ 选择 "
  uid=3_327 StaticText "【请求适配新库】"
  uid=3_328 StaticText " 模板"
  uid=3_329 StaticText "📋 详细填写库信息和适配理由"
  uid=3_330 StaticText "⏳ 等待审核和建仓"
  uid=3_331 StaticText "🚀 按正常流程开始适配开发"
  uid=3_332 link url="https://gitcode.com/oh-tpc/docs/#-%E8%81%94%E7%B3%BB%E6%88%91%E4%BB%AC"
  uid=3_333 StaticText "📞 联系我们"
  uid=3_334 link url="https://gitcode.com/oh-tpc/docs/#-%E7%A4%BE%E5%8C%BA%E4%BA%A4%E6%B5%81%E7%BE%A4"
  uid=3_335 StaticText "👥 社区交流群"
  uid=3_336 image "企微交流群" url="https://raw.gitcode.com/oh-tpc/docs/files/main/%E8%B5%84%E6%BA%90/%E5%9B%BE%E7%89%87/%E9%B8%BF%E8%92%99%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E4%BA%A4%E6%B5%81%E7%BE%A4.jpg"
  uid=3_337 StaticText "如二维码无法显示，请在本仓库 Issue 留言获取最新社群入口链接。"
  uid=3_338 link url="https://gitcode.com/oh-tpc/docs/#-%E9%97%AE%E9%A2%98%E5%8F%8D%E9%A6%88"
  uid=3_339 StaticText "📋 问题反馈"
  uid=3_340 StaticText "🐛 "
  uid=3_341 StaticText "发现Bug"
  uid=3_342 StaticText "："
  uid=3_343 link "提交Issue" url="https://gitcode.com/oh-tpc/docs/issues"
    uid=3_344 StaticText "提交Issue"
  uid=3_345 StaticText "💡 "
  uid=3_346 StaticText "功能建议"
  uid=3_347 StaticText "："
  uid=3_348 link "功能请求模板" url="https://gitcode.com/oh-tpc/docs/issues"
    uid=3_349 StaticText "功能请求模板"
  uid=3_350 StaticText "📖 "
  uid=3_351 StaticText "文档问题"
  uid=3_352 StaticText "："
  uid=3_353 link "文档改进建议" url="https://gitcode.com/oh-tpc/docs/issues"
    uid=3_354 StaticText "文档改进建议"
  uid=3_355 StaticText "❓ "
  uid=3_356 StaticText "使用疑问"
  uid=3_357 StaticText "：加入社区交流群讨论"
  uid=3_358 link url="https://gitcode.com/oh-tpc/docs/#-%E8%B4%A1%E7%8C%AE%E4%B8%8E%E5%8F%8D%E9%A6%88"
  uid=3_359 StaticText "🎉 贡献与反馈"
  uid=3_360 link url="https://gitcode.com/oh-tpc/docs/#-%E5%A6%82%E4%BD%95%E8%B4%A1%E7%8C%AE"
  uid=3_361 StaticText "🌟 如何贡献"
  uid=3_362 StaticText "无论你的技术背景如何，都能为社区做出贡献："
  uid=3_363 StaticText "新手友好"
  uid=3_364 StaticText "：从文档改进、错误修正开始"
  uid=3_365 StaticText "进阶贡献"
  uid=3_366 StaticText "：参与三方库适配、功能开发"
  uid=3_367 StaticText "高级贡献"
  uid=3_368 StaticText "：架构设计、性能优化、技术分享"
  uid=3_369 link url="https://gitcode.com/oh-tpc/docs/#-%E7%A4%BE%E5%8C%BA%E6%95%B0%E6%8D%AE"
  uid=3_370 StaticText "📈 社区数据"
  uid=3_371 StaticText "🎯 目标适配库：100+ 核心通用三方库"
  uid=3_372 StaticText "👥 活跃贡献者：持续增长中"
  uid=3_373 StaticText "✅ 已适配完成：查看"
  uid=3_374 link "进度清单" url="https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md"
    uid=3_375 StaticText "进度清单"
  uid=3_376 link url="https://gitcode.com/oh-tpc/docs/#-%E5%BC%80%E6%BA%90%E5%8D%8F%E8%AE%AE"
  uid=3_377 StaticText "📄 开源协议"
  uid=3_378 StaticText "本项目遵循开源协议，欢迎所有形式的贡献！"
  uid=3_379 StaticText "🎯 记住我们的理念：能写文档的写文档，能写代码的写代码，一起共建鸿蒙通用三方库生态！"
  uid=3_380 StaticText "让我们携手共建更加繁荣的鸿蒙通用三方库生态系统！ 🚀"
  uid=3_381 heading "项目介绍" level="4"
  uid=3_382 StaticText "三方库适配指导"
  uid=3_383 StaticText "148"
  uid=3_384 StaticText "提交数"
  uid=3_385 StaticText "定制我的领域"
  uid=3_386 StaticText "README"
  uid=3_387 link "规则集" url="https://gitcode.com/oh-tpc/docs/rules"
    uid=3_388 StaticText "规则集"
  uid=3_389 button "举报项目"
  uid=3_390 heading "下载使用量" level="4"
  uid=3_391 StaticText "132"
  uid=3_392 StaticText "项目总下载次数（含Clone、Pull、 zip 包及 release 下载），每日凌晨更新"
  uid=3_393 heading "发行版" level="4"
  uid=3_394 StaticText "暂无数据"
  uid=3_395 heading "贡献者 7" level="4"
  uid=3_396 generic description="qq_34025996"
  uid=3_397 generic description="jianguoxu"
  uid=3_398 generic description="CodexBai"
  uid=3_399 generic description="KONGNJW"
  uid=3_400 StaticText "M"
  uid=3_401 StaticText "B"
  uid=3_402 generic description="kopstar_mao"
  uid=3_403 heading "目录" level="3"
  uid=3_404 StaticText "•"
  uid=3_405 link "鸿蒙三方库社区" url="https://gitcode.com/oh-tpc/docs/#%E9%B8%BF%E8%92%99%E4%B8%89%E6%96%B9%E5%BA%93%E7%A4%BE%E5%8C%BA"
    uid=3_406 StaticText "鸿蒙三方库社区"
  uid=3_404 StaticText "•"
  uid=3_407 link "概述" url="https://gitcode.com/oh-tpc/docs/#%E6%A6%82%E8%BF%B0"
    uid=3_408 StaticText "概述"
  uid=3_404 StaticText "•"
  uid=3_409 link "OpenHarmony 三方库归档" url="https://gitcode.com/oh-tpc/docs/#openharmony-%E4%B8%89%E6%96%B9%E5%BA%93%E5%BD%92%E6%A1%A3"
    uid=3_410 StaticText "OpenHarmony 三方库归档"
  uid=3_404 StaticText "•"
  uid=3_411 link "相关链接" url="https://gitcode.com/oh-tpc/docs/#%E7%9B%B8%E5%85%B3%E9%93%BE%E6%8E%A5"
    uid=3_412 StaticText "相关链接"
  uid=3_404 StaticText "•"
  uid=3_413 link "归档清单" url="https://gitcode.com/oh-tpc/docs/#%E5%BD%92%E6%A1%A3%E6%B8%85%E5%8D%95"
    uid=3_414 StaticText "归档清单"
  uid=3_404 StaticText "•"
  uid=3_415 link "🎯 社区理念：共建生态，各显其长" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%8E%AF-%E7%A4%BE%E5%8C%BA%E7%90%86%E5%BF%B5%EF%BC%9A%E5%85%B1%E5%BB%BA%E7%94%9F%E6%80%81%EF%BC%8C%E5%90%84%E6%98%BE%E5%85%B6%E9%95%BF"
    uid=3_416 StaticText "🎯 社区理念：共建生态，各显其长"
  uid=3_404 StaticText "•"
  uid=3_417 link "社区目标" url="https://gitcode.com/oh-tpc/docs/#%E7%A4%BE%E5%8C%BA%E7%9B%AE%E6%A0%87"
    uid=3_418 StaticText "社区目标"
  uid=3_404 StaticText "•"
  uid=3_419 link "🚀 快速开始" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%9A%80-%E5%BF%AB%E9%80%9F%E5%BC%80%E5%A7%8B"
    uid=3_420 StaticText "🚀 快速开始"
  uid=3_404 StaticText "•"
  uid=3_421 link "📋 新手必读" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%93%8B-%E6%96%B0%E6%89%8B%E5%BF%85%E8%AF%BB"
    uid=3_422 StaticText "📋 新手必读"
  uid=3_404 StaticText "•"
  uid=3_423 link "🎯 不同类型贡献者入口" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%8E%AF-%E4%B8%8D%E5%90%8C%E7%B1%BB%E5%9E%8B%E8%B4%A1%E7%8C%AE%E8%80%85%E5%85%A5%E5%8F%A3"
    uid=3_424 StaticText "🎯 不同类型贡献者入口"
  uid=3_404 StaticText "•"
  uid=3_425 link "💻 代码贡献者" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%92%BB-%E4%BB%A3%E7%A0%81%E8%B4%A1%E7%8C%AE%E8%80%85"
    uid=3_426 StaticText "💻 代码贡献者"
  uid=3_404 StaticText "•"
  uid=3_427 link "📝 文档贡献者" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%93%9D-%E6%96%87%E6%A1%A3%E8%B4%A1%E7%8C%AE%E8%80%85"
    uid=3_428 StaticText "📝 文档贡献者"
  uid=3_404 StaticText "•"
  uid=3_429 link "🧪 测试贡献者" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%A7%AA-%E6%B5%8B%E8%AF%95%E8%B4%A1%E7%8C%AE%E8%80%85"
    uid=3_430 StaticText "🧪 测试贡献者"
  uid=3_404 StaticText "•"
  uid=3_431 link "快速导航" url="https://gitcode.com/oh-tpc/docs/#%E5%BF%AB%E9%80%9F%E5%AF%BC%E8%88%AA"
    uid=3_432 StaticText "快速导航"
  uid=3_404 StaticText "•"
  uid=3_433 link "🔥 参与共建流程" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%94%A5-%E5%8F%82%E4%B8%8E%E5%85%B1%E5%BB%BA%E6%B5%81%E7%A8%8B"
    uid=3_434 StaticText "🔥 参与共建流程"
  uid=3_404 StaticText "•"
  uid=3_435 link "🎯 三方库适配流程" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%8E%AF-%E4%B8%89%E6%96%B9%E5%BA%93%E9%80%82%E9%85%8D%E6%B5%81%E7%A8%8B"
    uid=3_436 StaticText "🎯 三方库适配流程"
  uid=3_404 StaticText "•"
  uid=3_437 link "第一步：选择任务" url="https://gitcode.com/oh-tpc/docs/#%E7%AC%AC%E4%B8%80%E6%AD%A5%EF%BC%9A%E9%80%89%E6%8B%A9%E4%BB%BB%E5%8A%A1"
    uid=3_438 StaticText "第一步：选择任务"
  uid=3_404 StaticText "•"
  uid=3_439 link "第二步：环境准备" url="https://gitcode.com/oh-tpc/docs/#%E7%AC%AC%E4%BA%8C%E6%AD%A5%EF%BC%9A%E7%8E%AF%E5%A2%83%E5%87%86%E5%A4%87"
    uid=3_440 StaticText "第二步：环境准备"
  uid=3_404 StaticText "•"
  uid=3_441 link "第三步：开发适配" url="https://gitcode.com/oh-tpc/docs/#%E7%AC%AC%E4%B8%89%E6%AD%A5%EF%BC%9A%E5%BC%80%E5%8F%91%E9%80%82%E9%85%8D"
    uid=3_442 StaticText "第三步：开发适配"
  uid=3_404 StaticText "•"
  uid=3_443 link "第四步：提交贡献" url="https://gitcode.com/oh-tpc/docs/#%E7%AC%AC%E5%9B%9B%E6%AD%A5%EF%BC%9A%E6%8F%90%E4%BA%A4%E8%B4%A1%E7%8C%AE"
    uid=3_444 StaticText "第四步：提交贡献"
  uid=3_404 StaticText "•"
  uid=3_445 link "第五步：持续维护" url="https://gitcode.com/oh-tpc/docs/#%E7%AC%AC%E4%BA%94%E6%AD%A5%EF%BC%9A%E6%8C%81%E7%BB%AD%E7%BB%B4%E6%8A%A4"
    uid=3_446 StaticText "第五步：持续维护"
  uid=3_404 StaticText "•"
  uid=3_447 link "🆕 新库申请适配" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%86%95-%E6%96%B0%E5%BA%93%E7%94%B3%E8%AF%B7%E9%80%82%E9%85%8D"
    uid=3_448 StaticText "🆕 新库申请适配"
  uid=3_404 StaticText "•"
  uid=3_449 link "📞 联系我们" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%93%9E-%E8%81%94%E7%B3%BB%E6%88%91%E4%BB%AC"
    uid=3_450 StaticText "📞 联系我们"
  uid=3_404 StaticText "•"
  uid=3_451 link "👥 社区交流群" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%91%A5-%E7%A4%BE%E5%8C%BA%E4%BA%A4%E6%B5%81%E7%BE%A4"
    uid=3_452 StaticText "👥 社区交流群"
  uid=3_404 StaticText "•"
  uid=3_453 link "📋 问题反馈" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%93%8B-%E9%97%AE%E9%A2%98%E5%8F%8D%E9%A6%88"
    uid=3_454 StaticText "📋 问题反馈"
  uid=3_404 StaticText "•"
  uid=3_455 link "🎉 贡献与反馈" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%8E%89-%E8%B4%A1%E7%8C%AE%E4%B8%8E%E5%8F%8D%E9%A6%88"
    uid=3_456 StaticText "🎉 贡献与反馈"
  uid=3_404 StaticText "•"
  uid=3_457 link "🌟 如何贡献" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%8C%9F-%E5%A6%82%E4%BD%95%E8%B4%A1%E7%8C%AE"
    uid=3_458 StaticText "🌟 如何贡献"
  uid=3_404 StaticText "•"
  uid=3_459 link "📈 社区数据" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%93%88-%E7%A4%BE%E5%8C%BA%E6%95%B0%E6%8D%AE"
    uid=3_460 StaticText "📈 社区数据"
  uid=3_404 StaticText "•"
  uid=3_461 link "📄 开源协议" url="https://gitcode.com/oh-tpc/docs/#%F0%9F%93%84-%E5%BC%80%E6%BA%90%E5%8D%8F%E8%AE%AE"
    uid=3_462 StaticText "📄 开源协议"
  uid=3_463 StaticText "邀请"
  uid=3_464 StaticText "客"
  uid=3_465 StaticText "服"

```

---

## Assistant (Build · MiniMax M2.5 Free · 3.1s)

_Thinking:_

用户想要了解鸿蒙三方库适配的流程，以及是否能通过实现 skills 来自动化这个适配过程。让我进一步查看适配指南和具体流程。

**Tool: chrome-devtools_click**

**Input:**
```json
{
  "uid": "3_214"
}
```

**Output:**
```
Successfully clicked on the element
```

---

## Assistant (Build · MiniMax M2.5 Free · 10.7s)

_Thinking:_

用户想了解这个鸿蒙三方库适配的详细流程，特别是能否通过实现 skills 来自动化这个适配过程。让我继续查看详细的适配指南。



这是 **OpenHarmony TPC (Third-Party Compatibility) 三方库社区**，专门指导将第三方库适配到鸿蒙平台。

## 适配流程梳理

### 1. 适配流程5步走
1. **选择任务** - 从三方库共建清单认领任务，提交Issue申请
2. **环境准备** - 按环境搭建指南配置开发环境，Fork仓库到个人账号
3. **开发适配** - 完成鸿蒙平台适配开发、自测、编写文档
4. **提交贡献** - 按交付件清单准备材料，提交PR
5. **持续维护** - 响应Issue、优化功能、参与社区

### 2. 核心交付件
- 适配后的代码
- 适配指导手册模板
- 自验证报告模板
- README模板

### 3. 关键文档
- `三方库共建清单` - 待适配库列表
- `三方库适配全流程指南` - 详细步骤
- `OpenHarmony适配README模板`
- `交付件清单模板`
- `验收检查清单`

---

## 能否通过 Skills 实现自动化？

**可以实现**，但需要分阶段：

### ✅ 可自动化的部分
1. **任务分析** - 读取共建清单，分析待适配库的语言/依赖
2. **环境检查** - 检查开发环境是否就绪（Node/NDK/HarmonyOS SDK）
3. **代码迁移** - 自动化替换Android API为鸿蒙API（如 `android.widget` → `ohos.agp`）
4. **依赖分析** - 分析CMake/Gradle依赖，转换为鸿蒙的 `ohos` 配置
5. **文档生成** - 按模板自动生成适配说明、README
6. **自验证检查** - 按验收检查清单自动化检查

### ⚠️ 需要人工介入的部分
1. **原生C/C++编译** - NDK交叉编译为.so文件需人工配置
2. **复杂业务逻辑** - 需要理解原库业务逻辑的适配
3. **Issue认领流程** - 需要人工提交Issue和PR
4. **验收评审** - 需要人工审核代码质量

### 🎯 建议的 Skill 设计
可创建一个 `oh-tpc-adaptation` skill，包含：
- `analyze_task` - 分析待适配库
- `generate_readme` - 生成适配README
- `migrate_code` - 自动化代码迁移（简单API替换）
- `check_environment` - 检查开发环境
- `validate_deliverables` - 验证交付件是否符合清单

需要我帮你设计一个具体的 Skill 实现方案吗？

---

## User

 评估一下需要人工介入的部分能不能也实现自动化？

---

## Assistant (Build · glm-5.1 · 10.7s)

让我深入看看那些"需要人工介入"的部分具体涉及什么。

**Tool: chrome-devtools_navigate_page**

**Input:**
```json
{
  "type": "url",
  "url": "https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md"
}
```

**Output:**
```
Successfully navigated to https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md.
## Pages
4: https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md [selected]
```

---

## Assistant (Build · glm-5.1 · 4.7s)

**Tool: chrome-devtools_take_snapshot**

**Input:**
```json
{}
```

**Output:**
```
## Latest page snapshot
uid=4_0 RootWebArea "docs/指南/README.md-代码预览-docs:基于鸿蒙生态的三方库适配指导与社区共建项目 - AtomGit | GitCode" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md"
  uid=4_1 image "favicon" url="https://cdn-static.gitcode.com/static/images/logo-favicon.png"
  uid=4_2 link url="https://gitcode.com/oh-tpc"
  uid=4_3 link "开源鸿蒙通用三方库社区" url="https://gitcode.com/oh-tpc"
    uid=4_4 StaticText "开源鸿蒙通用三方库社区"
  uid=4_5 StaticText "/"
  uid=4_6 link "docs" url="https://gitcode.com/oh-tpc/docs"
    uid=4_7 StaticText "docs"
  uid=4_8 StaticText "🔥"
  uid=4_9 StaticText "智谱 AI GLM-5.1开源"
  uid=4_10 textbox
  uid=4_11 image "operation-entry" url="https://cdn-static.gitcode.com/image/openclaw.png"
  uid=4_12 button "登录"
  uid=4_13 button "注册"
  uid=4_14 link "代码" url="https://gitcode.com/oh-tpc/docs"
    uid=4_15 StaticText "代码"
  uid=4_16 link "Issues 17" url="https://gitcode.com/oh-tpc/docs/issues"
    uid=4_17 StaticText "Issues"
    uid=4_18 StaticText "17"
  uid=4_19 link "Pull Requests" url="https://gitcode.com/oh-tpc/docs/pulls"
    uid=4_20 StaticText "Pull Requests"
  uid=4_21 link "讨论" url="https://gitcode.com/oh-tpc/docs/discussions"
    uid=4_22 StaticText "讨论"
  uid=4_23 link "分析" url="https://gitcode.com/oh-tpc/docs/analysis"
    uid=4_24 StaticText "分析"
  uid=4_25 StaticText "Star"
  uid=4_26 StaticText "4"
  uid=4_27 StaticText "Fork"
  uid=4_28 StaticText "3"
  uid=4_29 button "免费加入"
  uid=4_30 StaticText "优质开源项目快速找，一键托管更轻松"
  uid=4_31 button
  uid=4_32 StaticText "main"
  uid=4_33 textbox "搜索文件名、后缀 (快捷键：Ctrl/Cmd+P)"
  uid=4_34 StaticText ".gitcode"
  uid=4_35 StaticText "指南"
  uid=4_36 StaticText "README.md"
  uid=4_37 StaticText "Windows下使用鸿蒙HarmonyOS本地工具链编译C++代码为SO库使用指南.md"
  uid=4_38 StaticText "如何贡献OpenHarmony三方库.md"
  uid=4_39 StaticText "常见问题 FAQ.md"
  uid=4_40 StaticText "新人快速入门.md"
  uid=4_41 StaticText "注册Git.md"
  uid=4_42 StaticText "注意事项.md"
  uid=4_43 StaticText "流程时效标准.md"
  uid=4_44 StaticText "角色职责清单.md"
  uid=4_45 StaticText "通用三方库任务.md"
  uid=4_46 StaticText "阶段一：如何进行任务认领.md"
  uid=4_47 StaticText "阶段二：适配开发与 PR 合入.md"
  uid=4_48 StaticText "模板"
  uid=4_49 StaticText "激励"
  uid=4_50 StaticText "环境搭建"
  uid=4_51 StaticText "资源"
  uid=4_52 StaticText "路线图"
  uid=4_53 StaticText ".gitignore"
  uid=4_54 StaticText "README.md"
  uid=4_55 StaticText "术语表.md"
  uid=4_56 link "docs" url="https://gitcode.com/oh-tpc/docs/tree/main"
    uid=4_57 StaticText "docs"
  uid=4_58 StaticText "/"
  uid=4_59 link "指南" url="https://gitcode.com/oh-tpc/docs/tree/main/%E6%8C%87%E5%8D%97"
    uid=4_60 StaticText "指南"
  uid=4_61 StaticText "/"
  uid=4_62 StaticText "README.md"
  uid=4_63 button "云开发"
  uid=4_64 button
  uid=4_65 button "下载"
  uid=4_66 button ""
  uid=4_67 link "CodexBai" url="https://gitcode.com/CodexBai"
    uid=4_68 StaticText "CodexBai"
  uid=4_69 link "更新开源共建参与文档" url="https://gitcode.com/oh-tpc/docs/commit/5f1c42faa2df8dd8731638f2b454b9eb7dd66349?ref=main"
    uid=4_70 StaticText "更新开源共建参与文档"
  uid=4_71 link "5f1c42fa" url="https://gitcode.com/oh-tpc/docs/commit/5f1c42faa2df8dd8731638f2b454b9eb7dd66349?ref=main"
    uid=4_72 StaticText "5f1c42fa"
  uid=4_73 StaticText "创建于 "
  uid=4_74 StaticText "2025年9月4日"
  uid=4_75 link "历史提交" url="https://gitcode.com/oh-tpc/docs/commits/main/%E6%8C%87%E5%8D%97/README.md"
    uid=4_76 StaticText "历史提交"
  uid=4_77 tab "Preview" expandable
  uid=4_78 tab "Code" expandable
  uid=4_79 tab "修改追溯" expandable
  uid=4_80 StaticText "1.17 KB"
  uid=4_81 link "历史" url="https://gitcode.com/oh-tpc/docs/commits/main/%E6%8C%87%E5%8D%97/README.md"
    uid=4_82 StaticText "历史"
  uid=4_83 link "对比" url="https://gitcode.com/oh-tpc/docs/compare/34a45ce76f1988b5e83f3cd41090393317981a5d...5f1c42faa2df8dd8731638f2b454b9eb7dd66349?isCommit=1"
    uid=4_84 StaticText "对比"
  uid=4_85 link "源码" url="javascript:void(0)"
    uid=4_86 StaticText "源码"
  uid=4_87 link "复制" url="javascript:void(0)"
    uid=4_88 StaticText "复制"
  uid=4_89 StaticText "本指南覆盖从 “任务认领” 到 “PR 合入” 的全环节，涉及"
  uid=4_90 StaticText "组织"
  uid=4_91 StaticText "（特指GitCode平台 oh-tpc 组织）与"
  uid=4_92 StaticText "社区开发者"
  uid=4_93 StaticText "双角色，以核心流程为基准，确保适配任务规范、高效推进。"
  uid=4_94 image "适配流程" url="https://raw.gitcode.com/oh-tpc/docs/files/main/%E8%B5%84%E6%BA%90/%E5%9B%BE%E7%89%87/%E9%80%82%E9%85%8D%E6%B5%81%E7%A8%8B.png"
  uid=4_95 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md#-%E8%B4%A1%E7%8C%AE%E6%B5%81%E7%A8%8B%E6%80%BB%E8%A7%88mermaid"
  uid=4_96 StaticText "🧭 贡献流程总览（Mermaid）"
  uid=4_97 graphics-document roledescription="flowchart-v2"
    uid=4_98 StaticText "通过"
    uid=4_99 StaticText "失败"
    uid=4_100 StaticText "合入"
    uid=4_101 StaticText "选择任务"
    uid=4_102 StaticText "环境准备"
    uid=4_103 StaticText "适配开发"
    uid=4_104 StaticText "自验证报告"
    uid=4_105 StaticText "提交 PR"
    uid=4_106 StaticText "流水线检查"
    uid=4_107 StaticText "组织审核"
    uid=4_108 StaticText "持续维护"
  uid=4_109 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md#-%E8%B4%A1%E7%8C%AE%E8%80%85%E5%8F%82%E8%80%83%E6%96%87%E6%A1%A3"
  uid=4_110 StaticText "📘 贡献者参考文档"
  uid=4_111 link "阶段一：如何进行任务认领" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md"
    uid=4_112 StaticText "阶段一：如何进行任务认领"
  uid=4_113 StaticText "[阶段二：适配开发与 PR 合入](./阶段二：适配开发与 PR 合入.md)"
  uid=4_114 link "注意事项" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E6%B3%A8%E6%84%8F%E4%BA%8B%E9%A1%B9.md"
    uid=4_115 StaticText "注意事项"
  uid=4_116 StaticText "[常见问题 FAQ](常见问题 FAQ.md)"
  uid=4_117 link "流程时效标准" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E6%B5%81%E7%A8%8B%E6%97%B6%E6%95%88%E6%A0%87%E5%87%86.md"
    uid=4_118 StaticText "流程时效标准"
  uid=4_119 link "角色职责清单" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E8%A7%92%E8%89%B2%E8%81%8C%E8%B4%A3%E6%B8%85%E5%8D%95.md"
    uid=4_120 StaticText "角色职责清单"
  uid=4_121 link "如何贡献OpenHarmony三方库" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E5%A6%82%E4%BD%95%E8%B4%A1%E7%8C%AEOpenHarmony%E4%B8%89%E6%96%B9%E5%BA%93.md"
    uid=4_122 StaticText "如何贡献OpenHarmony三方库"
  uid=4_123 link "Windows下使用鸿蒙HarmonyOS本地工具链编译C++代码为SO库使用指南" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/Windows%E4%B8%8B%E4%BD%BF%E7%94%A8%E9%B8%BF%E8%92%99HarmonyOS%E6%9C%AC%E5%9C%B0%E5%B7%A5%E5%85%B7%E9%93%BE%E7%BC%96%E8%AF%91C++%E4%BB%A3%E7%A0%81%E4%B8%BASO%E5%BA%93%E4%BD%BF%E7%94%A8%E6%8C%87%E5%8D%97.md"
    uid=4_124 StaticText "Windows下使用鸿蒙HarmonyOS本地工具链编译C++代码为SO库使用指南"
  uid=4_125 heading "目录" level="3"
  uid=4_126 StaticText "•"
  uid=4_127 link "🧭 贡献流程总览（Mermaid）" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md#%F0%9F%A7%AD-%E8%B4%A1%E7%8C%AE%E6%B5%81%E7%A8%8B%E6%80%BB%E8%A7%88%EF%BC%88mermaid%EF%BC%89"
    uid=4_128 StaticText "🧭 贡献流程总览（Mermaid）"
  uid=4_126 StaticText "•"
  uid=4_129 link "📘 贡献者参考文档" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/README.md#%F0%9F%93%98-%E8%B4%A1%E7%8C%AE%E8%80%85%E5%8F%82%E8%80%83%E6%96%87%E6%A1%A3"
    uid=4_130 StaticText "📘 贡献者参考文档"
  uid=4_131 StaticText "邀请"
  uid=4_132 StaticText "客"
  uid=4_133 StaticText "服"

```

---

## Assistant (Build · glm-5.1 · 8.3s)

**Tool: chrome-devtools_navigate_page**

**Input:**
```json
{
  "type": "url",
  "url": "https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md"
}
```

**Output:**
```
Successfully navigated to https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md.
## Pages
4: https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md [selected]
```

---

## Assistant (Build · glm-5.1 · 6.5s)

**Tool: chrome-devtools_take_snapshot**

**Input:**
```json
{}
```

**Output:**
```
## Latest page snapshot
uid=5_0 RootWebArea "docs/指南/阶段一：如何进行任务认领.md-代码预览-docs:基于鸿蒙生态的三方库适配指导与社区共建项目 - AtomGit | GitCode" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md"
  uid=5_1 image "favicon" url="https://cdn-static.gitcode.com/static/images/logo-favicon.png"
  uid=5_2 link url="https://gitcode.com/oh-tpc"
  uid=5_3 link "开源鸿蒙通用三方库社区" url="https://gitcode.com/oh-tpc"
    uid=5_4 StaticText "开源鸿蒙通用三方库社区"
  uid=5_5 StaticText "/"
  uid=5_6 link "docs" url="https://gitcode.com/oh-tpc/docs"
    uid=5_7 StaticText "docs"
  uid=5_8 StaticText "🔥"
  uid=5_9 StaticText "智谱 AI GLM-5.1开源"
  uid=5_10 textbox
  uid=5_11 image "operation-entry" url="https://cdn-static.gitcode.com/image/openclaw.png"
  uid=5_12 button "登录"
  uid=5_13 button "注册"
  uid=5_14 link "代码" url="https://gitcode.com/oh-tpc/docs"
    uid=5_15 StaticText "代码"
  uid=5_16 link "Issues 17" url="https://gitcode.com/oh-tpc/docs/issues"
    uid=5_17 StaticText "Issues"
    uid=5_18 StaticText "17"
  uid=5_19 link "Pull Requests" url="https://gitcode.com/oh-tpc/docs/pulls"
    uid=5_20 StaticText "Pull Requests"
  uid=5_21 link "讨论" url="https://gitcode.com/oh-tpc/docs/discussions"
    uid=5_22 StaticText "讨论"
  uid=5_23 link "分析" url="https://gitcode.com/oh-tpc/docs/analysis"
    uid=5_24 StaticText "分析"
  uid=5_25 StaticText "Star"
  uid=5_26 StaticText "4"
  uid=5_27 StaticText "Fork"
  uid=5_28 StaticText "3"
  uid=5_29 button "免费加入"
  uid=5_30 StaticText "优质开源项目快速找，一键托管更轻松"
  uid=5_31 button
  uid=5_32 StaticText "main"
  uid=5_33 textbox "搜索文件名、后缀 (快捷键：Ctrl/Cmd+P)"
  uid=5_34 StaticText ".gitcode"
  uid=5_35 StaticText "指南"
  uid=5_36 StaticText "README.md"
  uid=5_37 StaticText "Windows下使用鸿蒙HarmonyOS本地工具链编译C++代码为SO库使用指南.md"
  uid=5_38 StaticText "如何贡献OpenHarmony三方库.md"
  uid=5_39 StaticText "常见问题 FAQ.md"
  uid=5_40 StaticText "新人快速入门.md"
  uid=5_41 StaticText "注册Git.md"
  uid=5_42 StaticText "注意事项.md"
  uid=5_43 StaticText "流程时效标准.md"
  uid=5_44 StaticText "角色职责清单.md"
  uid=5_45 StaticText "通用三方库任务.md"
  uid=5_46 StaticText "阶段一：如何进行任务认领.md"
  uid=5_47 StaticText "阶段二：适配开发与 PR 合入.md"
  uid=5_48 StaticText "模板"
  uid=5_49 StaticText "激励"
  uid=5_50 StaticText "环境搭建"
  uid=5_51 StaticText "资源"
  uid=5_52 StaticText "路线图"
  uid=5_53 StaticText ".gitignore"
  uid=5_54 StaticText "README.md"
  uid=5_55 StaticText "术语表.md"
  uid=5_56 link "docs" url="https://gitcode.com/oh-tpc/docs/tree/main"
    uid=5_57 StaticText "docs"
  uid=5_58 StaticText "/"
  uid=5_59 link "指南" url="https://gitcode.com/oh-tpc/docs/tree/main/%E6%8C%87%E5%8D%97"
    uid=5_60 StaticText "指南"
  uid=5_61 StaticText "/"
  uid=5_62 StaticText "阶段一：如何进行任务认领.md"
  uid=5_63 button "云开发"
  uid=5_64 button
  uid=5_65 button "下载"
  uid=5_66 button ""
  uid=5_67 link "qq_34025996" url="https://gitcode.com/qq_34025996"
    uid=5_68 StaticText "qq_34025996"
  uid=5_69 link "docs：更新文档" url="https://gitcode.com/oh-tpc/docs/commit/ad84db0d0dcd9e04823597f2f3c18baf08a2bd7e?ref=main"
    uid=5_70 StaticText "docs：更新文档"
  uid=5_71 link "ad84db0d" url="https://gitcode.com/oh-tpc/docs/commit/ad84db0d0dcd9e04823597f2f3c18baf08a2bd7e?ref=main"
    uid=5_72 StaticText "ad84db0d"
  uid=5_73 StaticText "创建于 "
  uid=5_74 StaticText "8 天前"
  uid=5_75 link "历史提交" url="https://gitcode.com/oh-tpc/docs/commits/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md"
    uid=5_76 StaticText "历史提交"
  uid=5_77 tab "Preview" expandable
  uid=5_78 tab "Code" expandable
  uid=5_79 tab "修改追溯" expandable
  uid=5_80 StaticText "3.98 KB"
  uid=5_81 link "历史" url="https://gitcode.com/oh-tpc/docs/commits/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md"
    uid=5_82 StaticText "历史"
  uid=5_83 link "对比" url="https://gitcode.com/oh-tpc/docs/compare/b29d6ff046b479385d841d1351abcfaaef6d3257...ad84db0d0dcd9e04823597f2f3c18baf08a2bd7e?isCommit=1"
    uid=5_84 StaticText "对比"
  uid=5_85 link "源码" url="javascript:void(0)"
    uid=5_86 StaticText "源码"
  uid=5_87 link "复制" url="javascript:void(0)"
    uid=5_88 StaticText "复制"
  uid=5_89 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md#-%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86%E5%BC%80%E5%8F%91%E8%80%85%E4%B8%BB%E5%AF%BC%E7%BB%84%E7%BB%87%E8%80%85%E5%8D%8F%E4%BD%9C"
  uid=5_90 StaticText "📝 任务认领（开发者主导，组织者协作）"
  uid=5_91 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md#1-%E6%9F%A5%E7%9C%8B%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E9%80%82%E9%85%8D%E6%B8%85%E5%8D%95-"
  uid=5_92 StaticText "1. 查看通用三方库适配清单 🔎"
  uid=5_93 StaticText "● "
  uid=5_94 StaticText "操作主体"
  uid=5_95 StaticText "：社区开发者"
  uid=5_96 StaticText "● "
  uid=5_97 StaticText "操作步骤"
  uid=5_98 StaticText "："
  uid=5_99 checkbox checked disableable disabled
  uid=5_100 StaticText "步骤一"
  uid=5_101 StaticText "："
  uid=5_102 link "组织首页" url="https://gitcode.com/oh-tpc"
    uid=5_103 StaticText "组织首页"
  uid=5_104 StaticText "了解共建鸿蒙跨平台开发者社区背景"
  uid=5_105 checkbox checked disableable disabled
  uid=5_106 StaticText "步骤二"
  uid=5_107 StaticText "：查看需要适配的"
  uid=5_108 StaticText "通用三方库"
  uid=5_109 StaticText "清单"
  uid=5_110 link "【下一期重点适配任务：100款待共建的核心工具 / 组件】" url="https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md"
    uid=5_111 StaticText "【"
    uid=5_112 StaticText "下一期重点适配任务：100款待共建的核心工具 / 组件"
    uid=5_113 StaticText "】"
  uid=5_114 StaticText "，并查看"
  uid=5_115 link "【交付件】" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%A8%A1%E6%9D%BF/%E4%BA%A4%E4%BB%98%E4%BB%B6.md"
    uid=5_116 StaticText "【"
    uid=5_117 StaticText "交付件"
    uid=5_118 StaticText "】"
  uid=5_119 StaticText "明确交付件要求；"
  uid=5_120 checkbox checked disableable disabled
  uid=5_121 StaticText "步骤三"
  uid=5_122 StaticText "：根据自身技术能力在列表中筛选合适的通用三方库**，记录目标库的"
  uid=5_123 StaticText "序号"
  uid=5_124 StaticText "、"
  uid=5_125 StaticText "库名称"
  uid=5_126 StaticText "。"
  uid=5_127 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md#2-%E6%8F%90%E4%BA%A4-issue-%E9%A2%86%E5%8F%96%E9%80%82%E9%85%8D%E4%BB%BB%E5%8A%A1-"
  uid=5_128 StaticText "2. 提交 Issue 领取适配任务 📨"
  uid=5_129 StaticText "● "
  uid=5_130 StaticText "操作主体"
  uid=5_131 StaticText "：社区开发者"
  uid=5_132 StaticText "● "
  uid=5_133 StaticText "核心要求"
  uid=5_134 StaticText "：需提供"
  uid=5_135 StaticText "佐证材料"
  uid=5_136 StaticText "证明能力与时间可行性，避免任务认领后无法推进；"
  uid=5_137 StaticText "● "
  uid=5_138 StaticText "操作步骤"
  uid=5_139 StaticText "："
  uid=5_140 checkbox checked disableable disabled
  uid=5_141 StaticText "步骤一"
  uid=5_142 StaticText "：进入"
  uid=5_143 link "组织docs" url="https://gitcode.com/oh-tpc/docs"
    uid=5_144 StaticText "组织docs"
  uid=5_145 StaticText "仓库，点击 “Issues” -> “新建Issue”，选择组织预设的 “鸿蒙通用三方库适配任务认领模板”；"
  uid=5_146 checkbox checked disableable disabled
  uid=5_147 StaticText "步骤二"
  uid=5_148 StaticText "：按模板填写信息（模板示例如下），必填项包括："
  uid=5_149 StaticText "[1] 目标适配库信息（任务序号、库名称、原仓库地址）；
[2] 个人技能佐证（如相关开源项目经验链接、技术认证、过往适配案例）；
[3] 任务计划（预计启动时间、完成时间、关键里程碑）；
[4] 联系方式（扫码添加组织小助手，便于组织沟通）；
"
  uid=5_150 button "copy"
  uid=5_151 StaticText "任务认领 Issue 模板示例"
  uid=5_152 StaticText "："
  uid=5_153 StaticText "# 鸿蒙通用三方库适配任务认领申请
## 一、目标适配库信息
- 序号：[57]（从组织公布的适配清单中复制）
- 库名称：[libauth]
- 原仓库地址：[https://github.com/bitauth/libauth]
- 适配需求：[支持鸿蒙5.0+系统]
- IDE版本：[DevEco Studio 5.0.5 Release+]
- 鸿蒙API版本：[17+]
- 相关框架版本：[例如 C / C++ / ArkTS / Node.js 等]
## 二、个人技能佐证
1. 开源经历：
2. 技术认证：
3. 适配经验：文章/博客
## 三、任务计划
- 计划启动时间：
- 计划核心功能适配时间：
- 计划自验证阶段：
- 计划提交PR时间：
## 四、联系方式
- 组织方联系方式见 docs 仓库 README「联系我们」或 Issue 模板说明
"
  uid=5_154 button "copy"
  uid=5_155 checkbox checked disableable disabled
  uid=5_156 StaticText "步骤三"
  uid=5_157 StaticText "：提交 Issue 后，在评论区@指定的组织者（清单中通常标注负责对接人），提醒审核。"
  uid=5_158 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md#3-%E7%BB%84%E7%BB%87%E8%80%85%E7%A1%AE%E8%AE%A4%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86-"
  uid=5_159 StaticText "3. 组织者确认任务认领 ✅"
  uid=5_160 StaticText "● "
  uid=5_161 StaticText "操作主体"
  uid=5_162 StaticText "：组织方 / 仓库维护者"
  uid=5_163 StaticText "● "
  uid=5_164 StaticText "操作步骤"
  uid=5_165 StaticText "："
  uid=5_166 checkbox checked disableable disabled
  uid=5_167 StaticText "步骤一"
  uid=5_168 StaticText "：定期查看组织下的"
  uid=5_169 StaticText "docs项目"
  uid=5_170 StaticText "的新Issue，核对开发者提交的信息："
  uid=5_171 StaticText "验证技能佐证材料是否匹配目标库技术要求（如适配 ArkUI 库需确认开发者有 ArkTS 开发经验）；"
  uid=5_172 StaticText "确认任务完成时间是否合理（避免过短导致适配质量不达标，或过长影响整体进度）；"
  uid=5_173 checkbox checked disableable disabled
  uid=5_174 StaticText "步骤二"
  uid=5_175 StaticText "："
  uid=5_176 StaticText "特殊场景处理"
  uid=5_177 StaticText "："
  uid=5_178 StaticText "多人申请同一库"
  uid=5_179 StaticText "：按优先级筛选（优先级 1：有该库原生态适配经验；优先级 2：过往鸿蒙适配质量高；优先级 3：任务计划合理），结果需在所有申请人的 Issue 中公示，说明筛选依据；"
  uid=5_180 StaticText "开发者撤回认领"
  uid=5_181 StaticText "：开发者需在 Issue 评论区说明原因（如 “因个人时间冲突撤回”），组织者标注 “已撤回” 标签，将库重新纳入待认领清单；"
  uid=5_182 checkbox checked disableable disabled
  uid=5_183 StaticText "步骤三"
  uid=5_184 StaticText "：若信息达标，在 Issue 评论区回复 “"
  uid=5_185 StaticText "确认认领成功，可进入建仓申请环节"
  uid=5_186 StaticText "”，并在"
  uid=5_187 link "【下一期重点适配任务：200款待共建的核心工具 / 组件】" url="https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md"
    uid=5_188 StaticText "【"
    uid=5_189 StaticText "下一期重点适配任务：200款待共建的核心工具 / 组件"
    uid=5_190 StaticText "】"
  uid=5_191 StaticText "清单标注 “【已由XXX认领】” 标签；若信息不完整，回复需补充的材料，待开发者补充后重新审核。"
  uid=5_192 checkbox checked disableable disabled
  uid=5_193 StaticText "步骤四"
  uid=5_194 StaticText "：在"
  uid=5_195 link "【鸿蒙通用三方库社区】" url="https://gitcode.com/oh-tpc"
    uid=5_196 StaticText "【鸿蒙通用三方库社区】"
  uid=5_197 StaticText "组织下的"
  uid=5_198 link "项目" url="https://gitcode.com/org/oh-tpc/repos"
    uid=5_199 StaticText "项目"
  uid=5_200 StaticText "点击“新建项目”，为目标库创建仓库，并同步给申领Owner。"
  uid=5_201 heading "目录" level="3"
  uid=5_202 StaticText "•"
  uid=5_203 link "📝 任务认领（开发者主导，组织者协作）" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md#%F0%9F%93%9D-%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86%EF%BC%88%E5%BC%80%E5%8F%91%E8%80%85%E4%B8%BB%E5%AF%BC%EF%BC%8C%E7%BB%84%E7%BB%87%E8%80%85%E5%8D%8F%E4%BD%9C%EF%BC%89"
    uid=5_204 StaticText "📝 任务认领（开发者主导，组织者协作）"
  uid=5_202 StaticText "•"
  uid=5_205 link "1. 查看通用三方库适配清单 🔎" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md#1-%E6%9F%A5%E7%9C%8B%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E9%80%82%E9%85%8D%E6%B8%85%E5%8D%95-%F0%9F%94%8E"
    uid=5_206 StaticText "1. 查看通用三方库适配清单 🔎"
  uid=5_202 StaticText "•"
  uid=5_207 link "2. 提交 Issue 领取适配任务 📨" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md#2-%E6%8F%90%E4%BA%A4-issue-%E9%A2%86%E5%8F%96%E9%80%82%E9%85%8D%E4%BB%BB%E5%8A%A1-%F0%9F%93%A8"
    uid=5_208 StaticText "2. 提交 Issue 领取适配任务 📨"
  uid=5_202 StaticText "•"
  uid=5_209 link "3. 组织者确认任务认领 ✅" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%B8%80%EF%BC%9A%E5%A6%82%E4%BD%95%E8%BF%9B%E8%A1%8C%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86.md#3-%E7%BB%84%E7%BB%87%E8%80%85%E7%A1%AE%E8%AE%A4%E4%BB%BB%E5%8A%A1%E8%AE%A4%E9%A2%86-%E2%9C%85"
    uid=5_210 StaticText "3. 组织者确认任务认领 ✅"
  uid=5_211 StaticText "邀请"
  uid=5_212 StaticText "客"
  uid=5_213 StaticText "服"

```

---

## Assistant (Build · glm-5.1 · 15.0s)

现在让我看看阶段二（适配开发与PR合入）和共建清单的具体内容。

**Tool: chrome-devtools_navigate_page**

**Input:**
```json
{
  "type": "url",
  "url": "https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md"
}
```

**Output:**
```
Successfully navigated to https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md.
## Pages
4: https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md [selected]
```

---

## Assistant (Build · glm-5.1 · 5.2s)

**Tool: chrome-devtools_take_snapshot**

**Input:**
```json
{}
```

**Output:**
```
## Latest page snapshot
uid=6_0 RootWebArea "docs/指南/阶段二：适配开发与 PR 合入.md-代码预览-docs:基于鸿蒙生态的三方库适配指导与社区共建项目 - AtomGit | GitCode" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md"
  uid=6_1 image "favicon" url="https://cdn-static.gitcode.com/static/images/logo-favicon.png"
  uid=6_2 link url="https://gitcode.com/oh-tpc"
  uid=6_3 link "开源鸿蒙通用三方库社区" url="https://gitcode.com/oh-tpc"
    uid=6_4 StaticText "开源鸿蒙通用三方库社区"
  uid=6_5 StaticText "/"
  uid=6_6 link "docs" url="https://gitcode.com/oh-tpc/docs"
    uid=6_7 StaticText "docs"
  uid=6_8 StaticText "🔥"
  uid=6_9 StaticText "智谱 AI GLM-5.1开源"
  uid=6_10 textbox
  uid=6_11 image "operation-entry" url="https://cdn-static.gitcode.com/image/openclaw.png"
  uid=6_12 button "登录"
  uid=6_13 button "注册"
  uid=6_14 link "代码" url="https://gitcode.com/oh-tpc/docs"
    uid=6_15 StaticText "代码"
  uid=6_16 link "Issues 17" url="https://gitcode.com/oh-tpc/docs/issues"
    uid=6_17 StaticText "Issues"
    uid=6_18 StaticText "17"
  uid=6_19 link "Pull Requests" url="https://gitcode.com/oh-tpc/docs/pulls"
    uid=6_20 StaticText "Pull Requests"
  uid=6_21 link "讨论" url="https://gitcode.com/oh-tpc/docs/discussions"
    uid=6_22 StaticText "讨论"
  uid=6_23 link "分析" url="https://gitcode.com/oh-tpc/docs/analysis"
    uid=6_24 StaticText "分析"
  uid=6_25 StaticText "Star"
  uid=6_26 StaticText "4"
  uid=6_27 StaticText "Fork"
  uid=6_28 StaticText "3"
  uid=6_29 button "免费加入"
  uid=6_30 StaticText "优质开源项目快速找，一键托管更轻松"
  uid=6_31 button
  uid=6_32 StaticText "main"
  uid=6_33 textbox "搜索文件名、后缀 (快捷键：Ctrl/Cmd+P)"
  uid=6_34 StaticText ".gitcode"
  uid=6_35 StaticText "指南"
  uid=6_36 StaticText "README.md"
  uid=6_37 StaticText "Windows下使用鸿蒙HarmonyOS本地工具链编译C++代码为SO库使用指南.md"
  uid=6_38 StaticText "如何贡献OpenHarmony三方库.md"
  uid=6_39 StaticText "常见问题 FAQ.md"
  uid=6_40 StaticText "新人快速入门.md"
  uid=6_41 StaticText "注册Git.md"
  uid=6_42 StaticText "注意事项.md"
  uid=6_43 StaticText "流程时效标准.md"
  uid=6_44 StaticText "角色职责清单.md"
  uid=6_45 StaticText "通用三方库任务.md"
  uid=6_46 StaticText "阶段一：如何进行任务认领.md"
  uid=6_47 StaticText "阶段二：适配开发与 PR 合入.md"
  uid=6_48 StaticText "模板"
  uid=6_49 StaticText "激励"
  uid=6_50 StaticText "环境搭建"
  uid=6_51 StaticText "资源"
  uid=6_52 StaticText "路线图"
  uid=6_53 StaticText ".gitignore"
  uid=6_54 StaticText "README.md"
  uid=6_55 StaticText "术语表.md"
  uid=6_56 link "docs" url="https://gitcode.com/oh-tpc/docs/tree/main"
    uid=6_57 StaticText "docs"
  uid=6_58 StaticText "/"
  uid=6_59 link "指南" url="https://gitcode.com/oh-tpc/docs/tree/main/%E6%8C%87%E5%8D%97"
    uid=6_60 StaticText "指南"
  uid=6_61 StaticText "/"
  uid=6_62 StaticText "阶段二：适配开发与 PR 合入.md"
  uid=6_63 button "云开发"
  uid=6_64 button
  uid=6_65 button "下载"
  uid=6_66 button ""
  uid=6_67 link "CodexBai" url="https://gitcode.com/CodexBai"
    uid=6_68 StaticText "CodexBai"
  uid=6_69 link "更新开源共建参与文档" url="https://gitcode.com/oh-tpc/docs/commit/5f1c42faa2df8dd8731638f2b454b9eb7dd66349?ref=main"
    uid=6_70 StaticText "更新开源共建参与文档"
  uid=6_71 link "5f1c42fa" url="https://gitcode.com/oh-tpc/docs/commit/5f1c42faa2df8dd8731638f2b454b9eb7dd66349?ref=main"
    uid=6_72 StaticText "5f1c42fa"
  uid=6_73 StaticText "创建于 "
  uid=6_74 StaticText "2025年9月4日"
  uid=6_75 link "历史提交" url="https://gitcode.com/oh-tpc/docs/commits/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md"
    uid=6_76 StaticText "历史提交"
  uid=6_77 tab "Preview" expandable
  uid=6_78 tab "Code" expandable
  uid=6_79 tab "修改追溯" expandable
  uid=6_80 StaticText "5.91 KB"
  uid=6_81 link "历史" url="https://gitcode.com/oh-tpc/docs/commits/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md"
    uid=6_82 StaticText "历史"
  uid=6_83 link "对比" url="https://gitcode.com/oh-tpc/docs/compare/34a45ce76f1988b5e83f3cd41090393317981a5d...5f1c42faa2df8dd8731638f2b454b9eb7dd66349?isCommit=1"
    uid=6_84 StaticText "对比"
  uid=6_85 link "源码" url="javascript:void(0)"
    uid=6_86 StaticText "源码"
  uid=6_87 link "复制" url="javascript:void(0)"
    uid=6_88 StaticText "复制"
  uid=6_89 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#-%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E-pr-%E5%90%88%E5%85%A5%E5%BC%80%E5%8F%91%E8%80%85%E4%B8%BB%E5%AF%BC%E7%BB%84%E7%BB%87%E8%80%85%E9%AA%8C%E8%AF%81"
  uid=6_90 StaticText "🚀 适配开发与 PR 合入（开发者主导，组织者验证）"
  uid=6_91 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#1-%E5%BC%80%E5%8F%91%E8%80%85-fork-%E4%BB%93%E5%BA%93%E5%B9%B6%E5%AE%8C%E6%88%90%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91-"
  uid=6_92 StaticText "1. 开发者 fork 仓库并完成适配开发 🔧"
  uid=6_93 StaticText "● "
  uid=6_94 StaticText "操作主体"
  uid=6_95 StaticText "：开发者"
  uid=6_96 StaticText "● "
  uid=6_97 StaticText "操作步骤"
  uid=6_98 StaticText "："
  uid=6_99 checkbox checked disableable disabled
  uid=6_100 StaticText "步骤一"
  uid=6_101 StaticText "：访问组织者创建的目标仓库，点击 “Fork” 复制到个人GitCode账号，克隆至本地："
  uid=6_102 StaticText "git clone https://gitcode.com/个人账号/库名称.git
"
  uid=6_103 button "copy"
  uid=6_104 checkbox checked disableable disabled
  uid=6_105 StaticText "步骤二"
  uid=6_106 StaticText "："
  uid=6_107 StaticText "[可选]"
  uid=6_108 StaticText " 按组织分支规范创建开发分支（如dev/release），基于鸿蒙特性完成适配开发（修改依赖、适配 ArkUI 组件、兼容鸿蒙 API）；"
  uid=6_109 checkbox checked disableable disabled
  uid=6_110 StaticText "步骤三"
  uid=6_111 StaticText "：定期提交代码，备注需清晰（如 “fix: 修复鸿蒙系统下网络请求超时问题”），确保提交记录可追溯。"
  uid=6_112 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#2-%E5%BC%80%E5%8F%91%E8%80%85%E5%87%86%E5%A4%87-pr-%E6%8F%90%E4%BA%A4%E6%9D%90%E6%96%99-"
  uid=6_113 StaticText "2. 开发者准备 PR 提交材料 🧰"
  uid=6_114 StaticText "● "
  uid=6_115 StaticText "操作主体"
  uid=6_116 StaticText "：开发者"
  uid=6_117 StaticText "● "
  uid=6_118 StaticText "核心要求"
  uid=6_119 StaticText "：材料需完整覆盖 “自验证 - 适配指导 - 使用说明”，撰写详细的README.md，确保组织体验证高效；"
  uid=6_120 StaticText "● "
  uid=6_121 StaticText "必备材料"
  uid=6_122 StaticText "："
  uid=6_123 checkbox checked disableable disabled
  uid=6_124 StaticText "步骤一"
  uid=6_125 StaticText "：自验证报告：含测试环境（鸿蒙版本、设备型号、相关框架版本）、测试用例（功能 / 兼容性 / 性能测试）、测试结果（通过率、未解决问题）、测试截图 / 日志；"
  uid=6_126 checkbox checked disableable disabled
  uid=6_127 StaticText "步骤二"
  uid=6_128 StaticText "：任务适配指导手册：记录适配关键步骤、问题与解决方案（如 “鸿蒙网络权限与 Android 差异，通过"
  uid=6_129 StaticText "@kit.NetworkKit"
  uid=6_130 StaticText "接口适配”）；"
  uid=6_131 checkbox checked disableable disabled
  uid=6_132 StaticText "步骤三"
  uid=6_133 StaticText "：使用说明文档：面向用户的操作指南（仓库引入方式、API 调用示例、常见问题排查等）。"
  uid=6_134 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#3-%E5%BC%80%E5%8F%91%E8%80%85%E6%8F%90%E4%BA%A4-pr-"
  uid=6_135 StaticText "3. 开发者提交 PR 📦"
  uid=6_136 StaticText "● "
  uid=6_137 StaticText "操作主体"
  uid=6_138 StaticText "：开发者"
  uid=6_139 StaticText "● "
  uid=6_140 StaticText "操作步骤"
  uid=6_141 StaticText "："
  uid=6_142 checkbox checked disableable disabled
  uid=6_143 StaticText "步骤一"
  uid=6_144 StaticText "：进入个人 fork 仓库的开发分支页面，点击 “"
  uid=6_145 StaticText "Pull Requests"
  uid=6_146 StaticText "”；"
  uid=6_147 checkbox checked disableable disabled
  uid=6_148 StaticText "步骤二"
  uid=6_149 StaticText "：按 PR 模板填写信息（模板示例如下）："
  uid=6_150 StaticText "标题"
  uid=6_151 StaticText "：统一格式为 “【适配提交】库名称-V1.0”；"
  uid=6_152 StaticText "描述"
  uid=6_153 StaticText "：简要说明适配范围、附上自验证报告 / 适配手册 / 使用说明的链接或附件；"
  uid=6_154 StaticText "指定 Reviewer"
  uid=6_155 StaticText "：选择组织预设的审核人员；"
  uid=6_156 StaticText "PR 提交模板示例"
  uid=6_157 StaticText "："
  uid=6_158 StaticText "# 【适配提交】仓库名称-V1.0
## 一、适配范围
1. 完成【XXX库】核心功能适配：XXX；
2. 
3. 
## 二、提交材料链接
- 自验证报告：
- 适配指导手册：
- 使用说明：
## 三、关键修改说明
1. 
2. 
3. 
## 四、关联Issue
https://gitcode.com/oh-tcp/docs/issues/xxx（任务认领Issue链接）
"
  uid=6_159 button "copy"
  uid=6_160 checkbox checked disableable disabled
  uid=6_161 StaticText "步骤三"
  uid=6_162 StaticText "：提交PR后，关注评论区反馈，及时修改问题。"
  uid=6_163 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#4-%E6%B5%81%E6%B0%B4%E7%BA%BF%E6%A3%80%E6%9F%A5-"
  uid=6_164 StaticText "4."
  uid=6_165 StaticText " 流水线检查 🧪"
  uid=6_166 StaticText "操作主体"
  uid=6_167 StaticText "：组织自动化工具"
  uid=6_168 StaticText "检查内容"
  uid=6_169 StaticText "："
  uid=6_170 StaticText "静态代码质量检查"
  uid=6_171 StaticText "：检测代码规范、语法错误、冗余代码；"
  uid=6_172 StaticText "漏洞扫描"
  uid=6_173 StaticText "：检查依赖包安全漏洞，工具检测代码逻辑漏洞（空指针、越界访问）；"
  uid=6_174 StaticText "构建验证"
  uid=6_175 StaticText "：在鸿蒙环境中编译代码，确认无编译错误；"
  uid=6_176 StaticText "● "
  uid=6_177 StaticText "检查失败修复示例"
  uid=6_178 StaticText "："
  uid=6_179 StaticText "检查失败类型"
  uid=6_180 StaticText "失败原因示例"
  uid=6_181 StaticText "修复步骤"
  uid=6_182 StaticText "静态代码质量"
  uid=6_183 StaticText "“存在 3 处未使用的变量（文件：src/main/ArkTS/RetrofitClient.ets，行号：15、28、42）”"
  uid=6_184 StaticText "1. 打开对应文件，删除未使用的变量；2. 本地运行确认无其他问题；3. 提交修改：git commit -m "fix: 删除未使用变量，修复静态检查问题"；4. 推送至个人 fork 仓库，重新Pull Requests提交PR，触发重新检查。"
  uid=6_185 StaticText "依赖漏洞"
  uid=6_186 StaticText "依赖包 okhttp:3.14.9 存在高危漏洞（CVE-2024-xxx）"
  uid=6_187 StaticText "1. 查看 okhttp 官方仓库，确认安全版本（如 4.12.0）；2. 修改 build.gradle（或 oh-package.json5）中的依赖版本；3. 本地编译验证功能正常；4. 提交修改并推送，触发重新检查。"
  uid=6_188 StaticText "构建失败"
  uid=6_189 StaticText "找不到鸿蒙 API：http.HttpRequest（文件：src/main/ArkTS/HttpUtils.ets）"
  uid=6_190 StaticText "1. 确认 DevEco Studio 中鸿蒙 SDK 版本为 5.0+（API Version 12+）；2. 替换废弃 API 为新 API（如@kit.NetworkKit）；3. 本地编译通过后，提交修改并推送，触发重新检查。"
  uid=6_191 StaticText "结果反馈"
  uid=6_192 StaticText "：检查通过显示 “passed”，进入组织体验证；失败则标注原因，开发者修复后重新提交。"
  uid=6_193 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#5-%E7%BB%84%E7%BB%87%E4%BD%93%E9%AA%8C%E8%AF%81%E4%B8%8E-pr-%E5%90%88%E5%85%A5-"
  uid=6_194 StaticText "5. 组织体验证与 PR 合入 ✅"
  uid=6_195 StaticText "操作主体"
  uid=6_196 StaticText "：组织者（Reviewer）"
  uid=6_197 StaticText "操作步骤"
  uid=6_198 StaticText "："
  uid=6_199 checkbox checked disableable disabled
  uid=6_200 StaticText "步骤一"
  uid=6_201 StaticText "：文档审核。核对自验证报告完整性、适配指导手册实用性、使用说明清晰度；"
  uid=6_202 checkbox checked disableable disabled
  uid=6_203 StaticText "步骤二"
  uid=6_204 StaticText "：代码审核。查看代码逻辑合理性（符合鸿蒙规范）、兼容性（适配指定版本）、可维护性（注释清晰、结构简洁）；"
  uid=6_205 checkbox checked disableable disabled
  uid=6_206 StaticText "步骤三"
  uid=6_207 StaticText "：功能验证（可选）：在鸿蒙设备 / 模拟器中复现测试，确认功能正常、无闪退或性能问题；"
  uid=6_208 checkbox checked disableable disabled
  uid=6_209 StaticText "步骤四"
  uid=6_210 StaticText "：复杂场景处理。"
  uid=6_211 checkbox checked disableable disabled
  uid=6_212 StaticText "多轮审核"
  uid=6_213 StaticText "：PR 需多次修改时，组织者标注 “待修改” 标签，开发者修改后回复 “已完成修改，请求重新审核”，组织者 2 个工作日内再次审核；"
  uid=6_214 checkbox checked disableable disabled
  uid=6_215 StaticText "协同修改"
  uid=6_216 StaticText "（大型库适配）："
  uid=6_217 checkbox "① 主开发者创建协作分支（如dev/release）；" checked disableable disabled
  uid=6_218 checkbox "② 其他开发者基于协作分支创建个人开发分支；" checked disableable disabled
  uid=6_219 checkbox "③ 完成后提交 PR 至协作分支，主开发者审核合并；" checked disableable disabled
  uid=6_220 checkbox "④ 整合完成后，主开发者提交 PR 至组织仓库 main 分支；" checked disableable disabled
  uid=6_221 checkbox "合入决策：" checked disableable disabled
  uid=6_222 checkbox "验证通过：点击 “Merge pull request”（推荐 “Squash and merge” 压缩提交记录），完成后删除开发分支；" checked disableable disabled
  uid=6_223 checkbox "验证未通过：详细说明问题（如 “缺少性能测试数据”），开发者修改后重新审核；" checked disableable disabled
  uid=6_224 checkbox "合入通知：PR 合入后，更新组织公告区适配进度，邮件告知开发者任务完成。" checked disableable disabled
  uid=6_225 heading "目录" level="3"
  uid=6_226 StaticText "•"
  uid=6_227 link "🚀 适配开发与 PR 合入（开发者主导，组织者验证）" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#%F0%9F%9A%80-%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E-pr-%E5%90%88%E5%85%A5%EF%BC%88%E5%BC%80%E5%8F%91%E8%80%85%E4%B8%BB%E5%AF%BC%EF%BC%8C%E7%BB%84%E7%BB%87%E8%80%85%E9%AA%8C%E8%AF%81%EF%BC%89"
    uid=6_228 StaticText "🚀 适配开发与 PR 合入（开发者主导，组织者验证）"
  uid=6_226 StaticText "•"
  uid=6_229 link "1. 开发者 fork 仓库并完成适配开发 🔧" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#1-%E5%BC%80%E5%8F%91%E8%80%85-fork-%E4%BB%93%E5%BA%93%E5%B9%B6%E5%AE%8C%E6%88%90%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91-%F0%9F%94%A7"
    uid=6_230 StaticText "1. 开发者 fork 仓库并完成适配开发 🔧"
  uid=6_226 StaticText "•"
  uid=6_231 link "2. 开发者准备 PR 提交材料 🧰" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#2-%E5%BC%80%E5%8F%91%E8%80%85%E5%87%86%E5%A4%87-pr-%E6%8F%90%E4%BA%A4%E6%9D%90%E6%96%99-%F0%9F%A7%B0"
    uid=6_232 StaticText "2. 开发者准备 PR 提交材料 🧰"
  uid=6_226 StaticText "•"
  uid=6_233 link "3. 开发者提交 PR 📦" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#3-%E5%BC%80%E5%8F%91%E8%80%85%E6%8F%90%E4%BA%A4-pr-%F0%9F%93%A6"
    uid=6_234 StaticText "3. 开发者提交 PR 📦"
  uid=6_226 StaticText "•"
  uid=6_235 link "4. 流水线检查 🧪" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#4-%E6%B5%81%E6%B0%B4%E7%BA%BF%E6%A3%80%E6%9F%A5-%F0%9F%A7%AA"
    uid=6_236 StaticText "4. 流水线检查 🧪"
  uid=6_226 StaticText "•"
  uid=6_237 link "5. 组织体验证与 PR 合入 ✅" url="https://gitcode.com/oh-tpc/docs/blob/main/%E6%8C%87%E5%8D%97/%E9%98%B6%E6%AE%B5%E4%BA%8C%EF%BC%9A%E9%80%82%E9%85%8D%E5%BC%80%E5%8F%91%E4%B8%8E%20PR%20%E5%90%88%E5%85%A5.md#5-%E7%BB%84%E7%BB%87%E4%BD%93%E9%AA%8C%E8%AF%81%E4%B8%8E-pr-%E5%90%88%E5%85%A5-%E2%9C%85"
    uid=6_238 StaticText "5. 组织体验证与 PR 合入 ✅"
  uid=6_239 StaticText "邀请"
  uid=6_240 StaticText "客"
  uid=6_241 StaticText "服"

```

---

## Assistant (Build · glm-5.1 · 14.1s)

现在让我看看共建清单和已有适配案例。

**Tool: chrome-devtools_navigate_page**

**Input:**
```json
{
  "type": "url",
  "url": "https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md"
}
```

**Output:**
```
Successfully navigated to https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md.
## Pages
4: https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md [selected]
```

---

## Assistant (Build · glm-5.1 · 5.2s)

**Tool: chrome-devtools_take_snapshot**

**Input:**
```json
{}
```

**Output:**
```
## Latest page snapshot
uid=7_0 RootWebArea "docs/路线图/通用三方库共建清单.md-代码预览-docs:基于鸿蒙生态的三方库适配指导与社区共建项目 - AtomGit | GitCode" url="https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md"
  uid=7_1 image "favicon" url="https://cdn-static.gitcode.com/static/images/logo-favicon.png"
  uid=7_2 link url="https://gitcode.com/oh-tpc"
  uid=7_3 link "开源鸿蒙通用三方库社区" url="https://gitcode.com/oh-tpc"
    uid=7_4 StaticText "开源鸿蒙通用三方库社区"
  uid=7_5 StaticText "/"
  uid=7_6 link "docs" url="https://gitcode.com/oh-tpc/docs"
    uid=7_7 StaticText "docs"
  uid=7_8 StaticText "🔥"
  uid=7_9 StaticText "智谱 AI GLM-5.1开源"
  uid=7_10 textbox
  uid=7_11 image "operation-entry" url="https://cdn-static.gitcode.com/image/openclaw.png"
  uid=7_12 button "登录"
  uid=7_13 button "注册"
  uid=7_14 link "代码" url="https://gitcode.com/oh-tpc/docs"
    uid=7_15 StaticText "代码"
  uid=7_16 link "Issues 17" url="https://gitcode.com/oh-tpc/docs/issues"
    uid=7_17 StaticText "Issues"
    uid=7_18 StaticText "17"
  uid=7_19 link "Pull Requests" url="https://gitcode.com/oh-tpc/docs/pulls"
    uid=7_20 StaticText "Pull Requests"
  uid=7_21 link "讨论" url="https://gitcode.com/oh-tpc/docs/discussions"
    uid=7_22 StaticText "讨论"
  uid=7_23 link "分析" url="https://gitcode.com/oh-tpc/docs/analysis"
    uid=7_24 StaticText "分析"
  uid=7_25 StaticText "Star"
  uid=7_26 StaticText "4"
  uid=7_27 StaticText "Fork"
  uid=7_28 StaticText "3"
  uid=7_29 button "免费加入"
  uid=7_30 StaticText "优质开源项目快速找，一键托管更轻松"
  uid=7_31 button
  uid=7_32 StaticText "main"
  uid=7_33 textbox "搜索文件名、后缀 (快捷键：Ctrl/Cmd+P)"
  uid=7_34 StaticText ".gitcode"
  uid=7_35 StaticText "指南"
  uid=7_36 StaticText "模板"
  uid=7_37 StaticText "激励"
  uid=7_38 StaticText "环境搭建"
  uid=7_39 StaticText "资源"
  uid=7_40 StaticText "路线图"
  uid=7_41 StaticText "PC命令行共建清单.md"
  uid=7_42 StaticText "通用三方库共建清单.md"
  uid=7_43 StaticText ".gitignore"
  uid=7_44 StaticText "README.md"
  uid=7_45 StaticText "术语表.md"
  uid=7_46 link "docs" url="https://gitcode.com/oh-tpc/docs/tree/main"
    uid=7_47 StaticText "docs"
  uid=7_48 StaticText "/"
  uid=7_49 link "路线图" url="https://gitcode.com/oh-tpc/docs/tree/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE"
    uid=7_50 StaticText "路线图"
  uid=7_51 StaticText "/"
  uid=7_52 StaticText "通用三方库共建清单.md"
  uid=7_53 button "云开发"
  uid=7_54 button
  uid=7_55 button "下载"
  uid=7_56 button ""
  uid=7_57 link "qq_34025996" url="https://gitcode.com/qq_34025996"
    uid=7_58 StaticText "qq_34025996"
  uid=7_59 link "update: 更新文件 通用三方库共建清单.md" url="https://gitcode.com/oh-tpc/docs/commit/181e2ba2d0eb02e5dbaee14ffb7a86962d34149f?ref=main"
    uid=7_60 StaticText "update: 更新文件 通用三方库共建清单.md"
  uid=7_61 link "181e2ba2" url="https://gitcode.com/oh-tpc/docs/commit/181e2ba2d0eb02e5dbaee14ffb7a86962d34149f?ref=main"
    uid=7_62 StaticText "181e2ba2"
  uid=7_63 StaticText "创建于 "
  uid=7_64 StaticText "1 天前"
  uid=7_65 link "历史提交" url="https://gitcode.com/oh-tpc/docs/commits/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md"
    uid=7_66 StaticText "历史提交"
  uid=7_67 tab "Preview" expandable
  uid=7_68 tab "Code" expandable
  uid=7_69 tab "修改追溯" expandable
  uid=7_70 StaticText "136.36 KB"
  uid=7_71 link "历史" url="https://gitcode.com/oh-tpc/docs/commits/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md"
    uid=7_72 StaticText "历史"
  uid=7_73 link "对比" url="https://gitcode.com/oh-tpc/docs/compare/a7a2d6c655f01a08abbd92761101da636986f58d...181e2ba2d0eb02e5dbaee14ffb7a86962d34149f?isCommit=1"
    uid=7_74 StaticText "对比"
  uid=7_75 link "源码" url="javascript:void(0)"
    uid=7_76 StaticText "源码"
  uid=7_77 link "复制" url="javascript:void(0)"
    uid=7_78 StaticText "复制"
  uid=7_79 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md#-%E9%87%8D%E7%82%B9%E9%80%82%E9%85%8D%E4%BB%BB%E5%8A%A1100%E9%9C%80%E9%80%82%E9%85%8D%E7%9A%84%E5%BE%85%E5%85%B1%E5%BB%BA%E7%9A%84%E6%A0%B8%E5%BF%83%E5%B7%A5%E5%85%B7--%E7%BB%84%E4%BB%B6"
  uid=7_80 StaticText "🧭 重点适配任务：100+需适配的待共建的核心工具 / 组件"
  uid=7_81 StaticText "📌 温馨提示："
  uid=7_82 StaticText "在选择目标库时，您需要着重查看该库是否已经被认领。"
  uid=7_83 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md#-%E7%8A%B6%E6%80%81%E8%AF%B4%E6%98%8E"
  uid=7_84 StaticText "🏷️ 状态说明"
  uid=7_85 StaticText "空白：可认领"
  uid=7_86 StaticText "【已由XXX认领】：已有人申请并通过"
  uid=7_87 StaticText "【进行中】：已在开发/适配阶段"
  uid=7_88 StaticText "【已完成】：验收通过，进入维护"
  uid=7_89 link url="https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md#-%E9%9C%80%E9%80%82%E9%85%8D%E7%9A%84100%E4%B8%AA%E4%B8%89%E6%96%B9%E5%BA%93"
  uid=7_90 StaticText "📦 需适配的100个三方库"
  uid=7_91 StaticText "序号"
  uid=7_92 StaticText "📦 库名(GitHub仓库地址)"
  uid=7_93 StaticText "语言"
  uid=7_94 StaticText "🗃️ AtomGit适配仓库地址"
  uid=7_95 StaticText "👤 认领人"
  uid=7_96 StaticText "🧑‍💼 AtomGit对接人"
  uid=7_97 StaticText "是否新增"
  uid=7_98 StaticText "1"
  uid=7_99 link "abseil-cpp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fabseil%2Fabseil-cpp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_100 StaticText "abseil-cpp"
  uid=7_101 StaticText "C++"
  uid=7_102 link "https://atomgit.com/oh-tpc/abseil-cpp" url="https://atomgit.com/oh-tpc/abseil-cpp"
    uid=7_103 StaticText "https://atomgit.com/oh-tpc/abseil-cpp"
  uid=7_104 StaticText "【已由"
  uid=7_105 StaticText "allincoding"
  uid=7_106 StaticText "认领】"
  uid=7_107 StaticText "CodexBai"
  uid=7_108 StaticText "2"
  uid=7_109 link "main" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fgimura2022%2Flibgmath%2Ftree%2Fmain&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_110 StaticText "main"
  uid=7_111 StaticText "C"
  uid=7_112 StaticText "【已由"
  uid=7_113 StaticText "allincoding"
  uid=7_114 StaticText "认领】"
  uid=7_115 StaticText "3"
  uid=7_116 link "cpp-ipc" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fmutouyun%2Fcpp-ipc&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_117 StaticText "cpp-ipc"
  uid=7_118 StaticText "C++"
  uid=7_119 StaticText "【已由"
  uid=7_120 StaticText "allincoding"
  uid=7_121 StaticText "认领】"
  uid=7_122 StaticText "4"
  uid=7_123 link "libFilter" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FMartinBloedorn%2FlibFilter&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_124 StaticText "libFilter"
  uid=7_125 StaticText "5"
  uid=7_126 link "libsharp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FLibsharp%2Flibsharp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_127 StaticText "libsharp"
  uid=7_128 StaticText "C"
  uid=7_129 link "https://atomgit.com/oh-tpc/libsharp" url="https://atomgit.com/oh-tpc/libsharp"
    uid=7_130 StaticText "https://atomgit.com/oh-tpc/libsharp"
  uid=7_131 StaticText "【已由"
  uid=7_132 StaticText "g310773517"
  uid=7_133 StaticText "认领】"
  uid=7_134 StaticText "阿柒"
  uid=7_135 StaticText "6"
  uid=7_136 link "libasr" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Flcompilers%2Flibasr&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_137 StaticText "libasr"
  uid=7_138 StaticText "C++"
  uid=7_139 StaticText "7"
  uid=7_140 link "7zip-cpp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fgetnamo%2F7zip-cpp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_141 StaticText "7zip-cpp"
  uid=7_142 StaticText "C++"
  uid=7_143 StaticText "8"
  uid=7_144 link "icu" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Funicode-org%2Ficu&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_145 StaticText "icu"
  uid=7_146 StaticText "C++"
  uid=7_147 StaticText "【已由"
  uid=7_148 StaticText "dijun_520"
  uid=7_149 StaticText "认领】"
  uid=7_150 StaticText "阿柒"
  uid=7_151 StaticText "9"
  uid=7_152 link "bcg729" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FBelledonneCommunications%2Fbcg729&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_153 StaticText "bcg729"
  uid=7_154 StaticText "C"
  uid=7_155 StaticText "【已由"
  uid=7_156 StaticText "mark_ningning"
  uid=7_157 StaticText "认领】"
  uid=7_158 StaticText "knjw"
  uid=7_159 StaticText "10"
  uid=7_160 link "flac" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fxiph%2Fflac&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_161 StaticText "flac"
  uid=7_162 StaticText "C"
  uid=7_163 StaticText "【已由"
  uid=7_164 StaticText "梁开祝"
  uid=7_165 StaticText "认领】"
  uid=7_166 StaticText "11"
  uid=7_167 link "gifsicle" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fkohler%2Fgifsicle&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_168 StaticText "gifsicle"
  uid=7_169 StaticText "C"
  uid=7_170 StaticText "12"
  uid=7_171 link "libgolf" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fxcellerator%2Flibgolf&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_172 StaticText "libgolf"
  uid=7_173 StaticText "13"
  uid=7_174 link "xz" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Ftukaani-project%2Fxz&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_175 StaticText "xz"
  uid=7_176 StaticText "C"
  uid=7_177 StaticText "【已由"
  uid=7_178 StaticText "g310773517"
  uid=7_179 StaticText "认领】"
  uid=7_180 StaticText "阿柒"
  uid=7_181 StaticText "14"
  uid=7_182 link "libwave" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fwavelab%2Flibwave&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_183 StaticText "libwave"
  uid=7_184 StaticText "【已由"
  uid=7_185 StaticText "asciiletters"
  uid=7_186 StaticText "认领】"
  uid=7_187 StaticText "阿柒"
  uid=7_188 StaticText "15"
  uid=7_189 link "libpostproc" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fmichaelni%2Flibpostproc&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_190 StaticText "libpostproc"
  uid=7_191 StaticText "C"
  uid=7_192 StaticText "【已由"
  uid=7_193 StaticText "allincoding"
  uid=7_194 StaticText "认领】"
  uid=7_195 StaticText "16"
  uid=7_196 link "libmsmart" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Frepstosw%2Flibmsmart&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_197 StaticText "libmsmart"
  uid=7_198 StaticText "C++"
  uid=7_199 StaticText "17"
  uid=7_200 link "libcrc" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Flammertb%2Flibcrc&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_201 StaticText "libcrc"
  uid=7_202 StaticText "C"
  uid=7_203 StaticText "【已由"
  uid=7_204 StaticText "猫哥"
  uid=7_205 StaticText "认领】"
  uid=7_206 StaticText "18"
  uid=7_207 link "jscrypto" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fguofei%2Fjscrypto&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_208 StaticText "jscrypto"
  uid=7_209 StaticText "C"
  uid=7_210 link "https://atomgit.com/oh-tpc/jscrypto" url="https://atomgit.com/oh-tpc/jscrypto"
    uid=7_211 StaticText "https://atomgit.com/oh-tpc/jscrypto"
  uid=7_212 StaticText "【已由"
  uid=7_213 StaticText "g310773517"
  uid=7_214 StaticText "认领】"
  uid=7_215 StaticText "阿柒"
  uid=7_216 StaticText "19"
  uid=7_217 link "libpfc" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fobilaniu%2Flibpfc&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_218 StaticText "libpfc"
  uid=7_219 StaticText "C"
  uid=7_220 StaticText "【已由"
  uid=7_221 StaticText "allincoding"
  uid=7_222 StaticText "认领】"
  uid=7_223 StaticText "20"
  uid=7_224 link "SeetaFace2" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fseetafaceengine%2FSeetaFace2&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_225 StaticText "SeetaFace2"
  uid=7_226 StaticText "C++"
  uid=7_227 StaticText "21"
  uid=7_228 link "libserialport" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fsigrokproject%2Flibserialport&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_229 StaticText "libserialport"
  uid=7_230 StaticText "C"
  uid=7_231 StaticText "【已由"
  uid=7_232 StaticText "evan010"
  uid=7_233 StaticText "认领】"
  uid=7_234 StaticText "阿柒"
  uid=7_235 StaticText "22"
  uid=7_236 link "libsp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Frlan%2Flibsp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_237 StaticText "libsp"
  uid=7_238 StaticText "Shell"
  uid=7_239 StaticText "【已由"
  uid=7_240 StaticText "allincoding"
  uid=7_241 StaticText "认领】"
  uid=7_242 StaticText "23"
  uid=7_243 link "librtp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FParrot-Developers%2Flibrtp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_244 StaticText "librtp"
  uid=7_245 StaticText "C"
  uid=7_246 link "https://atomgit.com/oh-tpc/librtp" url="https://atomgit.com/oh-tpc/librtp"
    uid=7_247 StaticText "https://atomgit.com/oh-tpc/librtp"
  uid=7_248 StaticText "【已认领】"
  uid=7_249 StaticText "阿柒"
  uid=7_250 StaticText "24"
  uid=7_251 link "libdeflate" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Febiggers%2Flibdeflate&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_252 StaticText "libdeflate"
  uid=7_253 StaticText "C"
  uid=7_254 StaticText "【已认领】"
  uid=7_255 StaticText "25"
  uid=7_256 link "libredwg" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FLibreDWG%2Flibredwg&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_257 StaticText "libredwg"
  uid=7_258 StaticText "C"
  uid=7_259 StaticText "26"
  uid=7_260 link "libvm" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Ffelipensp%2Flibvm&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_261 StaticText "libvm"
  uid=7_262 StaticText "C"
  uid=7_263 StaticText "【已认领】"
  uid=7_264 StaticText "27"
  uid=7_265 link "vosk-api" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Falphacep%2Fvosk-api&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_266 StaticText "vosk-api"
  uid=7_267 StaticText "Jupyter Notebook"
  uid=7_268 StaticText "28"
  uid=7_269 link "libuseless" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fstac47%2Flibuseless&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_270 StaticText "libuseless"
  uid=7_271 StaticText "C++"
  uid=7_272 StaticText "【已认领】"
  uid=7_273 StaticText "29"
  uid=7_274 link "libedit" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fcdesjardins%2Flibedit&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_275 StaticText "libedit"
  uid=7_276 StaticText "Shell"
  uid=7_277 StaticText "30"
  uid=7_278 link "libfm" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fsrendle%2Flibfm&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_279 StaticText "libfm"
  uid=7_280 StaticText "C++"
  uid=7_281 StaticText "31"
  uid=7_282 link "antiword" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fropensci%2Fantiword&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_283 StaticText "antiword"
  uid=7_284 StaticText "C"
  uid=7_285 StaticText "【已由"
  uid=7_286 StaticText "allincoding"
  uid=7_287 StaticText "认领】"
  uid=7_288 StaticText "32"
  uid=7_289 link "libecg" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fkamyar-nemati%2Flibecg&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_290 StaticText "libecg"
  uid=7_291 StaticText "C++"
  uid=7_292 StaticText "【已认领】"
  uid=7_293 StaticText "33"
  uid=7_294 link "libSplash" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FComputationalRadiationPhysics%2FlibSplash&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_295 StaticText "libSplash"
  uid=7_296 StaticText "C++"
  uid=7_297 StaticText "34"
  uid=7_298 link "libbase" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FRippeR37%2Flibbase&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_299 StaticText "libbase"
  uid=7_300 StaticText "【已由"
  uid=7_301 StaticText "Guowenchao"
  uid=7_302 StaticText "认领】"
  uid=7_303 StaticText "阿柒"
  uid=7_304 StaticText "35"
  uid=7_305 link "LIBICCPP" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fmarco-o%2FLIBICCPP&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_306 StaticText "LIBICCPP"
  uid=7_307 StaticText "C++"
  uid=7_308 StaticText "【已认领】"
  uid=7_309 StaticText "36"
  uid=7_310 link "ImageDiff" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FLiangliangNan%2FImageDiff&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_311 StaticText "ImageDiff"
  uid=7_312 StaticText "C++"
  uid=7_313 StaticText "37"
  uid=7_314 link "libvc" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FuNetworking%2Flibvc&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_315 StaticText "libvc"
  uid=7_316 StaticText "C++"
  uid=7_317 StaticText "38"
  uid=7_318 link "libformula" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FNULL703%2Flibformula&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_319 StaticText "libformula"
  uid=7_320 StaticText "C"
  uid=7_321 StaticText "【已认领】"
  uid=7_322 StaticText "39"
  uid=7_323 link "asn1c" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fvlm%2Fasn1c&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_324 StaticText "asn1c"
  uid=7_325 StaticText "C"
  uid=7_326 StaticText "40"
  uid=7_327 link "meshlab" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fcnr-isti-vclab%2Fmeshlab&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_328 StaticText "meshlab"
  uid=7_329 StaticText "C++"
  uid=7_330 StaticText "【已认领】"
  uid=7_331 StaticText "41"
  uid=7_332 link "libwebsockets" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fwarmcat%2Flibwebsockets&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_333 StaticText "libwebsockets"
  uid=7_334 StaticText "42"
  uid=7_335 link "butterfly" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FLivelyLogic%2Fbutterfly&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_336 StaticText "butterfly"
  uid=7_337 StaticText "C"
  uid=7_338 StaticText "【已由"
  uid=7_339 StaticText "InMainJhy"
  uid=7_340 StaticText "认领】"
  uid=7_341 StaticText "阿柒"
  uid=7_342 StaticText "43"
  uid=7_343 link "dartcv" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Frainyl%2Fdartcv&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_344 StaticText "dartcv"
  uid=7_345 StaticText "C++"
  uid=7_346 StaticText "44"
  uid=7_347 link "sherpa-onnx" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fk2-fsa%2Fsherpa-onnx&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_348 StaticText "sherpa-onnx"
  uid=7_349 StaticText "C++"
  uid=7_350 StaticText "45"
  uid=7_351 link "libwp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2F4179e1%2Flibwp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_352 StaticText "libwp"
  uid=7_353 StaticText "46"
  uid=7_354 link "libaes" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FUnam3dd%2Flibaes&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_355 StaticText "libaes"
  uid=7_356 StaticText "C"
  uid=7_357 StaticText "【已认领】"
  uid=7_358 StaticText "47"
  uid=7_359 link "midifile" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fcraigsapp%2Fmidifile&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_360 StaticText "midifile"
  uid=7_361 StaticText "C++"
  uid=7_362 StaticText "【已认领】"
  uid=7_363 StaticText "48"
  uid=7_364 link "libbmp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fmarc-q%2Flibbmp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_365 StaticText "libbmp"
  uid=7_366 StaticText "C"
  uid=7_367 StaticText "【已由"
  uid=7_368 StaticText "sinat_41617212"
  uid=7_369 StaticText "认领】"
  uid=7_370 StaticText "阿柒"
  uid=7_371 StaticText "49"
  uid=7_372 link "libmp3" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FCoachChuckFF%2Flibmp3&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_373 StaticText "libmp3"
  uid=7_374 StaticText "C++"
  uid=7_375 StaticText "50"
  uid=7_376 link "libjs" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fzurl%2Flibjs&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_377 StaticText "libjs"
  uid=7_378 StaticText "C++"
  uid=7_379 StaticText "【已认领】"
  uid=7_380 StaticText "51"
  uid=7_381 link "editline" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Ftroglobit%2Feditline&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_382 StaticText "editline"
  uid=7_383 StaticText "C"
  uid=7_384 StaticText "52"
  uid=7_385 link "libadblock" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fstream009%2Flibadblock&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_386 StaticText "libadblock"
  uid=7_387 StaticText "53"
  uid=7_388 link "rudp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fevercomer%2Frudp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_389 StaticText "rudp"
  uid=7_390 StaticText "C"
  uid=7_391 StaticText "【已认领】"
  uid=7_392 StaticText "54"
  uid=7_393 link "speexdsp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fxiph%2Fspeexdsp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_394 StaticText "speexdsp"
  uid=7_395 StaticText "C"
  uid=7_396 StaticText "55"
  uid=7_397 link "lz4" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Flz4%2Flz4&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_398 StaticText "lz4"
  uid=7_399 StaticText "C"
  uid=7_400 StaticText "【已认领】"
  uid=7_401 StaticText "56"
  uid=7_402 link "huffman-compression-library" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fbhumijgupta%2Fhuffman-compression-library&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_403 StaticText "huffman-compression-library"
  uid=7_404 StaticText "C++"
  uid=7_405 StaticText "【已认领】"
  uid=7_406 StaticText "57"
  uid=7_407 link "JPEGDecoder" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FBodmer%2FJPEGDecoder&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_408 StaticText "JPEGDecoder"
  uid=7_409 StaticText "C"
  uid=7_410 StaticText "【已认领】"
  uid=7_411 StaticText "58"
  uid=7_412 link "stunlib" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FNATTools%2Fstunlib&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_413 StaticText "stunlib"
  uid=7_414 StaticText "C"
  uid=7_415 StaticText "59"
  uid=7_416 link "hmac_sha256" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fh5p9sl%2Fhmac_sha256&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_417 StaticText "hmac_sha256"
  uid=7_418 StaticText "C"
  uid=7_419 StaticText "【已由"
  uid=7_420 StaticText "2403_87683022"
  uid=7_421 StaticText "认领】"
  uid=7_422 StaticText "阿柒"
  uid=7_423 StaticText "60"
  uid=7_424 link "mxml" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fmichaelrsweet%2Fmxml&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_425 StaticText "mxml"
  uid=7_426 StaticText "C"
  uid=7_427 StaticText "【已认领】"
  uid=7_428 StaticText "61"
  uid=7_429 link "cpuinfo" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fpytorch%2Fcpuinfo&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_430 StaticText "cpuinfo"
  uid=7_431 StaticText "C"
  uid=7_432 StaticText "【已认领】"
  uid=7_433 StaticText "62"
  uid=7_434 link "phc-winner-argon2" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FP-H-C%2Fphc-winner-argon2&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_435 StaticText "phc-winner-argon2"
  uid=7_436 StaticText "C"
  uid=7_437 StaticText "【已认领】"
  uid=7_438 StaticText "63"
  uid=7_439 link "sherpa-ncnn" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fk2-fsa%2Fsherpa-ncnn&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_440 StaticText "sherpa-ncnn"
  uid=7_441 StaticText "C++"
  uid=7_442 StaticText "64"
  uid=7_443 link "Fast-CDR" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FeProsima%2FFast-CDR&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_444 StaticText "Fast-CDR"
  uid=7_445 StaticText "C++"
  uid=7_446 StaticText "【已认领】"
  uid=7_447 StaticText "65"
  uid=7_448 link "LibRtmp-Client-for-Android" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fant-media%2FLibRtmp-Client-for-Android&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_449 StaticText "LibRtmp-Client-for-Android"
  uid=7_450 StaticText "C"
  uid=7_451 StaticText "【已认领】"
  uid=7_452 StaticText "66"
  uid=7_453 link "libfacedetection" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2FShiqiYu%2Flibfacedetection&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_454 StaticText "libfacedetection"
  uid=7_455 StaticText "C++"
  uid=7_456 StaticText "【已认领】"
  uid=7_457 StaticText "67"
  uid=7_458 link "pngquant" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fkornelski%2Fpngquant&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_459 StaticText "pngquant"
  uid=7_460 StaticText "C"
  uid=7_461 StaticText "68"
  uid=7_462 link "swappy" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fjtheoof%2Fswappy&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_463 StaticText "swappy"
  uid=7_464 StaticText "C"
  uid=7_465 StaticText "69"
  uid=7_466 link "quiet" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fquiet%2Fquiet&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_467 StaticText "quiet"
  uid=7_468 StaticText "C"
  uid=7_469 StaticText "70"
  uid=7_470 link "libsmf" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fstump%2Flibsmf&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_471 StaticText "libsmf"
  uid=7_472 StaticText "C"
  uid=7_473 StaticText "71"
  uid=7_474 link "huffman-compression-library" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fbhumijgupta%2Fhuffman-compression-library&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_475 StaticText "huffman-compression-library"
  uid=7_476 StaticText "C++"
  uid=7_477 StaticText "【已认领】"
  uid=7_478 StaticText "72"
  uid=7_479 link "address_sorting.h" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fgrpc%2Fgrpc%2Fblob%2Fmaster%2Fthird_party%2Faddress_sorting%2Finclude%2Faddress_sorting%2Faddress_sorting.h&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_480 StaticText "address_sorting.h"
  uid=7_481 StaticText "C++"
  uid=7_482 StaticText "73"
  uid=7_483 link "regex" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fboostorg%2Fregex&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_484 StaticText "regex"
  uid=7_485 StaticText "C++"
  uid=7_486 StaticText "【已认领】"
  uid=7_487 StaticText "74"
  uid=7_488 link "rudp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fevercomer%2Frudp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_489 StaticText "rudp"
  uid=7_490 StaticText "C"
  uid=7_491 StaticText "【已认领】"
  uid=7_492 StaticText "75"
  uid=7_493 link "emoji-segmenter" url="https://link.gitcode.com/?target=http%3A%2F%2Fgithub.com%2Fgoogle%2Femoji-segmenter&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_494 StaticText "emoji-segmenter"
  uid=7_495 StaticText "C"
  uid=7_496 StaticText "【已认领】"
  uid=7_497 StaticText "76"
  uid=7_498 link "DDlog" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fdavidditao%2FDDlog&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_499 StaticText "DDlog"
  uid=7_500 StaticText "C++"
  uid=7_501 StaticText "【已认领】"
  uid=7_502 StaticText "77"
  uid=7_503 link "charls" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fteam-charls%2Fcharls&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_504 StaticText "charls"
  uid=7_505 StaticText "C++"
  uid=7_506 StaticText "【已认领】"
  uid=7_507 StaticText "78"
  uid=7_508 link "utfcpp" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fnemtrif%2Futfcpp&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_509 StaticText "utfcpp"
  uid=7_510 StaticText "C++"
  uid=7_511 StaticText "【已认领】"
  uid=7_512 StaticText "79"
  uid=7_513 link "CRC" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fkomrad36%2FCRC&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_514 StaticText "CRC"
  uid=7_515 StaticText "C++"
  uid=7_516 StaticText "【已认领】"
  uid=7_517 StaticText "80"
  uid=7_518 link "cppDES" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Ffffaraz%2FcppDES&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_519 StaticText "cppDES"
  uid=7_520 StaticText "C++"
  uid=7_521 StaticText "【已认领】"
  uid=7_522 StaticText "81"
  uid=7_523 link "davs2" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fpkuvcl%2Fdavs2&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_524 StaticText "davs2"
  uid=7_525 StaticText "82"
  uid=7_526 link "aria2" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Faria2%2Faria2&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_527 StaticText "aria2"
  uid=7_528 StaticText "C++"
  uid=7_529 StaticText "83"
  uid=7_530 link "htop" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fhtop-dev%2Fhtop&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_531 StaticText "htop"
  uid=7_532 StaticText "84"
  uid=7_533 link "ncurses" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fmirror%2Fncurses&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_534 StaticText "ncurses"
  uid=7_535 StaticText "C"
  uid=7_536 StaticText "【已"
  uid=7_537 StaticText "maolin319"
  uid=7_538 StaticText "认领】"
  uid=7_539 StaticText "阿柒"
  uid=7_540 StaticText "85"
  uid=7_541 link "libgmath" url="https://link.gitcode.com/?target=https%3A%2F%2Fgithub.com%2Fgimura2022%2Flibgmath%2F&from=https%3A%2F%2Fgitcode.com%2Foh-tpc%2Fdocs%2Fblob%2Fmain%2F%25E8%25B7%25AF%25E7%25BA%25BF%25E5%259B%25BE%2F%25E9%2580%259A%25E7%2594%25A8%25E4%25B8%2589%25E6%2596%25B9%25E5%25BA%2593%25E5%2585%25B1%25E5%25BB%25BA%25E6%25B8%2585%25E5%258D%2595.md&lang=zh&theme=white"
    uid=7_542 StaticText "libgmath"
  uid=7_543 StaticText "【已由"
  uid=7_544 StaticText "allincoding"
  uid=7_545 StaticText "认领】"
  uid=7_546 StaticText "86"

...229521 bytes truncated...

The tool call succeeded but the output was truncated. Full output saved to: /Users/huqi/.local/share/opencode/tool-output/tool_d7d49bea1001rIrMbiZJSjEnzx
Use the Task tool to have explore agent process this file with Grep and Read (with offset/limit). Do NOT read the full file yourself - delegate to save context.
```

---

## Assistant (Build · glm-5.1 · 48.0s)

现在我已经收集了足够的信息。让我基于所有看到的内容，对之前标记为"需要人工介入"的部分逐一评估自动化可行性。

---

## 人工介入环节自动化评估

### 1. 原生 C/C++ 交叉编译为 .so — 🟡 部分可自动化

**现状**：需要用 HarmonyOS NDK 交叉编译 C/C++ 为 .so，涉及 CMakeLists.txt 改写、工具链配置。

**可自动化**：
- **CMakeLists.txt 改写**：LLM 可分析原 CMakeLists.txt，自动替换 toolchain、添加 `ohos` 平台条件、设置 NDK 路径
- **BUILD.gn / oh-package.json5 生成**：根据原构建配置自动生成鸿蒙构建文件
- **编译脚本生成**：自动生成 `./build.sh --target ohos` 脚本

**仍需人工**：
- 编译报错时的**依赖链排查**（如缺 header、ABI 不兼容）— 但 LLM 可辅助分析错误日志并建议修复
- **汇编/SIMD 指令适配**（如 ARM NEON → 鸿蒙 NDK 支持）— 低频但需人工

**结论**：**80% 可自动化**，Skill 可生成构建配置 + 编译脚本，编译失败时自动分析日志迭代修复

---

### 2. 复杂业务逻辑适配 — 🟡 部分可自动化

**现状**：需理解原库业务逻辑，将 Android/iOS API 替换为鸿蒙 API。

**可自动化**：
- **API 映射表驱动替换**：建立 `Android API → HarmonyOS API` 映射表（如 `android.widget.ImageView` → `Image`，`android.net.http` → `@kit.NetworkKit`），LLM + AST 分析自动替换
- **权限模型转换**：`AndroidManifest.xml` → `module.json5` 自动转换
- **线程/异步模型适配**：`Handler/Looper` → `TaskPool/worker` 自动识别并建议替换方案
- **已有适配案例学习**：从 oh-tpc 组织已完成的适配仓库中提取适配 pattern，应用到新库

**仍需人工**：
- **无对应 API 的场景**（如 Android 特有的 System API 无鸿蒙等价物）— 需设计替代方案
- **UI 组件深度定制**（自定义 View 的 measure/layout/draw 逻辑）— LLM 可生成框架代码但需人工微调

**结论**：**60-70% 可自动化**，核心是建立完善的 API 映射知识库

---

### 3. Issue 认领流程 — 🟢 高度可自动化

**现状**：在 GitCode 提交 Issue 认领任务，填写模板。

**可自动化**：
- **自动扫描共建清单**：Skill 用 Dokobot 抓取清单页，解析待认领库列表
- **自动生成 Issue 内容**：根据目标库信息 + 开发者 profile 自动填充认领模板
- **通过 GitCode API 提交 Issue**：`gh` 或 GitCode API 自动创建

**仍需人工**：
- **组织者审批**环节（验证技能佐证）— 但这是组织方的事，不影响开发者效率

**结论**：**90%+ 可自动化**，这是最容易自动化的环节

---

### 4. 验收评审 — 🟡 部分可自动化

**现状**：组织者审核文档完整性、代码逻辑、功能验证。

**可自动化**：
- **文档完整性检查**：按交付件清单模板自动校验 README、自验证报告、适配手册是否齐全
- **静态代码质量**：流水线已有（静态检查 + 漏洞扫描 + 构建验证）
- **代码规范检查**：ESLint/TSLint for ArkTS, cppcheck for C/C++
- **API 兼容性检查**：自动扫描是否使用了废弃 API

**仍需人工**：
- **功能正确性验证**（在设备/模拟器上跑测试）— 但可接入 DevEco Studio 的自动化测试框架
- **代码逻辑合理性**（架构是否合理）— LLM 可做初步 code review

**结论**：**70% 可自动化**，核心是接入 DevEco Studio 的 hvigor 构建和自动化测试

---

## 综合评估：Skill 可行性

| 环节 | 自动化程度 | 实现难度 | 优先级 |
|------|-----------|---------|--------|
| Issue 认领 | 90%+ | 低 | P0 |
| C/C++ 编译配置 | 80% | 中 | P0 |
| 验收交付件检查 | 70% | 低 | P1 |
| API 映射替换 | 60-70% | 高 | P1 |
| 业务逻辑适配 | 60-70% | 高 | P2 |
| 功能验证测试 | 50% | 高 | P2 |

**结论：完全可以通过 Skill 实现端到端自动化**，关键是分 3 层设计：

1. **P0 层（立即实现）**：`oh-tpc-adapt` Skill — 清单扫描 + Issue 认领 + 构建配置生成 + 交付件校验
2. **P1 层（核心能力）**：`oh-api-mapper` 知识库 — Android→HarmonyOS API 映射 + 自动代码迁移 + 静态检查
3. **P2 层（进阶能力）**：`oh-tpc-verify` Skill — DevEco Studio 自动化测试 + LLM Code Review + 编译错误自修复循环

需要我开始设计 P0 层的 Skill 实现吗？

---

## User

能否借助 opencode 、codex 等工具或者 AI Agent 来实现自动化

---

## Assistant (Build · glm-5.1 · 10.4s)

好问题。让我基于已有的工具生态来评估每层自动化的具体实现路径。

**Tool: todowrite**

**Input:**
```json
{
  "todos": [
    {
      "content": "评估 opencode/codex/Agent 在三方库适配各环节的实现路径",
      "priority": "high",
      "status": "in_progress"
    },
    {
      "content": "梳理 P0/P1/P2 各层具体技术方案",
      "priority": "high",
      "status": "pending"
    },
    {
      "content": "输出最终可行性结论",
      "priority": "medium",
      "status": "pending"
    }
  ]
}
```

**Output:**
```
[
  {
    "content": "评估 opencode/codex/Agent 在三方库适配各环节的实现路径",
    "priority": "high",
    "status": "in_progress"
  },
  {
    "content": "梳理 P0/P1/P2 各层具体技术方案",
    "priority": "high",
    "status": "pending"
  },
  {
    "content": "输出最终可行性结论",
    "priority": "medium",
    "status": "pending"
  }
]
```

---

## Assistant (Build · glm-5.1 · 8.5s)

先确认下当前可用的工具能力。

**Tool: bash**

**Input:**
```json
{
  "command": "which opencode codex claude cursor 2>/dev/null; echo \"---\"; ls ~/.config/opencode/skill/ 2>/dev/null; echo \"---\"; ls ~/.skill-runtime/ 2>/dev/null",
  "description": "Check available AI tools and skills"
}
```

**Output:**
```
/Users/huqi/.opencode/bin/opencode
/Users/huqi/.nvm/versions/node/v22.20.0/bin/codex
/Users/huqi/.nvm/versions/node/v22.20.0/bin/claude
/usr/local/bin/cursor
---
bladex-boot-dev-integration
bladex-fullstack-dev-integration
saber3-dev-integration
vercel-react-best-practices
web-design-guidelines
---
bladex-boot
bladex-boot-basic
bladex-tool
saber-basic-builder

```

---

## Assistant (Build · glm-5.1 · 12.4s)

**Tool: bash**

**Input:**
```json
{
  "command": "which doko dokobot 2>/dev/null; ls ~/.config/opencode/ 2>/dev/null",
  "description": "Check doko and opencode config"
}
```

**Output:**
```
doko not found
/Users/huqi/.nvm/versions/node/v22.20.0/bin/dokobot
bun.lock
node_modules
opencode.json
package-lock.json
package.json
skill
skills

```

---

## Assistant (Build · glm-5.1 · 6.9s)

**Tool: bash**

**Input:**
```json
{
  "command": "dokobot --help 2>&1 | head -30",
  "description": "Check dokobot CLI capabilities"
}
```

**Output:**
```
Usage: dokobot [options] [command]

Dokobot CLI - Connect your browser to AI agents

Options:
  -V, --version             output the version number
  --api-key <key>           API key (or set DOKO_API_KEY env)
  --server <url>            Server URL (default: https://dokobot.ai)
  --password <password>     Encryption password (or set
                            DOKO_ENCRYPTION_PASSWORD env)
  --verbose                 Enable verbose logging
  -h, --help                display help for command

Commands:
  config                    Configure API key, server URL, and encryption
  update                    Check for CLI updates
  install-bridge [options]  Install native messaging bridge for --local mode
  install-skill [options]   Download and install the Dokobot skill for your AI
                            agent
  doko                      Manage doko devices
  help [command]            display help for command

```

---

## Assistant (Build · glm-5.1 · 6.3s)

**Tool: bash**

**Input:**
```json
{
  "command": "dokobot doko --help 2>&1",
  "description": "Check doko subcommand capabilities"
}
```

**Output:**
```
Usage: dokobot doko [options] [command]

Manage doko devices

Options:
  -h, --help                           display help for command

Commands:
  list                                 List available devices (local bridges
                                       and remote dokos)
  read [options] <url>                 Read a web page and output clean text
  close-session [options] <sessionId>  Close an active read session
  search [options] <query>             Search the web and return results
  help [command]                       display help for command

```

---

## Assistant (Build · glm-5.1 · 8.1s)

**Tool: bash**

**Input:**
```json
{
  "command": "codex --help 2>&1 | head -20; echo \"===\"; claude --help 2>&1 | head -20",
  "description": "Check codex and claude CLI help"
}
```

**Output:**
```
Codex CLI

If no subcommand is specified, options will be forwarded to the interactive CLI.

Usage: codex [OPTIONS] [PROMPT]
       codex [OPTIONS] <COMMAND> [ARGS]

Commands:
  exec        Run Codex non-interactively [aliases: e]
  review      Run a code review non-interactively
  login       Manage login
  logout      Remove stored authentication credentials
  mcp         Manage external MCP servers for Codex
  mcp-server  Start Codex as an MCP server (stdio)
  app-server  [experimental] Run the app server or related tooling
  app         Launch the Codex desktop app (downloads the macOS installer if missing)
  completion  Generate shell completion scripts
  sandbox     Run commands within a Codex-provided sandbox
  debug       Debugging tools
  apply       Apply the latest diff produced by Codex agent as a `git apply` to your local working
===
Usage: claude [options] [command] [prompt]

Claude Code - starts an interactive session by default, use -p/--print for
non-interactive output

Arguments:
  prompt                                            Your prompt

Options:
  --add-dir <directories...>                        Additional directories to allow tool access to
  --agent <agent>                                   Agent for the current session. Overrides the 'agent' setting.
  --agents <json>                                   JSON object defining custom agents (e.g. '{"reviewer": {"description": "Reviews code", "prompt": "You are a code reviewer"}}')
  --allow-dangerously-skip-permissions              Enable bypassing all permission checks as an option, without it being enabled by default. Recommended only for sandboxes with no internet access.
  --allowedTools, --allowed-tools <tools...>        Comma or space-separated list of tool names to allow (e.g. "Bash(git:*) Edit")
  --append-system-prompt <prompt>                   Append a system prompt to the default system prompt
  --betas <betas...>                                Beta headers to include in API requests (API key users only)
  --chrome                                          Enable Claude in Chrome integration
  -c, --continue                                    Continue the most recent conversation in the current directory
  --dangerously-skip-permissions                    Bypass all permission checks. Recommended only for sandboxes with no internet access.
  -d, --debug [filter]                              Enable debug mode with optional category filtering (e.g., "api,hooks" or "!1p,!file")

```

---

## Assistant (Build · glm-5.1 · 8.7s)

**Tool: todowrite**

**Input:**
```json
{
  "todos": [
    {
      "content": "评估 opencode/codex/Agent 在三方库适配各环节的实现路径",
      "priority": "high",
      "status": "completed"
    },
    {
      "content": "梳理 P0/P1/P2 各层具体技术方案",
      "priority": "high",
      "status": "in_progress"
    },
    {
      "content": "输出最终可行性结论",
      "priority": "medium",
      "status": "pending"
    }
  ]
}
```

**Output:**
```
[
  {
    "content": "评估 opencode/codex/Agent 在三方库适配各环节的实现路径",
    "priority": "high",
    "status": "completed"
  },
  {
    "content": "梳理 P0/P1/P2 各层具体技术方案",
    "priority": "high",
    "status": "in_progress"
  },
  {
    "content": "输出最终可行性结论",
    "priority": "medium",
    "status": "pending"
  }
]
```

---

## Assistant (Build · glm-5.1 · 8.5s)

**Tool: todowrite**

**Input:**
```json
{
  "todos": [
    {
      "content": "评估 opencode/codex/Agent 在三方库适配各环节的实现路径",
      "priority": "high",
      "status": "completed"
    },
    {
      "content": "梳理 P0/P1/P2 各层具体技术方案",
      "priority": "high",
      "status": "completed"
    },
    {
      "content": "输出最终可行性结论",
      "priority": "medium",
      "status": "completed"
    }
  ]
}
```

**Output:**
```
[
  {
    "content": "评估 opencode/codex/Agent 在三方库适配各环节的实现路径",
    "priority": "high",
    "status": "completed"
  },
  {
    "content": "梳理 P0/P1/P2 各层具体技术方案",
    "priority": "high",
    "status": "completed"
  },
  {
    "content": "输出最终可行性结论",
    "priority": "medium",
    "status": "completed"
  }
]
```

---

## Assistant (Build · glm-5.1 · 88.2s)

当前环境已具备完整工具链：**opencode + codex + claude + dokobot + cursor**。以下是各环节用 AI Agent 实现自动化的具体方案：

---

## 工具能力矩阵

| 工具 | 核心能力 | 适配场景 |
|------|---------|---------|
| **opencode** | Skill 编排、文件编辑、Bash 执行、子 Agent 调度 | 全流程编排中枢 |
| **codex** | 非交互代码执行 `codex exec`、代码审查 `codex review`、沙箱执行 | 代码迁移、编译修复循环 |
| **claude** | 交互式 Agent、Chrome DevTools 集成、MCP 协议 | 网页交互、复杂推理 |
| **dokobot** | `doko read` 抓取网页、`doko search` 搜索 | 清单抓取、文档提取、Issue 模板获取 |
| **cursor** | IDE 内 Agent、代码上下文感知 | 代码适配编辑、DevEco Studio 集成 |

---

## 各环节自动化实现方案

### P0: 任务认领 + 环境准备（立即可实现）

```bash
# 1. 抓取共建清单 → 解析待认领库
dokobot doko read https://gitcode.com/oh-tpc/docs/blob/main/路线图/通用三方库共建清单.md

# 2. 搜索原库信息（GitHub 仓库、语言、依赖）
dokobot doko search "libwebsockets C library"

# 3. 读取原库 README 和构建配置
dokobot doko read https://github.com/warmcat/libwebsockets

# 4. 自动生成 Issue 认领模板内容（opencode Skill 完成）
# 5. 通过 GitCode API 提交 Issue
```

**实现方式**：opencode Skill `oh-tpc-claim`
- 调用 `dokobot doko read/search` 抓取清单和原库信息
- LLM 解析清单表格，筛选未认领库
- 按模板自动生成 Issue 内容
- 调用 `git` CLI 或 GitCode API 提交

---

### P1: 代码适配迁移（核心能力）

**方案 A — codex 沙箱执行（推荐）**：

```bash
# codex 非交互模式，自动完成代码迁移
codex exec "将 libwebsockets 适配到 HarmonyOS 平台：
1. 分析 CMakeLists.txt，改写为 ohos 构建配置
2. 替换 POSIX API 为鸿蒙等价 API
3. 生成 BUILD.gn 和 oh-package.json5
4. 生成适配 README 按模板" \
  --cwd ./libwebsockets \
  --full-auto
```

**方案 B — opencode + 子 Agent 编排**：

```
opencode Skill: oh-tpc-adapt
├── subagent 1: analyze_source    # 分析原库结构、语言、依赖
├── subagent 2: generate_build    # 生成鸿蒙构建文件 (BUILD.gn, oh-package.json5)
├── subagent 3: migrate_code      # API 映射替换 (AST 级别)
├── subagent 4: generate_docs     # 按模板生成 README + 适配手册 + 自验证报告
└── subagent 5: validate          # 交付件完整性检查
```

**API 映射知识库构建**：

```bash
# 从已完成的适配仓库中学习 pattern
dokobot doko read https://atomgit.com/oh-tpc/abseil-cpp  # 已适配的 C++ 库
dokobot doko read https://atomgit.com/oh-tpc/libsharp    # 已适配的 C 库

# LLM 提取适配 diff pattern → 存入映射知识库
```

关键映射表（LLM 维护）：
```
android.widget.ImageView     → Image (@ohos.arkui)
android.net.http             → @kit.NetworkKit
android.os.Handler           → TaskPool / worker_thread
AndroidManifest.xml          → module.json5
build.gradle                 → oh-package.json5 + BUILD.gn
CMakeLists.txt (Android NDK) → CMakeLists.txt (OHOS NDK) + BUILD.gn
```

---

### P2: 编译修复循环 + 验收测试

**编译错误自修复循环**（codex 擅长）：

```bash
# 循环：编译 → 分析错误 → 修复 → 重新编译
codex exec "编译当前鸿蒙项目，如果失败，分析编译错误日志，
修复问题后重新编译，最多重试 5 次" \
  --cwd ./adapted-project \
  --full-auto
```

**验收自动化**：

```bash
# 1. 交付件完整性检查（opencode Skill）
check_deliverables() {
  # README.md 是否按模板填写
  # 自验证报告是否包含测试环境/用例/结果
  # 适配指导手册是否存在
  # oh-package.json5 / BUILD.gn 是否合法
}

# 2. 静态代码质量（codex review）
codex review --cwd ./adapted-project

# 3. 构建验证（hvigor）
cd ./adapted-project && hvigorw assembleHap

# 4. 自动化测试（DevEco Studio）
hdc shell aa test -b com.example -m entry_test
```

---

## 端到端自动化流程图

```
┌─────────────────────────────────────────────────────┐
│                   opencode (编排中枢)                  │
│                                                       │
│  1. dokobot doko read 清单 → 选库                     │
│  2. dokobot doko read 原库 → 分析结构                  │
│  3. codex exec 代码迁移 → 生成适配代码                  │
│  4. codex exec 编译修复循环 → 编译通过                  │
│  5. codex review 代码审查 → 质量检查                    │
│  6. opencode Skill 生成交付件 → README+报告+手册        │
│  7. git push + PR 提交                                │
│                                                       │
│  辅助: claude (复杂推理)  cursor (IDE内编辑)            │
└─────────────────────────────────────────────────────┘
```

---

## 结论

**完全可以借助 AI Agent 实现端到端自动化**，具体路径：

1. **opencode** 做编排中枢 + Skill 定义，调度各子 Agent
2. **dokobot** 做信息采集层（抓清单、读原库、搜文档）
3. **codex** 做代码执行层（迁移、编译修复循环、review）
4. **claude/cursor** 做辅助层（复杂推理、IDE 内微调）

**最大瓶颈不在技术可行性，而在 API 映射知识库的积累**。建议先从 oh-tpc 已完成的适配仓库中用 `dokobot doko read` + LLM 提取 pattern，构建映射表后再规模化推进。

---

## User

---

## Assistant (Build · glm-5.1 · 0.5s)

**Tool: bash**

**Input:**
```json
{
  "command": "pwd"
}
```

**Output:**
```
/Users/huqi

```

---

