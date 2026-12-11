# adult-tension-local

纯文件存档的成人中文互动小说技能（18+）。每开一局生成一个 Markdown 档案，记录故事背景、人物外貌数值、关系、状态和进度。没有脚本、没有运行时依赖，桌面端和手机端的 DSH 都能直接用，也能装进其他支持 SKILL.md 的客户端。

仓库叫 `adult_novel_discovery`，技能目录名必须是 `adult-tension-local`——下面的 clone 命令已经用第二个参数指定了目标目录名，照抄即可。

## 它做什么

- 开局时新建 `adult-tension-saves/局-<时间>-<局名>.md`，一局一个文件，永不覆盖
- 女性角色首次出场必须写全：身高、三围（含罩杯）、腿长、肤色、是否处女、发型、衣着、神态
- 每回合固定流程：读档 → 判输入 → 写正文 → 落盘 → 给选项
- 正文每回合 ≥ 5000 汉字，按动作节拍推进，不跳时间、不换场景、不复读
- 元命令：状态、存档、读档、撤销、边界、暂停
- 全程只读写本地文件，不联网，不收集任何东西

## 安装

仓库根目录就是技能目录，clone 或解压后整个文件夹放进去即可，不要改名字。

### DSH 桌面端

```
git clone https://github.com/wj007881/adult_novel_discovery.git "$env:USERPROFILE\.dsh\skills\adult-tension-local"
```

### DSH 安卓端

把整个文件夹传到手机，放进 DSH 的用户技能目录（与桌面端同构：`.../.dsh/skills/adult-tension-local/`）。没有 Python、bash、Termux 依赖。

### Claude Code

```
git clone https://github.com/wj007881/adult_novel_discovery.git "$env:USERPROFILE\.claude\skills\adult-tension-local"
```

### Codex / 其他 SKILL.md 客户端

把整个文件夹放进客户端的 skills 目录。技能只依赖两样东西：读文件、写文件。客户端的工具名不同也能跑。

## 用

新开一个会话，说「开局」。技能会问题材和口味，答完直接进正文。

存档落在**当前工作目录**的 `adult-tension-saves/`：

```
adult-tension-saves/
  index.md                      所有局的索引
  局-20261212-1430-雨夜码头.md    一局一个
  快照-20261212-1612-第一次.md    手动快照
```

换设备只需拷这个目录，纯文本，没有依赖。

## 结构

```
SKILL.md                     主流程与元命令
references/style.md          文风、露骨尺度、5000 字配方
references/characters.md     人物卡字段与首次出场写法
references/save-format.md    存档模板与定点改档
references/flow.md           输入档位、撤销、暂停、故障处理
```

## 和 adult-tension 的区别

| | adult-tension | adult-tension-local |
|---|---|---|
| 状态存储 | Python 运行时 + 数据库 | 纯 Markdown 文件 |
| 依赖 | python3 ≥ 3.10、bash | 无 |
| 手机端 | 装不了 | 直接可用 |
| 每局一个文件 | 否 | 是 |
| 人物外貌数值 | 无固定字段 | 三围/腿长/肤色/处女/衣着/神态必填 |

## 隐私

存档里是你的故事，别提交到仓库。`.gitignore` 已经排除 `adult-tension-saves/`。技能本身不联网、不记录、不上传。

## License

MIT。所有角色均为成年虚构人物。
