# 🛸 Re: TeleVIP · Bugs & Features
*14 Nov 2026 · latest release **1.5.90** · 1.6 (Premium) built as a draft, not released yet*

> 🟢 fixed (in the version shown) · 🟡 fixed or built, in the next release · 🟣 retest · 🟠 needs details · 🔴 open · ⏸️ parked · ⚪ not planned · 💎 Premium
> Fixed bugs and added features are listed under ✅ Done at the bottom. Bugs fixed two or more releases ago are removed.

---

## 🐞 Bugs

### 🔁 Reported more than once · kept on top and investigated until fixed
| | # | Bug | Reporter |
|:-:|:-:|---|---|
| 🟣 | B16 | Download Speed Boost has no effect (3 MB/s). Cause: the boost works in the app, but Telegram's servers slow accounts without Premium, which no app can lift. 1.5.88 shipped a note, a log line and an automatic back-off · **still to measure whether the boost helps when it isn't server-capped** (not measurable on the emulator, its network is too slow; needs a phone) | FS bot, group |
| 🟣 | B58 | Save on a view-once **round video** message: fixed in 1.5.90 with the same code as view-once voice (tested), but a round video can't be recorded on the emulator · **to confirm on a phone**. The story part of B58 is fixed, see Done | Saved Messages, @sourtrace |

### Other bugs
| | # | Bug | Reporter |
|:-:|:-:|---|---|
| 🟡 | B55 | **Vector doesn't load any module into Telegram from Google Play.** Not caused by Re: TeleVIP, and nothing to fix in it. **Cause confirmed (14 Nov):** Play installs Telegram as a streamed "incremental" install, and Vector 3118 does not load modules into apps installed that way. Reproduced on the emulator, and confirmed on the test phone: after installing the same Telegram files back the normal way (data kept), Vector loads it and all hooks resolve. **For users:** install Telegram from telegram.org, or reinstall the Play build by hand; a later Play update can bring the problem back. Not checked whether 3080 differs. **Update 14 Nov:** the Debug build of the same Vector canary (3118) does load Telegram from Play, so it can be used until the Release build is fixed; asked again in the group ("why no support for Google Play Telegram 13.2.2"). Still to do: add the finding to our Vector report (#1089) | our test phone |
| 🟣 | B49 | Couldn't upload a photo or video when posting to the profile with Local Premium on → fixed in 1.5.88. Needs the reporter to confirm with a real post | nivorx1 |
| 🔴 | B38 | Videos with a quality picker keep downloading after you close them. Nothing in Re: TeleVIP keeps a download alive (checked the code again); still to compare with the module off on a channel that has such videos | group |
| 🔴 | B63 | In groups, messages already read still show as unread; "ghost mode has a small problem". Not looked at yet · need: which Hide seen switches are on, and the client | group |
| 🔴 | B61 | Text field freezes after editing a long paragraph: no more edits, no menu (video). Not reproduced yet; may be the keyboard · need: client, and whether it happens with the module off | Saved Messages |
| 🟠 | B60 | With Remove content-saving restrictions on, saving one photo saves three, and some videos must be saved two or three times. Telegram itself saves a whole album when you save one of its photos · need: client, and whether "Save to gallery" or auto-save is used | Melan cholia |
| 🟠 | B64 | Nagram 13.0.2: long screenshot stopped working "after installing the module" · need: does it work with the module off? | group |
| 🟠 | B44 | "No difference" on official Telegram 13.2.0. Waiting on a screenshot of what's missing | Kurchatovec |
| 🔴 | B51 | Folder tags and folder colours switch back off when folder settings are reopened (video, Telegram 13.2.1, Local Premium on). Cause: tags and colours are saved on Telegram's server, which refuses them without real Premium, so the next reload brings the old state back. Needs Local Premium to keep them on the phone itself; not in 1.5.90 | Saved Messages |
| 🟠 | B50 | LSPatch-patched Telegram can't get past the phone number step. Likely the patched app's signature; need to know if it also fails with the module off | A Emanuele |

### Waiting for a retest or details
| | # | Bug | Reporter |
|:-:|:-:|---|---|
| 🟠 | B14 | View-once media won't open after the sender deletes it; works in our test. Was it downloaded first? | Can |
| 🟠 | B15 | Voice-to-text fails; may be server-side Premium | group |
| 🟠 | B34 | "No effect on the X version": Telegram X (not supported) or Nagram X? | 晨 艺 |
| 🟠 | B48 | After a force stop, stories hide and then come back; hiding works only partly, not in the header | Arrtrozz |

---

## ✨ Features

### 🆓 Free
| | # | Feature |
|:-:|:-:|---|
| 🟡 | F3 | Ad blocking by keywords and links, on by default (the shared Chinese ad-link list is in it) · built in the 1.6 draft (#75) |

### 💎 Premium · 1.6
**1.6 plan:** the main Premium features come from our server and only work with a paid plan, on that plan's phones. Price $1.99/month or $19.99/year, one plan per phone (1–10 phones, add more later). All of the below is built in draft PR #75 and passes its tests; not released.

| | # | Feature |
|:-:|:-:|---|
| 🟡 | F4 | **Account creation date on profiles, from our server** · built (#75) |
| 🟡 | F73 | **Live ad and scam list**: updated by us on the dashboard, phones fetch it twice a day. The built-in free list stays free · built (#75) |
| 🟡 | F74 | **Encrypted cloud backup** of kept deleted messages and edit history: encrypted on the phone before upload, one backup per phone (up to 64 MB), by hand or daily, restore after a reinstall or on a new phone. Deleted 30 days after a plan ends · built (#75) |
| 🟡 | F1 | Storage limit for kept deleted messages · built (#75), small extra |
| 🟡 | F7 | Always show the proxy button · built (#75), small extra |
| 🟡 | F8 | Turn off "pull up for next channel" · built (#75), small extra |
| 🟠 | F23 | Export/import settings (GitHub #56) · built on the old 1.6 branch, **not yet moved into #75** |
| 🟠 | F40 | File size on album photos, videos and files (asked again) · built on the old 1.6 branch, **not yet moved into #75** |
| 🔴 | F15 | Login switch: skip paid email/SMS. **Most asked** (asked again 14 Nov by YID), and every poll vote so far. Not built. New lead from YID: QTModule does it by logging in as an older app version that is not charged, so the code goes to your other signed-in devices; to be checked |

### 💎 Premium · requested, not started
| | # | Feature |
|:-:|:-:|---|
| 🔴 | F55 | Hide the instant camera tile that opens by default in the attach menu (@fogsource) |
| 🔴 | F56 | More accounts than the client allows (Local Premium already gives 4 on official TG) (@sourtrace) |
| 🔴 | F57 | Confirm before joining a channel (group) |
| 🔴 | F58 | "Back to channel" button in a channel's linked group (group) |
| 🔴 | F59 | Another translation service besides Telegram's (group) |
| 🔴 | F9 | Hide the gift button in channels |
| 🔴 | F10 | Block accidental folder swipes |
| 🔴 | F11 | Predictive back gesture |
| 🔴 | F12 | Confirm before muting a channel |
| 🔴 | F13 | Volume keys unmute autoplay videos |
| 🔴 | F14 | Auto-translate all chats |
| 🔴 | F16 | Bypass Google's group block |
| 🔴 | F17 | More than 5 pinned chats |
| 🔴 | F18 | Mark all chats read |
| 🔴 | F19 | Empty deleted-messages trash, per chat or picked |
| 🔴 | F20 | Kept deleted messages in their own tab |
| 🔴 | F21 | "Delivered" status |
| 🔴 | F22 | Save stickers and packs locally |
| 🔴 | F25 | Clone support |
| 🔴 | F26 | No camera tile after picking a file |
| 🔴 | F27 | Unread chats first |
| 🔴 | F28 | Gallery media as a voice note |
| 🔴 | F30 | Check for updates at every start |
| 🔴 | F31 | Language pop-up: block languages, edit text |
| 🔴 | F32 | Make pinned chats stand out |
| 🔴 | F39 | Use the phone's own font |
| 🔴 | F41 | Hide the Archive |
| 🔴 | F42 | Shared media: no 100 limit, Select all, keep albums |
| 🔴 | F43 | Repeating scheduled messages |
| 🔴 | F51 | Upload Speed Boost, adjustable multiplier for both boosts |
| 🔴 | F52 | Settings tabs at the bottom like Telegram's (four tabs, no "All": done in 1.5.86) |
| 🔴 | F53 | Confirm before the scroll-to-bottom arrow jumps away |
| 🔴 | F54 | Repeat a message (+1 button) (asked again 14 Nov) |
| 🔴 | F62 | Local notes on a chat, only you see them |
| 🔴 | F63 | Choose the display quality of media |
| 🔴 | F64 | Pick users and bots whose deletions are not kept: a whitelist / blacklist (asked again 14 Nov) |
| 🔴 | F65 | Switch Telegram's translate button on or off |
| 🔴 | F66 | Reaction filter for auto-likers (asked twice) |
| 🔴 | F67 | Download redirect (save downloads to a folder you pick) |
| 🔴 | F68 | Always-on download button, as in Turrit |
| 🔴 | F75 | Find one member's messages in a group by ID or username (Saved Messages) |
| 🔴 | F76 | Chinese text in the in-app update notes (DD-Liu) |
| 🔴 | F77 | Show "last seen" for yourself instead of "You are currently offline" with Hide online (Master, GitHub mustafa1dev #93) |
| 🟠 | F78 | "Add this blocking feature" (网友, FS bot): sent as a screenshot only, need to know which feature |

> 🗳️ Next big update poll: 1 Liquid Glass · 2 Bypass SMS fees · 3 Ad-block keywords. All votes so far: **2**.

### ⚪ Not planned
F34 Telegram betas · F35 daily auto check-in · F36 usage per language (done via stats) · F60 auto-subscribe users to our channel (joins without asking)

---

## ✅ Done
- **Next release** (1.5.91: built, tested and merged; release PR #80 is a draft, not released yet) · B62 glass tab bar stays plain after Telegram opens, also after leaving with Back and reopening, and with a short chat list (3 reports: Saved Messages, FS bot). Cause found: Telegram records the picture under the bar once, before the chat list has said where the bar is, and keeps it. Now it is recorded again after start and whenever the chat list moves its glass areas. Tested on Nekogram 13.2.2, Nagram 13.2.1, Telegram 13.2.2, Momogram, Nagram X and Cherrygram; also checked in night mode, Arabic (RTL), large font, small and tablet screens · B65 "Supported apps" in settings showed old versions (Nekogram 13.1.1, Telegram 13.2.1): the list was only written on Mondays, it is now refreshed after every release (Boss) · B58 "Save story" didn't work (reported again by Boss): Telegram only shows "Save to Gallery" on stories posted to Everyone, so stories for contacts, close friends or selected people had no Save. With Enable Saving Stories on, every story now gets it. Tested on Telegram 13.2.2 with a story posted to Selected Users with Allow Screenshots off: Save to Gallery, Copy Link and Share appear, screenshots work, and the photo was saved to Pictures/Telegram. Telegram keeps Save locked for accounts without Premium; the Local Premium switch unlocks it (tested both ways). Test story deleted
- **1.5.90** (14 Nov) · B12 secret chats: messages the other side deletes are kept and marked deleted, and a chat they delete "for both" stays as cancelled with its messages (tested on Nekogram 13.2.2) · B56 forwarding from restricted chats no longer stops at "download first": missing files are downloaded, then everything is sent in order (tested) · B57 Nagram 13.2.1: Remove content-saving restrictions did not start at all, now does (tested) · B58 Save and Mark as seen on view-once voice and round video messages (tested with a view-once voice message: buttons, Mark as seen, and Save, which first failed and is now fixed: the saved file in Music/Telegram plays. A round video could not be recorded on the emulator, its camera doesn't start; it uses the same code, to be confirmed on a phone) · protected stories: tested between our two accounts with stories that had Allow Screenshots off. With Enable saving stories on, the screenshot block is gone (empty screenshot with it off), and on a story posted to Everyone the menu shows Save to Gallery, Copy Link and Share; Save put the photo in Pictures/Telegram (Telegram 13.2.2 and Nekogram 13.2.2). Test stories deleted · B62 glass tab bar drawn again after start (**did not fix it**, the reporter confirmed; the real fix is in the next release, see above) · F79 edit history: each version under its own heading (asked in Saved Messages) · B55 note in the README for Vector and Telegram from Google Play
- **Checked 14 Nov, nothing to fix** · Plus Messenger 13.2.2.1 (the new "13.2.2.1"; official Telegram is still 13.2.2): all hooks resolve on the emulator and in the weekly client check
- **1.5.89** (13 Nov) · B52 no list crash on Telegram 13.2.2, also on forks · B53 Nekogram 13.2.2 menus, Downloads shortcut and secret-media buttons · B54 Forkgram 13.2.1.0 links, "Forwarded from" note and replies · F29 tidier supported-clients list, newer versions sooner

---
---

# 🇨🇳 中文版 · 问题与功能
*2026年11月14日 · 最新版本 **1.5.90** · 1.6（赞助版）已做成草稿，尚未发布*

> 🟢 已修复（括号内为版本）· 🟡 已修复或已完成，下个版本发布 · 🟣 请复测 · 🟠 需要更多信息 · 🔴 待处理 · ⏸️ 暂停 · ⚪ 暂不计划 · 💎 赞助版
> 已修复的问题和已加入的功能列在底部的 ✅ 已完成。两个及以上版本之前已修复的问题会被删除。

---

## 🐞 问题

### 🔁 多次反馈 · 置顶并持续排查直到修复
| | # | 问题 | 反馈者 |
|:-:|:-:|---|---|
| 🟣 | B16 | 下载加速没有效果（3 MB/s）。原因：加速在应用内生效，但 Telegram 服务器会对非 Premium 账号限速，任何应用都无法解除。1.5.88 已加入说明、日志和自动退回 · **仍需测量未被服务器限速时加速是否有用**（模拟器网络太慢无法测量，需要真机） | FS 机器人、群组 |
| 🟣 | B58 | 一次性**圆形视频**消息的保存：已在 1.5.90 修复，与一次性语音用的是同一段代码（已测试），但模拟器录不了圆形视频 · **需在真机上确认**。B58 中动态的部分已修复，见"已完成" | 收藏夹、@sourtrace |

### 其他问题
| | # | 问题 | 反馈者 |
|:-:|:-:|---|---|
| 🟡 | B55 | **Vector 无法向 Google Play 版 Telegram 注入任何模块。** 与 Re: TeleVIP 无关，模块本身无需修复。**原因已确认（11月14日）：** Play 以流式"增量安装"的方式安装 Telegram，而 Vector 3118 不会向这样安装的应用加载模块。已在模拟器上复现，并在测试手机上确认：用普通方式把同样的 Telegram 文件装回去（保留数据）后，Vector 正常加载，所有钩子均正常。**用户办法：** 安装 telegram.org 的 Telegram，或手动重新安装 Play 版本；之后 Play 的更新可能让问题再次出现。尚未确认 3080 是否不同。待办：把结论补充到我们给 Vector 的报告（#1089） **11月14日更新：**同一 Vector canary (3118) 的 Debug 版可以正常加载 Play 版 Telegram，在 Release 版修复前可先用它；群里又有人问"为什么不适配 Google Play 版 Telegram 13.2.2" | 我们的测试手机 |
| 🟣 | B49 | 开着本地 Premium 在个人主页发布时无法上传图片或视频 → 1.5.88 已修复。需反馈者实际发布确认 | nivorx1 |
| 🔴 | B38 | 可选画质的视频关闭后仍在继续下载。Re: TeleVIP 里没有任何代码会让下载继续（已再次检查代码）；仍需在有此类视频的频道上与关闭模块时对比 | 群组 |
| 🔴 | B63 | 群组里已经看过的消息仍显示未读；"幽灵模式有点问题"。尚未排查 · 需要：开启了哪些隐藏已读开关，以及客户端 | 群组 |
| 🔴 | B61 | 编辑一大段文字后输入框卡住：无法继续编辑，也没有菜单（视频）。尚未复现；可能是输入法 · 需要：客户端，以及关闭模块后是否仍出现 | 收藏夹 |
| 🟠 | B60 | 开启"移除内容保存限制"后，保存一张图片会保存三张，有些视频要保存两三次。Telegram 本身在保存相册中的一张图片时会保存整个相册 · 需要：客户端，以及用的是"保存到相册"还是自动保存 | Melan cholia |
| 🟠 | B64 | Nagram 13.0.2："安装模块后"长截图失效 · 需要：关闭模块后是否正常？ | 群组 |
| 🟠 | B44 | 官方 Telegram 13.2.0 上"没有任何区别"。等待截图说明缺少什么 | Kurchatovec |
| 🔴 | B51 | 重新打开文件夹设置后，文件夹标签和文件夹颜色会被关闭（视频，Telegram 13.2.1，已开启本地 Premium）。原因：标签和颜色保存在 Telegram 服务器上，没有真正的 Premium 时服务器会拒绝，下次刷新就恢复原状。需要让本地 Premium 把它们保存在手机上；1.5.90 未包含 | 收藏夹 |
| 🟠 | B50 | 用 LSPatch 修补的 Telegram 无法通过手机号步骤。可能是修补后应用的签名问题；需确认关闭模块后是否仍失败 | A Emanuele |

### 等待复测或更多信息
| | # | 问题 | 反馈者 |
|:-:|:-:|---|---|
| 🟠 | B14 | 发送者删除后阅后即焚媒体打不开；我们测试正常。是否事先已下载？ | Can |
| 🟠 | B15 | 语音转文字失败；可能是服务器端会员限制 | 群组 |
| 🟠 | B34 | "X 版没有效果"：是 Telegram X（不支持）还是 Nagram X？ | 晨 艺 |
| 🟠 | B48 | 强行停止后，快讯先隐藏又重新出现；隐藏只部分生效，顶部不生效 | Arrtrozz |

---

## ✨ 功能

### 🆓 免费版
| | # | 功能 |
|:-:|:-:|---|
| 🟡 | F3 | 按关键词和链接屏蔽广告，默认开启（已包含收到的中文广告链接列表）· 已在 1.6 草稿（#75）中完成 |

### 💎 赞助版 · 1.6
**1.6 计划：** 主要的赞助版功能由我们的服务器提供，只对已付费、且在该付费方案登记的手机上生效。价格 $1.99/月 或 $19.99/年，一个方案对应一部手机（1–10 部，之后可再添加）。以下功能都已在草稿 PR #75 中完成并通过测试，尚未发布。

| | # | 功能 |
|:-:|:-:|---|
| 🟡 | F4 | **资料页显示账号注册日期，由我们的服务器提供** · 已完成（#75） |
| 🟡 | F73 | **实时广告与诈骗列表**：由我们在后台更新，手机每天获取两次。内置的免费列表仍然免费 · 已完成（#75） |
| 🟡 | F74 | **加密云备份** 保留的已删除消息和编辑记录：上传前在手机上加密，每部手机一份备份（最多 64 MB），可手动或每日备份，重装后或在新手机上恢复。方案结束 30 天后删除 · 已完成（#75） |
| 🟡 | F1 | 保留已删除消息的存储上限 · 已完成（#75），附加小功能 |
| 🟡 | F7 | 始终显示代理按钮 · 已完成（#75），附加小功能 |
| 🟡 | F8 | 关闭"上拉进入下一个频道" · 已完成（#75），附加小功能 |
| 🟠 | F23 | 导出/导入设置（GitHub #56）· 已在旧的 1.6 分支完成，**尚未移入 #75** |
| 🟠 | F40 | 相册里的图片、视频、文件显示各自大小（再次请求）· 已在旧的 1.6 分支完成，**尚未移入 #75** |
| 🔴 | F15 | 登录开关：跳过付费邮箱/短信。**呼声最高**（11月14日 YID 再次请求），目前所有投票都选它。尚未开发。YID 提供的新线索：QTModule 通过模拟一个尚未收费的旧版本登录，让验证码发到其他已登录设备；待验证 |

### 💎 赞助版 · 已收到请求，尚未开始
| | # | 功能 |
|:-:|:-:|---|
| 🔴 | F55 | 隐藏附件菜单里默认打开的即时相机（@fogsource） |
| 🔴 | F56 | 账号数量超过客户端上限（官方版开本地会员已可加到 4 个）（@sourtrace） |
| 🔴 | F57 | 加入频道前确认（群组） |
| 🔴 | F58 | 在频道的讨论群里加"回到频道"按钮（群组） |
| 🔴 | F59 | 除 Telegram 外的其他翻译服务（群组） |
| 🔴 | F9 | 隐藏频道里的礼物按钮 |
| 🔴 | F10 | 防止误滑切换文件夹 |
| 🔴 | F11 | 预测性返回手势 |
| 🔴 | F12 | 静音频道前确认 |
| 🔴 | F13 | 音量键为自动播放视频开声音 |
| 🔴 | F14 | 自动翻译所有聊天 |
| 🔴 | F16 | 绕过 Google 版的群组限制 |
| 🔴 | F17 | 置顶聊天超过 5 个 |
| 🔴 | F18 | 一键全部已读 |
| 🔴 | F19 | 清空已删除消息（按聊天或手动选择） |
| 🔴 | F20 | 保留的已删除消息单独成一个标签 |
| 🔴 | F21 | "已送达"状态 |
| 🔴 | F22 | 本地保存贴纸和贴纸包 |
| 🔴 | F25 | 支持应用分身 |
| 🔴 | F26 | 选择文件后不显示相机格 |
| 🔴 | F27 | 未读聊天排在前面 |
| 🔴 | F28 | 把相册媒体作为语音消息发送 |
| 🔴 | F30 | 每次启动检查更新 |
| 🔴 | F31 | 语言弹窗：屏蔽语言、修改文字 |
| 🔴 | F32 | 让置顶聊天更醒目 |
| 🔴 | F39 | 使用手机自带字体 |
| 🔴 | F41 | 隐藏归档 |
| 🔴 | F42 | 共享媒体：取消 100 条限制、全选、保持相册分组 |
| 🔴 | F43 | 重复定时消息 |
| 🔴 | F51 | 上传加速，两种加速可自定义倍数 |
| 🔴 | F52 | 设置标签放到底部，仿 Telegram（四个标签、去掉"全部"已在 1.5.86 完成） |
| 🔴 | F53 | 点击"回到底部"箭头前二次确认 |
| 🔴 | F54 | 复读消息（+1 按钮）（11月14日再次请求） |
| 🔴 | F62 | 聊天本地备注，只有自己可见 |
| 🔴 | F63 | 选择媒体的显示画质 |
| 🔴 | F64 | 指定哪些用户和机器人的撤回不保留：白名单/黑名单（11月14日再次请求） |
| 🔴 | F65 | 开关 Telegram 的翻译按钮 |
| 🔴 | F66 | 过滤自动点赞者的表情回应（两次请求） |
| 🔴 | F67 | 下载重定向（保存到自选文件夹） |
| 🔴 | F68 | 常驻下载按钮，仿 Turrit |
| 🔴 | F75 | 通过数字 ID 或用户名查找某个成员在群里的发言（收藏夹） |
| 🔴 | F76 | 应用内更新提示的更新日志支持中文（DD-Liu） |
| 🔴 | F77 | 开启隐藏在线后，自己看到的是"最后上线时间"而不是"你当前离线"（Master，GitHub mustafa1dev #93） |
| 🟠 | F78 | "可以添加这个屏蔽功能吗"（网友，FS 机器人）：只发了截图，需说明是哪个功能 |

> 🗳️ 下次大更新投票：1 液态玻璃 · 2 绕过短信收费 · 3 广告拦截关键词。目前所有票都投给 **2**。

### ⚪ 暂不计划
F34 Telegram 测试版 · F35 每日自动签到 · F36 各语言使用量（已通过统计实现）· F60 让用户自动订阅我们的频道（未经同意加入）

---

## ✅ 已完成
- **下一个版本**（1.5.91：已完成、测试并合并；发布用的 PR #80 仍是草稿，尚未发布）· B62 Telegram 启动后底部栏不是玻璃效果，按返回键退出再打开、聊天列表很短时也一样（3 条反馈：收藏夹、FS 机器人）。原因已找到：Telegram 只在启动时把底部栏下面的画面录制一次，那时聊天列表还没告诉它底部栏的位置，之后一直沿用。现在启动后以及聊天列表调整玻璃区域时都会重新录制。已在 Nekogram 13.2.2、Nagram 13.2.1、Telegram 13.2.2、Momogram、Nagram X 和 Cherrygram 上测试；夜间模式、阿拉伯语（从右到左）、大字体、小屏和平板也已检查 · B65 设置里的"支持的应用"显示旧版本（Nekogram 13.1.1、Telegram 13.2.1）：该列表原先只在每周一更新，现在每次发布后都会刷新（Boss） · B58 "保存动态"无效（Boss 再次反馈）：Telegram 只在发给"所有人"的动态上显示"保存到相册"，发给联系人、亲密好友或指定用户的动态没有保存选项。开启"启用保存动态"后，所有动态都有该选项。已在 Telegram 13.2.2 上用一条发给"指定用户"且关闭"允许截图"的动态测试：出现"保存到相册"、"复制链接"和"分享"，可以截图，图片已保存到 Pictures/Telegram。没有 Premium 的账号 Telegram 仍会给保存加锁，"本地 Premium"开关可以解锁（两种情况都已测试）。测试动态已删除
- **1.5.90**（11月14日）· B12 私密聊天：对方删除的消息会被保留并标记为已删除，对方"为双方删除"的聊天会以"已取消"的状态连同消息留下（已在 Nekogram 13.2.2 上测试）· B56 从受限聊天转发不再停在"请先下载"：会先下载缺少的文件，再按顺序全部发送（已测试）· B57 Nagram 13.2.1："移除内容保存限制"原本完全没有启动，现已恢复（已测试）· B58 一次性语音和圆形视频消息新增"保存"和"标记为已读"（已用一次性语音消息测试：按钮、标记已读和保存；保存最初失败，现已修复，保存到 Music/Telegram 的文件可以播放。模拟器摄像头无法启动，录不了圆形视频；它走同一段代码，需在真机上确认）· 受保护的动态：已在我们的两个账号之间用关闭了"允许截图"的动态测试。开启"启用保存动态"后截图限制消失（关闭时截图为空）；对发给"所有人"的动态，菜单会显示"保存到相册"、"复制链接"和"分享"，保存后图片出现在 Pictures/Telegram（Telegram 13.2.2 和 Nekogram 13.2.2）。测试动态已删除 · B62 启动后重新绘制玻璃底部栏（**并未修好**，反馈者已确认；真正的修复在下一个版本，见上）· F79 编辑记录：每个版本有单独的标题（收藏夹请求）· B55 在 README 中加入 Vector 与 Google Play 版 Telegram 的说明
- **11月14日已检查，无需修复** · Plus Messenger 13.2.2.1（新出的"13.2.2.1"就是它；官方 Telegram 仍是 13.2.2）：在模拟器和每周客户端检查中所有钩子均正常
- **1.5.89**（11月13日）· B52 Telegram 13.2.2 列表不再崩溃，分支版同样适用 · B53 Nekogram 13.2.2 菜单、下载快捷入口和私密媒体按钮 · B54 Forkgram 13.2.1.0 链接、"转发自"说明和回复 · F29 更整洁的支持客户端列表，新版本显示更快
