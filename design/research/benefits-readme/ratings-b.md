# Ratings (step 6)

Written by a sub-agent from `brief-rater.md`; not reviewed by a person. Read: `statements.md`, `stakeholders.md`, `inventory.md`; checked in the code: `devvm` (`add-work` refusal, `--parts`, enrolment call), `design/requirements.md` (plain `scp`), `README.md` (heading "Agent machines").

Compelling and relevance 0 to 3; true `yes` or `doubt` (reason in the note); duplicate-of names the earlier id with the same argument for the same stakeholder.

| id | compelling | relevance | true | duplicate-of | note |
|---|---|---|---|---|---|
| S001 | 2 | 2 | yes | | Forgetting `--agent` is the realistic slip |
| S002 | 1 | 1 | yes | | |
| S003 | 0 | 1 | yes | | Expected of any command |
| S004 | 2 | 3 | yes | | |
| S005 | 1 | 1 | yes | | |
| S006 | 2 | 2 | yes | | |
| S007 | 2 | 3 | yes | | |
| S008 | 2 | 2 | yes | | |
| S009 | 2 | 2 | yes | | Backed by the owner's quote |
| S010 | 1 | 1 | yes | | |
| S011 | 2 | 2 | yes | | The checkout's `.devvm/` still runs unasked on the host |
| S012 | 1 | 2 | yes | | The instructions are the enrolment's; devvm only runs it |
| S013 | 1 | 1 | yes | | |
| S014 | 2 | 3 | yes | | |
| S015 | 2 | 2 | yes | | |
| S016 | 1 | 2 | yes | | |
| S017 | 1 | 1 | yes | | The safety framing is stronger |
| S018 | 1 | 2 | yes | | |
| S019 | 2 | 3 | yes | | Containers only; stand-in: describe as "also works" |
| S020 | 1 | 1 | yes | | |
| S021 | 1 | 2 | yes | | |
| S022 | 2 | 2 | yes | | libvirt only |
| S023 | 1 | 1 | yes | | |
| S024 | 2 | 3 | yes | | |
| S025 | 2 | 3 | yes | | |
| S026 | 1 | 1 | yes | | |
| S027 | 2 | 2 | yes | | |
| S028 | 1 | 2 | yes | | |
| S029 | 2 | 2 | yes | | |
| S030 | 1 | 2 | yes | | |
| S031 | 1 | 1 | yes | | Narrow: one host release |
| S032 | 2 | 3 | yes | | |
| S033 | 1 | 1 | yes | | |
| S034 | 2 | 2 | yes | | |
| S035 | 1 | 2 | yes | | |
| S036 | 1 | 1 | yes | | |
| S037 | 1 | 1 | yes | | |
| S038 | 2 | 2 | yes | | |
| S039 | 1 | 2 | yes | | |
| S040 | 2 | 2 | yes | | |
| S041 | 2 | 3 | yes | | |
| S042 | 2 | 2 | yes | S015 | |
| S043 | 2 | 2 | yes | | A warning, not a protection |
| S044 | 2 | 2 | yes | | |
| S045 | 1 | 2 | yes | | |
| S046 | 2 | 2 | yes | | |
| S047 | 2 | 2 | yes | | |
| S048 | 3 | 2 | yes | | |
| S049 | 2 | 3 | yes | | |
| S050 | 2 | 3 | yes | S041 | |
| S051 | 2 | 2 | yes | | |
| S052 | 1 | 2 | doubt | | Absolute; which account acts is the enrolment's matter |
| S053 | 1 | 1 | yes | | Tells of a gap, hardly a benefit |
| S054 | 3 | 3 | yes | | |
| S055 | 1 | 1 | yes | S036 | |
| S056 | 1 | 1 | yes | | |
| S057 | 2 | 3 | yes | | |
| S058 | 1 | 1 | yes | | |
| S059 | 1 | 2 | yes | | |
| S060 | 1 | 1 | yes | | Softens a limitation |
| S061 | 2 | 3 | yes | | |
| S062 | 2 | 2 | yes | | |
| S063 | 2 | 2 | yes | | |
| S064 | 1 | 2 | doubt | | The `libvirt` group is close to root (N10 gap) |
| S065 | 2 | 3 | yes | S025 | |
| S066 | 1 | 1 | yes | S037 | |
| S067 | 1 | 2 | yes | | |
| S068 | 2 | 3 | yes | | |
| S069 | 2 | 2 | yes | | |
| S070 | 1 | 2 | yes | S064 | True as worded: no `sudo` needed |
| S071 | 2 | 2 | yes | | |
| S072 | 1 | 1 | yes | | |
| S073 | 1 | 2 | yes | S069 | |
| S074 | 0 | 1 | yes | | Not built, and says so |
| S075 | 1 | 1 | yes | S010 | |
| S076 | 2 | 3 | yes | S004 | |
| S077 | 2 | 3 | yes | | |
| S078 | 2 | 2 | yes | | The site can still opt in to `-A` |
| S079 | 2 | 2 | yes | | |
| S080 | 0 | 1 | yes | | Not built, and says so |
| S081 | 2 | 2 | yes | S047 | |
| S082 | 1 | 2 | yes | S016 | |
| S083 | 1 | 1 | yes | | |
| S084 | 2 | 3 | yes | | |
| S085 | 1 | 2 | yes | | |
| S086 | 1 | 2 | yes | | |
| S087 | 1 | 1 | yes | | |
| S088 | 2 | 2 | yes | | |
| S089 | 2 | 2 | yes | S078 | |
| S090 | 3 | 3 | doubt | | Docker in the guest: libvirt only; scope says all |
| S091 | 2 | 3 | yes | S049 | |
| S092 | 1 | 1 | yes | S056 | |
| S093 | 1 | 1 | yes | S060 | |
| S094 | 1 | 1 | yes | S017 | |
| S095 | 2 | 2 | yes | S022 | |
| S096 | 1 | 1 | yes | S031 | |
| S097 | 1 | 1 | yes | | |
| S098 | 2 | 2 | yes | | |
| S099 | 1 | 1 | yes | | |
| S100 | 1 | 2 | yes | | |
| S101 | 1 | 2 | yes | | |
| S102 | 2 | 2 | yes | | |
| S103 | 1 | 2 | yes | S021 | |
| S104 | 1 | 1 | yes | | |
| S105 | 2 | 2 | yes | | |
| S106 | 1 | 2 | yes | | |
| S107 | 2 | 2 | yes | | |
| S108 | 1 | 1 | yes | | |
| S109 | 2 | 2 | yes | | |
| S110 | 2 | 2 | yes | S062 | |
| S111 | 1 | 2 | yes | S101 | |
| S112 | 1 | 1 | yes | | |
| S113 | 1 | 2 | yes | | |
| S114 | 2 | 1 | yes | | |
| S115 | 2 | 3 | yes | S057 | |
| S116 | 2 | 3 | yes | | |
| S117 | 1 | 1 | yes | | |
| S118 | 1 | 1 | yes | | |
| S119 | 2 | 2 | yes | S043 | |
| S120 | 0 | 1 | yes | | Proposal, and says so |
| S121 | 0 | 1 | yes | S120 | |
| S122 | 1 | 1 | yes | | |
| S123 | 2 | 2 | yes | S038 | |
| S124 | 1 | 2 | yes | S067 | |
| S125 | 3 | 3 | yes | | |
| S126 | 1 | 1 | yes | | |
| S127 | 1 | 1 | doubt | | Speed not in the inventory; the image is built first |
| S128 | 2 | 3 | yes | | |
| S129 | 2 | 2 | yes | S040 | |
| S130 | 2 | 2 | yes | | |
| S131 | 1 | 2 | yes | | |
| S132 | 1 | 1 | yes | | |
| S133 | 2 | 3 | yes | S024 | |
| S134 | 1 | 2 | yes | S035 | |
| S135 | 1 | 2 | yes | | |
| S136 | 3 | 3 | yes | S125 | |
| S137 | 2 | 2 | yes | S034 | |
| S138 | 1 | 1 | yes | | |
| S139 | 2 | 2 | yes | S102 | |
| S140 | 1 | 2 | yes | | |
| S141 | 0 | 1 | doubt | | Only OpenSpec's telemetry, not an institute's data rules |
| S142 | 2 | 2 | yes | | |
| S143 | 2 | 2 | yes | S011 | |
| S144 | 2 | 3 | yes | | |
| S145 | 1 | 2 | doubt | | Caps are per machine, not for their sum |
| S146 | 1 | 1 | yes | | |
| S147 | 2 | 3 | yes | | Stand-in is wary of the word "simplicity" |
| S148 | 2 | 2 | yes | S107 | |
| S149 | 1 | 2 | yes | | |
| S150 | 3 | 2 | yes | | Matches the stand-in's first desire |
| S151 | 2 | 2 | yes | | |
| S152 | 1 | 1 | yes | | |
| S153 | 1 | 2 | yes | | |
| S154 | 1 | 2 | yes | | |
| S155 | 1 | 1 | yes | | |
| S156 | 2 | 1 | yes | S114 | |
| S157 | 1 | 1 | yes | | |
| S158 | 1 | 1 | yes | S132 | |
| S159 | 3 | 3 | yes | | |
| S160 | 1 | 2 | yes | | |
| S161 | 2 | 2 | yes | S027 | |
| S162 | 1 | 2 | yes | | |
| S163 | 1 | 2 | yes | S028 | |
| S164 | 1 | 2 | yes | | |
| S165 | 2 | 2 | yes | | |
| S166 | 1 | 1 | yes | S104 | |
| S167 | 2 | 3 | yes | | |
| S168 | 1 | 1 | yes | | |
| S169 | 0 | 1 | yes | S003 | |
| S170 | 3 | 3 | yes | | |
| S171 | 2 | 2 | yes | | |
| S172 | 1 | 1 | yes | | |
| S173 | 1 | 1 | yes | | |
| S174 | 1 | 1 | yes | S023 | |
| S175 | 2 | 3 | yes | S077 | |
| S176 | 1 | 1 | yes | | |
| S177 | 1 | 1 | yes | S122 | |
| S178 | 2 | 2 | doubt | S151 | A shared checkout on the host is within the agent's reach |
| S179 | 1 | 1 | yes | S058 | |
| S180 | 2 | 2 | yes | | |
| S181 | 1 | 2 | yes | | |
| S182 | 1 | 1 | yes | | |
| S183 | 2 | 3 | yes | | |
| S184 | 1 | 2 | yes | | A container's boundary, weaker than a VM's |
| S185 | 3 | 3 | yes | S054 | |
| S186 | 2 | 3 | yes | | |
| S187 | 1 | 2 | yes | S018 | |
| S188 | 2 | 2 | yes | | |
| S189 | 1 | 2 | yes | S154 | |
| S190 | 1 | 2 | yes | S160 | |
| S191 | 2 | 2 | yes | | |
| S192 | 2 | 2 | yes | S044 | |
| S193 | 2 | 2 | yes | | |
| S194 | 1 | 1 | yes | | |
| S195 | 0 | 1 | yes | | Not built, and says so |
| S196 | 1 | 2 | yes | | |
| S197 | 3 | 3 | yes | | |
| S198 | 2 | 2 | yes | S009 | |
| S199 | 1 | 1 | yes | S026 | |
| S200 | 1 | 2 | yes | S035 | |
| S201 | 2 | 3 | yes | | |
| S202 | 1 | 2 | yes | S113 | |
| S203 | 2 | 2 | yes | | |
| S204 | 1 | 1 | yes | S020 | |
| S205 | 2 | 3 | yes | S007 | |
| S206 | 1 | 2 | yes | S039 | |
| S207 | 2 | 3 | yes | S032 | |
| S208 | 1 | 2 | yes | | |
| S209 | 2 | 2 | yes | S063 | |
| S210 | 3 | 3 | yes | S159 | |
| S211 | 0 | 1 | yes | | |
| S212 | 1 | 2 | yes | | The same fact is a risk in S053 |
| S213 | 2 | 2 | yes | S109 | |
| S214 | 2 | 2 | yes | | Prerequisites and `setup` come before it |
| S215 | 1 | 1 | yes | | |
| S216 | 2 | 2 | yes | | |
| S217 | 1 | 1 | yes | | |
| S218 | 3 | 3 | yes | S197 | |
| S219 | 2 | 3 | yes | S084 | |
| S220 | 2 | 3 | yes | S014 | |
| S221 | 1 | 1 | yes | S215 | |
| S222 | 1 | 1 | yes | | |
| S223 | 1 | 1 | yes | | |
| S224 | 2 | 3 | yes | S186 | |
| S225 | 1 | 1 | yes | | |
| S226 | 2 | 2 | yes | S142 | |
| S227 | 3 | 3 | yes | | |
| S228 | 2 | 2 | yes | S038 | |
| S229 | 1 | 1 | yes | S194 | |
| S230 | 1 | 1 | yes | S072 | |
| S231 | 1 | 1 | yes | S126 | |
| S232 | 1 | 1 | doubt | | Container guest lacks systemd and Docker; not like the target |
| S233 | 2 | 2 | doubt | | A first try needs packages, group and `setup` first |
| S234 | 1 | 2 | yes | S085 | |
| S235 | 1 | 1 | yes | | |
| S236 | 1 | 1 | yes | S217 | |
| S237 | 1 | 3 | yes | | |
| S238 | 0 | 1 | yes | | |
| S239 | 2 | 3 | yes | | |
| S240 | 2 | 2 | yes | | |
| S241 | 0 | 1 | yes | | Not built, and says so |
| S242 | 3 | 2 | yes | S048 | |
| S243 | 1 | 2 | yes | | |
| S244 | 1 | 2 | yes | S086 | |
| S245 | 2 | 2 | yes | | |
| S246 | 1 | 1 | yes | S173 | |
| S247 | 1 | 2 | yes | | |
| S248 | 1 | 1 | yes | | |
| S249 | 1 | 2 | yes | | |
| S250 | 3 | 2 | yes | S150 | |
| S251 | 1 | 1 | yes | S117 | |
| S252 | 1 | 2 | yes | | No systemd or Docker inside, unlike a VM |
| S253 | 2 | 2 | yes | | |
| S254 | 2 | 3 | yes | S183 | |
| S255 | 2 | 2 | yes | S107 | |
| S256 | 2 | 3 | yes | | |
| S257 | 2 | 2 | yes | | |
| S258 | 2 | 3 | yes | S128 | |
| S259 | 2 | 3 | yes | S256 | |
| S260 | 2 | 2 | yes | S253 | `scp` claim found in `requirements.md` |
| S261 | 2 | 2 | yes | S098 | |
| S262 | 1 | 2 | yes | S100 | |
| S263 | 3 | 3 | yes | | |
| S264 | 2 | 3 | yes | | |
| S265 | 2 | 2 | yes | | |
| S266 | 1 | 1 | yes | S033 | |
| S267 | 1 | 1 | yes | | |
| S268 | 2 | 1 | yes | | |
| S269 | 2 | 3 | yes | S061 | |
| S270 | 2 | 3 | yes | S239 | |
| S271 | 2 | 2 | yes | S008 | |
| S272 | 2 | 2 | yes | S079 | |
| S273 | 2 | 2 | yes | S051 | |
| S274 | 1 | 2 | yes | S243 | |
| S275 | 0 | 1 | yes | S195 | |
| S276 | 1 | 1 | yes | S248 | |
| S277 | 2 | 3 | yes | | |
| S278 | 1 | 1 | yes | S168 | |
| S279 | 1 | 2 | yes | S181 | |
| S280 | 1 | 2 | yes | S247 | |
| S281 | 2 | 2 | yes | | |
| S282 | 1 | 1 | yes | S118 | |
| S283 | 0 | 1 | yes | S141 | Narrower than S141, and true |
| S284 | 1 | 1 | yes | S108 | |
| S285 | 2 | 2 | yes | S191 | |
| S286 | 1 | 1 | yes | | |
| S287 | 2 | 3 | yes | S068 | |
| S288 | 1 | 1 | yes | | Refusal of a held name found in the code |
| S289 | 1 | 2 | yes | S208 | |
| S290 | 1 | 1 | yes | S172 | |
| S291 | 1 | 1 | yes | | |
| S292 | 1 | 1 | yes | | |
| S293 | 1 | 1 | yes | S267 | |
| S294 | 1 | 1 | yes | | |
| S295 | 1 | 1 | yes | S138 | |
| S296 | 3 | 3 | yes | S227 | |
| S297 | 1 | 2 | yes | S249 | |
| S298 | 1 | 1 | yes | S222 | |
| S299 | 2 | 3 | yes | S116 | |
| S300 | 3 | 3 | yes | S170 | |
| S301 | 2 | 2 | yes | S088 | |
| S302 | 1 | 2 | yes | | |
| S303 | 2 | 2 | yes | S165 | |
| S304 | 1 | 1 | yes | S099 | |
| S305 | 2 | 2 | yes | S063 | |
| S306 | 2 | 2 | yes | | |
| S307 | 1 | 1 | yes | S286 | |
