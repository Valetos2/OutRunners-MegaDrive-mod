 org $200000
vblank:
 cmpi.w #8,$ff8098
 bne.s .normal
 jsr sprite_dma
.normal:
 move.l #$40000010,4(a6)
 jsr $b4a0.l
 lea $fff580,a1
 move.w #$96e4,d0
 tst.b $ff81f1
 bne.s .selected
 lea $fffc80,a1
 move.w #$96e6,d0
.selected:
 cmpi.w #4,$ff8098
 bne.w setup_frame
 jsr $510.w
 move.w #$9580,4(a6)
 move.w d0,4(a6)
 move.l #$977f93c0,4(a6)
 move.w #$9401,4(a6)
 move.l #$78000082,$ff825c
 move.l $ff825c,4(a6)
 jsr $526.w
 move.l #$c0480000,4(a6)
 move.w $fffff1d0.w,(a6)
 move.w $fffff1d2.w,(a6)
 move.w $fffff1d4.w,(a6)
 move.w $fffff1d6.w,(a6)
 move.w $fffff1d8.w,(a6)
 move.w $fffff1da.w,(a6)
 move.w $fffff1dc.w,(a6)
 move.w $fffff1de.w,(a6)
 move.w $fffff1e0.w,(a6)
 move.w $fffff1e2.w,(a6)
 move.w $fffff1e4.w,(a6)
 move.w $fffff1e6.w,(a6)
 move.l #$c07a0000,4(a6)
 move.w $fffff1e8.w,(a6)
 move.w $fffff1ea.w,(a6)
 move.w $fffff1ec.w,(a6)
 move.l #$c0720000,4(a6)
 move.w $fffff1ee.w,(a6)
 move.w $fffff1f0.w,(a6)
 move.w $fffff1f2.w,(a6)
 move.l #$c03c0000,4(a6)
 move.w $fffff1f4.w,(a6)
 move.w $fffff1f6.w,(a6)
 move.l #$67400000,4(a6)
 move.l #$44444444,(a6)
 move.l #$44444444,(a6)
 move.l #$44444444,(a6)
 move.l #$44444444,(a6)
 move.l #$44444444,(a6)
 move.l #$44444444,(a6)
 move.l #$44444444,(a6)
 move.l #$44444444,(a6)
 move.l #$7c000002,4(a6)
 move.w #$148,(a6)
 move.l #$7c080002,4(a6)
 move.w #$148,(a6)
setup_frame:
 move.l #$40000010,4(a6)
 move.l (a1),(a6)
 move.w #$4ef9,$ffc800
 move.l #hint,$ffc802
 move.l #table_a,$ffc808
 tst.b $ff81f1
 bne.s .set
 move.l #table_b,$ffc808
.set:
 move.w #$8a00,4(a6)
 move.w #$8014,4(a6)
 rts
hint:
 movem.l d0/a0,-(sp)
 move.w $c00008,d0
 lsr.w #8,d0
 cmpi.w #223,d0
 bcc.w hint_end
 lsl.w #2,d0
 movea.l $ffc808,a0
 movea.l (a0,d0.w),a0
 jmp (a0)
table_a:
 dc.l line_a_1
 dc.l line_a_2
 dc.l line_a_3
 dc.l line_a_4
 dc.l line_a_5
 dc.l line_a_6
 dc.l line_a_7
 dc.l line_a_8
 dc.l line_a_9
 dc.l line_a_10
 dc.l line_a_11
 dc.l line_a_12
 dc.l line_a_13
 dc.l line_a_14
 dc.l line_a_15
 dc.l line_a_16
 dc.l line_a_17
 dc.l line_a_18
 dc.l line_a_19
 dc.l line_a_20
 dc.l line_a_21
 dc.l line_a_22
 dc.l line_a_23
 dc.l line_a_24
 dc.l line_a_25
 dc.l line_a_26
 dc.l line_a_27
 dc.l line_a_28
 dc.l line_a_29
 dc.l line_a_30
 dc.l line_a_31
 dc.l line_a_32
 dc.l line_a_33
 dc.l line_a_34
 dc.l line_a_35
 dc.l line_a_36
 dc.l line_a_37
 dc.l line_a_38
 dc.l line_a_39
 dc.l line_a_40
 dc.l line_a_41
 dc.l line_a_42
 dc.l line_a_43
 dc.l line_a_44
 dc.l line_a_45
 dc.l line_a_46
 dc.l line_a_47
 dc.l line_a_48
 dc.l line_a_49
 dc.l line_a_50
 dc.l line_a_51
 dc.l line_a_52
 dc.l line_a_53
 dc.l line_a_54
 dc.l line_a_55
 dc.l line_a_56
 dc.l line_a_57
 dc.l line_a_58
 dc.l line_a_59
 dc.l line_a_60
 dc.l line_a_61
 dc.l line_a_62
 dc.l line_a_63
 dc.l line_a_64
 dc.l line_a_65
 dc.l line_a_66
 dc.l line_a_67
 dc.l line_a_68
 dc.l line_a_69
 dc.l line_a_70
 dc.l line_a_71
 dc.l line_a_72
 dc.l line_a_73
 dc.l line_a_74
 dc.l line_a_75
 dc.l line_a_76
 dc.l line_a_77
 dc.l line_a_78
 dc.l line_a_79
 dc.l line_a_80
 dc.l line_a_81
 dc.l line_a_82
 dc.l line_a_83
 dc.l line_a_84
 dc.l line_a_85
 dc.l line_a_86
 dc.l line_a_87
 dc.l line_a_88
 dc.l line_a_89
 dc.l line_a_90
 dc.l line_a_91
 dc.l line_a_92
 dc.l line_a_93
 dc.l line_a_94
 dc.l line_a_95
 dc.l line_a_96
 dc.l line_a_97
 dc.l line_a_98
 dc.l line_a_99
 dc.l line_a_100
 dc.l line_a_101
 dc.l line_a_102
 dc.l line_a_103
 dc.l line_a_104
 dc.l line_a_105
 dc.l line_a_106
 dc.l line_a_107
 dc.l line_a_108
 dc.l line_a_109
 dc.l line_a_110
 dc.l line_a_111
 dc.l line_a_112
 dc.l line_a_113
 dc.l line_a_114
 dc.l line_a_115
 dc.l line_a_116
 dc.l line_a_117
 dc.l line_a_118
 dc.l line_a_119
 dc.l line_a_120
 dc.l line_a_121
 dc.l line_a_122
 dc.l line_a_123
 dc.l line_a_124
 dc.l line_a_125
 dc.l line_a_126
 dc.l line_a_127
 dc.l line_a_128
 dc.l line_a_129
 dc.l line_a_130
 dc.l line_a_131
 dc.l line_a_132
 dc.l line_a_133
 dc.l line_a_134
 dc.l line_a_135
 dc.l line_a_136
 dc.l line_a_137
 dc.l line_a_138
 dc.l line_a_139
 dc.l line_a_140
 dc.l line_a_141
 dc.l line_a_142
 dc.l line_a_143
 dc.l line_a_144
 dc.l line_a_145
 dc.l line_a_146
 dc.l line_a_147
 dc.l line_a_148
 dc.l line_a_149
 dc.l line_a_150
 dc.l line_a_151
 dc.l line_a_152
 dc.l line_a_153
 dc.l line_a_154
 dc.l line_a_155
 dc.l line_a_156
 dc.l line_a_157
 dc.l line_a_158
 dc.l line_a_159
 dc.l line_a_160
 dc.l line_a_161
 dc.l line_a_162
 dc.l line_a_163
 dc.l line_a_164
 dc.l line_a_165
 dc.l line_a_166
 dc.l line_a_167
 dc.l line_a_168
 dc.l line_a_169
 dc.l line_a_170
 dc.l line_a_171
 dc.l line_a_172
 dc.l line_a_173
 dc.l line_a_174
 dc.l line_a_175
 dc.l line_a_176
 dc.l line_a_177
 dc.l line_a_178
 dc.l line_a_179
 dc.l line_a_180
 dc.l line_a_181
 dc.l line_a_182
 dc.l line_a_183
 dc.l line_a_184
 dc.l line_a_185
 dc.l line_a_186
 dc.l line_a_187
 dc.l line_a_188
 dc.l line_a_189
 dc.l line_a_190
 dc.l line_a_191
 dc.l line_a_192
 dc.l line_a_193
 dc.l line_a_194
 dc.l line_a_195
 dc.l line_a_196
 dc.l line_a_197
 dc.l line_a_198
 dc.l line_a_199
 dc.l line_a_200
 dc.l line_a_201
 dc.l line_a_202
 dc.l line_a_203
 dc.l line_a_204
 dc.l line_a_205
 dc.l line_a_206
 dc.l line_a_207
 dc.l line_a_208
 dc.l line_a_209
 dc.l line_a_210
 dc.l line_a_211
 dc.l line_a_212
 dc.l line_a_213
 dc.l line_a_214
 dc.l line_a_215
 dc.l line_a_216
 dc.l line_a_217
 dc.l line_a_218
 dc.l line_a_219
 dc.l line_a_220
 dc.l line_a_221
 dc.l line_a_222
 dc.l line_a_223
table_b:
 dc.l line_b_1
 dc.l line_b_2
 dc.l line_b_3
 dc.l line_b_4
 dc.l line_b_5
 dc.l line_b_6
 dc.l line_b_7
 dc.l line_b_8
 dc.l line_b_9
 dc.l line_b_10
 dc.l line_b_11
 dc.l line_b_12
 dc.l line_b_13
 dc.l line_b_14
 dc.l line_b_15
 dc.l line_b_16
 dc.l line_b_17
 dc.l line_b_18
 dc.l line_b_19
 dc.l line_b_20
 dc.l line_b_21
 dc.l line_b_22
 dc.l line_b_23
 dc.l line_b_24
 dc.l line_b_25
 dc.l line_b_26
 dc.l line_b_27
 dc.l line_b_28
 dc.l line_b_29
 dc.l line_b_30
 dc.l line_b_31
 dc.l line_b_32
 dc.l line_b_33
 dc.l line_b_34
 dc.l line_b_35
 dc.l line_b_36
 dc.l line_b_37
 dc.l line_b_38
 dc.l line_b_39
 dc.l line_b_40
 dc.l line_b_41
 dc.l line_b_42
 dc.l line_b_43
 dc.l line_b_44
 dc.l line_b_45
 dc.l line_b_46
 dc.l line_b_47
 dc.l line_b_48
 dc.l line_b_49
 dc.l line_b_50
 dc.l line_b_51
 dc.l line_b_52
 dc.l line_b_53
 dc.l line_b_54
 dc.l line_b_55
 dc.l line_b_56
 dc.l line_b_57
 dc.l line_b_58
 dc.l line_b_59
 dc.l line_b_60
 dc.l line_b_61
 dc.l line_b_62
 dc.l line_b_63
 dc.l line_b_64
 dc.l line_b_65
 dc.l line_b_66
 dc.l line_b_67
 dc.l line_b_68
 dc.l line_b_69
 dc.l line_b_70
 dc.l line_b_71
 dc.l line_b_72
 dc.l line_b_73
 dc.l line_b_74
 dc.l line_b_75
 dc.l line_b_76
 dc.l line_b_77
 dc.l line_b_78
 dc.l line_b_79
 dc.l line_b_80
 dc.l line_b_81
 dc.l line_b_82
 dc.l line_b_83
 dc.l line_b_84
 dc.l line_b_85
 dc.l line_b_86
 dc.l line_b_87
 dc.l line_b_88
 dc.l line_b_89
 dc.l line_b_90
 dc.l line_b_91
 dc.l line_b_92
 dc.l line_b_93
 dc.l line_b_94
 dc.l line_b_95
 dc.l line_b_96
 dc.l line_b_97
 dc.l line_b_98
 dc.l line_b_99
 dc.l line_b_100
 dc.l line_b_101
 dc.l line_b_102
 dc.l line_b_103
 dc.l line_b_104
 dc.l line_b_105
 dc.l line_b_106
 dc.l line_b_107
 dc.l line_b_108
 dc.l line_b_109
 dc.l line_b_110
 dc.l line_b_111
 dc.l line_b_112
 dc.l line_b_113
 dc.l line_b_114
 dc.l line_b_115
 dc.l line_b_116
 dc.l line_b_117
 dc.l line_b_118
 dc.l line_b_119
 dc.l line_b_120
 dc.l line_b_121
 dc.l line_b_122
 dc.l line_b_123
 dc.l line_b_124
 dc.l line_b_125
 dc.l line_b_126
 dc.l line_b_127
 dc.l line_b_128
 dc.l line_b_129
 dc.l line_b_130
 dc.l line_b_131
 dc.l line_b_132
 dc.l line_b_133
 dc.l line_b_134
 dc.l line_b_135
 dc.l line_b_136
 dc.l line_b_137
 dc.l line_b_138
 dc.l line_b_139
 dc.l line_b_140
 dc.l line_b_141
 dc.l line_b_142
 dc.l line_b_143
 dc.l line_b_144
 dc.l line_b_145
 dc.l line_b_146
 dc.l line_b_147
 dc.l line_b_148
 dc.l line_b_149
 dc.l line_b_150
 dc.l line_b_151
 dc.l line_b_152
 dc.l line_b_153
 dc.l line_b_154
 dc.l line_b_155
 dc.l line_b_156
 dc.l line_b_157
 dc.l line_b_158
 dc.l line_b_159
 dc.l line_b_160
 dc.l line_b_161
 dc.l line_b_162
 dc.l line_b_163
 dc.l line_b_164
 dc.l line_b_165
 dc.l line_b_166
 dc.l line_b_167
 dc.l line_b_168
 dc.l line_b_169
 dc.l line_b_170
 dc.l line_b_171
 dc.l line_b_172
 dc.l line_b_173
 dc.l line_b_174
 dc.l line_b_175
 dc.l line_b_176
 dc.l line_b_177
 dc.l line_b_178
 dc.l line_b_179
 dc.l line_b_180
 dc.l line_b_181
 dc.l line_b_182
 dc.l line_b_183
 dc.l line_b_184
 dc.l line_b_185
 dc.l line_b_186
 dc.l line_b_187
 dc.l line_b_188
 dc.l line_b_189
 dc.l line_b_190
 dc.l line_b_191
 dc.l line_b_192
 dc.l line_b_193
 dc.l line_b_194
 dc.l line_b_195
 dc.l line_b_196
 dc.l line_b_197
 dc.l line_b_198
 dc.l line_b_199
 dc.l line_b_200
 dc.l line_b_201
 dc.l line_b_202
 dc.l line_b_203
 dc.l line_b_204
 dc.l line_b_205
 dc.l line_b_206
 dc.l line_b_207
 dc.l line_b_208
 dc.l line_b_209
 dc.l line_b_210
 dc.l line_b_211
 dc.l line_b_212
 dc.l line_b_213
 dc.l line_b_214
 dc.l line_b_215
 dc.l line_b_216
 dc.l line_b_217
 dc.l line_b_218
 dc.l line_b_219
 dc.l line_b_220
 dc.l line_b_221
 dc.l line_b_222
 dc.l line_b_223
chain_a:
line_a_1:
 move.l #$40000010,4(a6)
 move.w $fffff580.w,d0
 addi.w #$ffff,d0
 swap d0
 move.w #503,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_2:
 move.l #$40000010,4(a6)
 move.w $fffff580.w,d0
 addi.w #$fffe,d0
 swap d0
 move.w #502,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_3:
 move.l #$40000010,4(a6)
 move.w $fffff584.w,d0
 addi.w #$fffe,d0
 swap d0
 move.w #501,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_4:
 move.l #$40000010,4(a6)
 move.w $fffff584.w,d0
 addi.w #$fffd,d0
 swap d0
 move.w #500,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_5:
 move.l #$40000010,4(a6)
 move.w $fffff588.w,d0
 addi.w #$fffd,d0
 swap d0
 move.w #499,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_6:
 move.l #$40000010,4(a6)
 move.w $fffff588.w,d0
 addi.w #$fffc,d0
 swap d0
 move.w #498,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_7:
 move.l #$40000010,4(a6)
 move.w $fffff58c.w,d0
 addi.w #$fffc,d0
 swap d0
 move.w #497,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_8:
 move.l #$40000010,4(a6)
 move.w $fffff58c.w,d0
 addi.w #$fffb,d0
 swap d0
 move.w #496,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_9:
 move.l #$40000010,4(a6)
 move.w $fffff58c.w,d0
 addi.w #$fffa,d0
 swap d0
 move.w #495,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_10:
 move.l #$40000010,4(a6)
 move.w $fffff590.w,d0
 addi.w #$fffa,d0
 swap d0
 move.w #494,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_11:
 move.l #$40000010,4(a6)
 move.w $fffff590.w,d0
 addi.w #$fff9,d0
 swap d0
 move.w #493,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_12:
 move.l #$40000010,4(a6)
 move.w $fffff594.w,d0
 addi.w #$fff9,d0
 swap d0
 move.w #492,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_13:
 move.l #$40000010,4(a6)
 move.w $fffff594.w,d0
 addi.w #$fff8,d0
 swap d0
 move.w #491,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_14:
 move.l #$40000010,4(a6)
 move.w $fffff598.w,d0
 addi.w #$fff8,d0
 swap d0
 move.w #490,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_15:
 move.l #$40000010,4(a6)
 move.w $fffff598.w,d0
 addi.w #$fff7,d0
 swap d0
 move.w #489,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_16:
 move.l #$40000010,4(a6)
 move.w $fffff59c.w,d0
 addi.w #$fff7,d0
 swap d0
 move.w #488,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_17:
 move.l #$40000010,4(a6)
 move.w $fffff59c.w,d0
 addi.w #$fff6,d0
 swap d0
 move.w #487,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_18:
 move.l #$40000010,4(a6)
 move.w $fffff59c.w,d0
 addi.w #$fff5,d0
 swap d0
 move.w #486,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_19:
 move.l #$40000010,4(a6)
 move.w $fffff5a0.w,d0
 addi.w #$fff5,d0
 swap d0
 move.w #485,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_20:
 move.l #$40000010,4(a6)
 move.w $fffff5a0.w,d0
 addi.w #$fff4,d0
 swap d0
 move.w #484,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_21:
 move.l #$40000010,4(a6)
 move.w $fffff5a4.w,d0
 addi.w #$fff4,d0
 swap d0
 move.w #483,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_22:
 move.l #$40000010,4(a6)
 move.w $fffff5a4.w,d0
 addi.w #$fff3,d0
 swap d0
 move.w #482,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_23:
 move.l #$40000010,4(a6)
 move.w $fffff5a8.w,d0
 addi.w #$fff3,d0
 swap d0
 move.w #481,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_24:
 move.l #$40000010,4(a6)
 move.w $fffff5a8.w,d0
 addi.w #$fff2,d0
 swap d0
 move.w #480,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_25:
 move.l #$40000010,4(a6)
 move.w $fffff5ac.w,d0
 addi.w #$fff2,d0
 swap d0
 move.w #479,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_26:
 move.l #$40000010,4(a6)
 move.w $fffff5ac.w,d0
 addi.w #$fff1,d0
 swap d0
 move.w #478,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_27:
 move.l #$40000010,4(a6)
 move.w $fffff5ac.w,d0
 addi.w #$fff0,d0
 swap d0
 move.w #477,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_28:
 move.l #$40000010,4(a6)
 move.w $fffff5b0.w,d0
 addi.w #$fff0,d0
 swap d0
 move.w #476,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_29:
 move.l #$40000010,4(a6)
 move.w $fffff5b0.w,d0
 addi.w #$ffef,d0
 swap d0
 move.w #475,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_30:
 move.l #$40000010,4(a6)
 move.w $fffff5b4.w,d0
 addi.w #$ffef,d0
 swap d0
 move.w #474,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_31:
 move.l #$40000010,4(a6)
 move.w $fffff5b4.w,d0
 addi.w #$ffee,d0
 swap d0
 move.w #473,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_32:
 move.l #$40000010,4(a6)
 move.w $fffff5b8.w,d0
 addi.w #$ffee,d0
 swap d0
 move.w #472,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_33:
 move.l #$40000010,4(a6)
 move.w $fffff5b8.w,d0
 addi.w #$ffed,d0
 swap d0
 move.w #471,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_34:
 move.l #$40000010,4(a6)
 move.w $fffff5b8.w,d0
 addi.w #$ffec,d0
 swap d0
 move.w #470,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_35:
 move.l #$40000010,4(a6)
 move.w $fffff5bc.w,d0
 addi.w #$ffec,d0
 swap d0
 move.w #469,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_36:
 move.l #$40000010,4(a6)
 move.w $fffff5bc.w,d0
 addi.w #$ffeb,d0
 swap d0
 move.w #468,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_37:
 move.l #$40000010,4(a6)
 move.w $fffff5c0.w,d0
 addi.w #$ffeb,d0
 swap d0
 move.w #467,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_38:
 move.l #$40000010,4(a6)
 move.w $fffff5c0.w,d0
 addi.w #$ffea,d0
 swap d0
 move.w #466,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_39:
 move.l #$40000010,4(a6)
 move.w $fffff5c4.w,d0
 addi.w #$ffea,d0
 swap d0
 move.w #465,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_40:
 move.l #$40000010,4(a6)
 move.w $fffff5c4.w,d0
 addi.w #$ffe9,d0
 swap d0
 move.w $fffff582.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_41:
 move.l #$40000010,4(a6)
 move.w $fffff5c8.w,d0
 addi.w #$ffe9,d0
 swap d0
 move.w $fffff586.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_42:
 move.l #$40000010,4(a6)
 move.w $fffff5c8.w,d0
 addi.w #$ffe8,d0
 swap d0
 move.w $fffff58a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_43:
 move.l #$40000010,4(a6)
 move.w $fffff5c8.w,d0
 addi.w #$ffe7,d0
 swap d0
 move.w $fffff58e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_44:
 move.l #$40000010,4(a6)
 move.w $fffff5cc.w,d0
 addi.w #$ffe7,d0
 swap d0
 move.w $fffff592.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_45:
 move.l #$40000010,4(a6)
 move.w $fffff5cc.w,d0
 addi.w #$ffe6,d0
 swap d0
 move.w $fffff596.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_46:
 move.l #$40000010,4(a6)
 move.w $fffff5d0.w,d0
 addi.w #$ffe6,d0
 swap d0
 move.w $fffff59a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_47:
 move.l #$40000010,4(a6)
 move.w $fffff5d0.w,d0
 addi.w #$ffe5,d0
 swap d0
 move.w $fffff59e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_48:
 move.l #$40000010,4(a6)
 move.w $fffff5d4.w,d0
 addi.w #$ffe5,d0
 swap d0
 move.w $fffff5a2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_49:
 move.l #$40000010,4(a6)
 move.w $fffff5d4.w,d0
 addi.w #$ffe4,d0
 swap d0
 move.w $fffff5a6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_50:
 move.l #$40000010,4(a6)
 move.w $fffff5d8.w,d0
 addi.w #$ffe4,d0
 swap d0
 move.w $fffff5aa.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_51:
 move.l #$40000010,4(a6)
 move.w $fffff5d8.w,d0
 addi.w #$ffe3,d0
 swap d0
 move.w $fffff5ae.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_52:
 move.l #$40000010,4(a6)
 move.w $fffff5d8.w,d0
 addi.w #$ffe2,d0
 swap d0
 move.w $fffff5b2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_53:
 move.l #$40000010,4(a6)
 move.w $fffff5dc.w,d0
 addi.w #$ffe2,d0
 swap d0
 move.w $fffff5b6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_54:
 move.l #$40000010,4(a6)
 move.w $fffff5dc.w,d0
 addi.w #$ffe1,d0
 swap d0
 move.w $fffff5ba.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_55:
 move.l #$40000010,4(a6)
 move.w $fffff5e0.w,d0
 addi.w #$ffe1,d0
 swap d0
 move.w $fffff5be.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_56:
 move.l #$40000010,4(a6)
 move.w $fffff5e0.w,d0
 addi.w #$ffe0,d0
 swap d0
 move.w $fffff5c2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_57:
 move.l #$40000010,4(a6)
 move.w $fffff5e4.w,d0
 addi.w #$ffe0,d0
 swap d0
 move.w $fffff5c6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_58:
 move.l #$40000010,4(a6)
 move.w $fffff5e4.w,d0
 addi.w #$ffdf,d0
 swap d0
 move.w $fffff5ca.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_59:
 move.l #$40000010,4(a6)
 move.w $fffff5e4.w,d0
 addi.w #$ffde,d0
 swap d0
 move.w $fffff5ce.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_60:
 move.l #$40000010,4(a6)
 move.w $fffff5e8.w,d0
 addi.w #$ffde,d0
 swap d0
 move.w $fffff5d2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_61:
 move.l #$40000010,4(a6)
 move.w $fffff5e8.w,d0
 addi.w #$ffdd,d0
 swap d0
 move.w $fffff5d6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_62:
 move.l #$40000010,4(a6)
 move.w $fffff5ec.w,d0
 addi.w #$ffdd,d0
 swap d0
 move.w $fffff5da.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_63:
 move.l #$40000010,4(a6)
 move.w $fffff5ec.w,d0
 addi.w #$ffdc,d0
 swap d0
 move.w $fffff5de.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_64:
 move.l #$40000010,4(a6)
 move.w $fffff5f0.w,d0
 addi.w #$ffdc,d0
 swap d0
 move.w $fffff5e2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_65:
 move.l #$40000010,4(a6)
 move.w $fffff5f0.w,d0
 addi.w #$ffdb,d0
 swap d0
 move.w $fffff5e6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_66:
 move.l #$40000010,4(a6)
 move.w $fffff5f4.w,d0
 addi.w #$ffdb,d0
 swap d0
 move.w $fffff5ea.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_67:
 move.l #$40000010,4(a6)
 move.w $fffff5f4.w,d0
 addi.w #$ffda,d0
 swap d0
 move.w $fffff5ee.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_68:
 move.l #$40000010,4(a6)
 move.w $fffff5f4.w,d0
 addi.w #$ffd9,d0
 swap d0
 move.w $fffff5f2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_69:
 move.l #$40000010,4(a6)
 move.w $fffff5f8.w,d0
 addi.w #$ffd9,d0
 swap d0
 move.w $fffff5f6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_70:
 move.l #$40000010,4(a6)
 move.w $fffff5f8.w,d0
 addi.w #$ffd8,d0
 swap d0
 move.w $fffff5fa.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_71:
 move.l #$40000010,4(a6)
 move.w $fffff5fc.w,d0
 addi.w #$ffd8,d0
 swap d0
 move.w $fffff5fe.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_72:
 move.l #$40000010,4(a6)
 move.w $fffff5fc.w,d0
 addi.w #$ffd7,d0
 swap d0
 move.w $fffff602.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_73:
 move.l #$40000010,4(a6)
 move.w $fffff600.w,d0
 addi.w #$ffd7,d0
 swap d0
 move.w $fffff606.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_74:
 move.l #$40000010,4(a6)
 move.w $fffff600.w,d0
 addi.w #$ffd6,d0
 swap d0
 move.w $fffff60a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_75:
 move.l #$40000010,4(a6)
 move.w $fffff604.w,d0
 addi.w #$ffd6,d0
 swap d0
 move.w $fffff60e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_76:
 move.l #$40000010,4(a6)
 move.w $fffff604.w,d0
 addi.w #$ffd5,d0
 swap d0
 move.w $fffff612.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_77:
 move.l #$40000010,4(a6)
 move.w $fffff604.w,d0
 addi.w #$ffd4,d0
 swap d0
 move.w $fffff616.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_78:
 move.l #$40000010,4(a6)
 move.w $fffff608.w,d0
 addi.w #$ffd4,d0
 swap d0
 move.w $fffff61a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_79:
 move.l #$40000010,4(a6)
 move.w $fffff608.w,d0
 addi.w #$ffd3,d0
 swap d0
 move.w $fffff61e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_80:
 move.l #$40000010,4(a6)
 move.w $fffff60c.w,d0
 addi.w #$ffd3,d0
 swap d0
 move.w $fffff622.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_81:
 move.l #$40000010,4(a6)
 move.w $fffff60c.w,d0
 addi.w #$ffd2,d0
 swap d0
 move.w $fffff626.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_82:
 move.l #$40000010,4(a6)
 move.w $fffff610.w,d0
 addi.w #$ffd2,d0
 swap d0
 move.w $fffff62a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_83:
 move.l #$40000010,4(a6)
 move.w $fffff610.w,d0
 addi.w #$ffd1,d0
 swap d0
 move.w $fffff62e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_84:
 move.l #$40000010,4(a6)
 move.w $fffff610.w,d0
 addi.w #$ffd0,d0
 swap d0
 move.w $fffff632.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_85:
 move.l #$40000010,4(a6)
 move.w $fffff614.w,d0
 addi.w #$ffd0,d0
 swap d0
 move.w $fffff636.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_86:
 move.l #$40000010,4(a6)
 move.w $fffff614.w,d0
 addi.w #$ffcf,d0
 swap d0
 move.w $fffff63a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_87:
 move.l #$40000010,4(a6)
 move.w $fffff618.w,d0
 addi.w #$ffcf,d0
 swap d0
 move.w $fffff63e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_88:
 move.l #$40000010,4(a6)
 move.w $fffff618.w,d0
 addi.w #$ffce,d0
 swap d0
 move.w $fffff642.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_89:
 move.l #$40000010,4(a6)
 move.w $fffff61c.w,d0
 addi.w #$ffce,d0
 swap d0
 move.w $fffff646.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_90:
 move.l #$40000010,4(a6)
 move.w $fffff61c.w,d0
 addi.w #$ffcd,d0
 swap d0
 move.w $fffff64a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_91:
 move.l #$40000010,4(a6)
 move.w $fffff620.w,d0
 addi.w #$ffcd,d0
 swap d0
 move.w $fffff64e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_92:
 move.l #$40000010,4(a6)
 move.w $fffff620.w,d0
 addi.w #$ffcc,d0
 swap d0
 move.w $fffff652.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_93:
 move.l #$40000010,4(a6)
 move.w $fffff620.w,d0
 addi.w #$ffcb,d0
 swap d0
 move.w $fffff656.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_94:
 move.l #$40000010,4(a6)
 move.w $fffff624.w,d0
 addi.w #$ffcb,d0
 swap d0
 move.w $fffff65a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_95:
 move.l #$40000010,4(a6)
 move.w $fffff624.w,d0
 addi.w #$ffca,d0
 swap d0
 move.w $fffff65e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_96:
 move.l #$40000010,4(a6)
 move.w $fffff628.w,d0
 addi.w #$ffca,d0
 swap d0
 move.w $fffff662.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_97:
 move.l #$40000010,4(a6)
 move.w $fffff628.w,d0
 addi.w #$ffc9,d0
 swap d0
 move.w $fffff666.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_98:
 move.l #$40000010,4(a6)
 move.w $fffff62c.w,d0
 addi.w #$ffc9,d0
 swap d0
 move.w $fffff66a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_99:
 move.l #$40000010,4(a6)
 move.w $fffff62c.w,d0
 addi.w #$ffc8,d0
 swap d0
 move.w $fffff66e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_100:
 move.l #$40000010,4(a6)
 move.w $fffff630.w,d0
 addi.w #$ffc8,d0
 swap d0
 move.w $fffff672.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_101:
 move.l #$40000010,4(a6)
 move.w $fffff630.w,d0
 addi.w #$ffc7,d0
 swap d0
 move.w $fffff676.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_102:
 move.l #$40000010,4(a6)
 move.w $fffff630.w,d0
 addi.w #$ffc6,d0
 swap d0
 move.w $fffff67a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_103:
 move.l #$40000010,4(a6)
 move.w $fffff634.w,d0
 addi.w #$ffc6,d0
 swap d0
 move.w $fffff67e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_104:
 move.l #$40000010,4(a6)
 move.w $fffff634.w,d0
 addi.w #$ffc5,d0
 swap d0
 move.w $fffff682.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_105:
 move.l #$40000010,4(a6)
 move.w $fffff638.w,d0
 addi.w #$ffc5,d0
 swap d0
 move.w $fffff686.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_106:
 move.l #$40000010,4(a6)
 move.w $fffff638.w,d0
 addi.w #$ffc4,d0
 swap d0
 move.w $fffff68a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_107:
 move.l #$40000010,4(a6)
 move.w $fffff63c.w,d0
 addi.w #$ffc4,d0
 swap d0
 move.w $fffff68e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_108:
 move.l #$40000010,4(a6)
 move.w $fffff63c.w,d0
 addi.w #$ffc3,d0
 swap d0
 move.w $fffff692.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_109:
 move.l #$40000010,4(a6)
 move.w $fffff63c.w,d0
 addi.w #$ffc2,d0
 swap d0
 move.w $fffff696.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_110:
 move.l #$40000010,4(a6)
 move.w $fffff640.w,d0
 addi.w #$ffc2,d0
 swap d0
 move.w $fffff69a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_111:
 move.l #$40000010,4(a6)
 move.w $fffff640.w,d0
 addi.w #$ffc1,d0
 swap d0
 move.w $fffff69e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_112:
 move.l #$40000010,4(a6)
 move.w $fffff644.w,d0
 addi.w #$ffc1,d0
 swap d0
 move.w $fffff6a2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_113:
 move.l #$40000010,4(a6)
 move.w $fffff644.w,d0
 addi.w #$ffc0,d0
 swap d0
 move.w $fffff6a6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_114:
 move.l #$40000010,4(a6)
 move.w $fffff648.w,d0
 addi.w #$ffc0,d0
 swap d0
 move.w $fffff6aa.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_115:
 move.l #$40000010,4(a6)
 move.w $fffff648.w,d0
 addi.w #$ffbf,d0
 swap d0
 move.w $fffff6ae.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_116:
 move.l #$40000010,4(a6)
 move.w $fffff64c.w,d0
 addi.w #$ffbf,d0
 swap d0
 move.w $fffff6b2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_117:
 move.l #$40000010,4(a6)
 move.w $fffff64c.w,d0
 addi.w #$ffbe,d0
 swap d0
 move.w $fffff6b6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_118:
 move.l #$40000010,4(a6)
 move.w $fffff64c.w,d0
 addi.w #$ffbd,d0
 swap d0
 move.w $fffff6ba.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_119:
 move.l #$40000010,4(a6)
 move.w $fffff650.w,d0
 addi.w #$ffbd,d0
 swap d0
 move.w $fffff6be.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_120:
 move.l #$40000010,4(a6)
 move.w $fffff650.w,d0
 addi.w #$ffbc,d0
 swap d0
 move.w $fffff6c2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_121:
 move.l #$40000010,4(a6)
 move.w $fffff654.w,d0
 addi.w #$ffbc,d0
 swap d0
 move.w $fffff6c6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_122:
 move.l #$40000010,4(a6)
 move.w $fffff654.w,d0
 addi.w #$ffbb,d0
 swap d0
 move.w $fffff6ca.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_123:
 move.l #$40000010,4(a6)
 move.w $fffff658.w,d0
 addi.w #$ffbb,d0
 swap d0
 move.w $fffff6ce.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_124:
 move.l #$40000010,4(a6)
 move.w $fffff658.w,d0
 addi.w #$ffba,d0
 swap d0
 move.w $fffff6d2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_125:
 move.l #$40000010,4(a6)
 move.w $fffff65c.w,d0
 addi.w #$ffba,d0
 swap d0
 move.w $fffff6d6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_126:
 move.l #$40000010,4(a6)
 move.w $fffff65c.w,d0
 addi.w #$ffb9,d0
 swap d0
 move.w $fffff6da.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_127:
 move.l #$40000010,4(a6)
 move.w $fffff65c.w,d0
 addi.w #$ffb8,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_128:
 move.l #$40000010,4(a6)
 move.w $fffff660.w,d0
 addi.w #$ffb8,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffd7,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_129:
 move.l #$40000010,4(a6)
 move.w $fffff660.w,d0
 addi.w #$ffb7,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffd6,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_130:
 move.l #$40000010,4(a6)
 move.w $fffff664.w,d0
 addi.w #$ffb7,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffd5,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_131:
 move.l #$40000010,4(a6)
 move.w $fffff664.w,d0
 addi.w #$ffb6,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffd4,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_132:
 move.l #$40000010,4(a6)
 move.w $fffff668.w,d0
 addi.w #$ffb6,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffd3,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_133:
 move.l #$40000010,4(a6)
 move.w $fffff668.w,d0
 addi.w #$ffb5,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffd2,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_134:
 move.l #$40000010,4(a6)
 move.w $fffff668.w,d0
 addi.w #$ffb4,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffd1,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_135:
 move.l #$40000010,4(a6)
 move.w $fffff66c.w,d0
 addi.w #$ffb4,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffd0,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_136:
 move.l #$40000010,4(a6)
 move.w $fffff66c.w,d0
 addi.w #$ffb3,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffcf,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_137:
 move.l #$40000010,4(a6)
 move.w $fffff670.w,d0
 addi.w #$ffb3,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffce,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_138:
 move.l #$40000010,4(a6)
 move.w $fffff670.w,d0
 addi.w #$ffb2,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffcd,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_139:
 move.l #$40000010,4(a6)
 move.w $fffff674.w,d0
 addi.w #$ffb2,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffcc,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_140:
 move.l #$40000010,4(a6)
 move.w $fffff674.w,d0
 addi.w #$ffb1,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffcb,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_141:
 move.l #$40000010,4(a6)
 move.w $fffff678.w,d0
 addi.w #$ffb1,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffca,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_142:
 move.l #$40000010,4(a6)
 move.w $fffff678.w,d0
 addi.w #$ffb0,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffc9,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_143:
 move.l #$40000010,4(a6)
 move.w $fffff678.w,d0
 addi.w #$ffaf,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffc8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_144:
 move.l #$40000010,4(a6)
 move.w $fffff67c.w,d0
 addi.w #$ffaf,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffc7,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_145:
 move.l #$40000010,4(a6)
 move.w $fffff67c.w,d0
 addi.w #$ffae,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffc6,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_146:
 move.l #$40000010,4(a6)
 move.w $fffff680.w,d0
 addi.w #$ffae,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffc5,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_147:
 move.l #$40000010,4(a6)
 move.w $fffff680.w,d0
 addi.w #$ffad,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffc4,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_148:
 move.l #$40000010,4(a6)
 move.w $fffff684.w,d0
 addi.w #$ffad,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffc3,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_149:
 move.l #$40000010,4(a6)
 move.w $fffff684.w,d0
 addi.w #$ffac,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffc2,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_150:
 move.l #$40000010,4(a6)
 move.w $fffff688.w,d0
 addi.w #$ffac,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffc1,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_151:
 move.l #$40000010,4(a6)
 move.w $fffff688.w,d0
 addi.w #$ffab,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffc0,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_152:
 move.l #$40000010,4(a6)
 move.w $fffff688.w,d0
 addi.w #$ffaa,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffbf,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_153:
 move.l #$40000010,4(a6)
 move.w $fffff68c.w,d0
 addi.w #$ffaa,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffbe,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_154:
 move.l #$40000010,4(a6)
 move.w $fffff68c.w,d0
 addi.w #$ffa9,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffbd,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_155:
 move.l #$40000010,4(a6)
 move.w $fffff690.w,d0
 addi.w #$ffa9,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffbc,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_156:
 move.l #$40000010,4(a6)
 move.w $fffff690.w,d0
 addi.w #$ffa8,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffbb,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_157:
 move.l #$40000010,4(a6)
 move.w $fffff694.w,d0
 addi.w #$ffa8,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffba,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_158:
 move.l #$40000010,4(a6)
 move.w $fffff694.w,d0
 addi.w #$ffa7,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffb9,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_159:
 move.l #$40000010,4(a6)
 move.w $fffff694.w,d0
 addi.w #$ffa6,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffb8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_160:
 move.l #$40000010,4(a6)
 move.w $fffff698.w,d0
 addi.w #$ffa6,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffb7,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_161:
 move.l #$40000010,4(a6)
 move.w $fffff698.w,d0
 addi.w #$ffa5,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffb6,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_162:
 move.l #$40000010,4(a6)
 move.w $fffff69c.w,d0
 addi.w #$ffa5,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffb5,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_163:
 move.l #$40000010,4(a6)
 move.w $fffff69c.w,d0
 addi.w #$ffa4,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffb4,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_164:
 move.l #$40000010,4(a6)
 move.w $fffff6a0.w,d0
 addi.w #$ffa4,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffb3,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_165:
 move.l #$40000010,4(a6)
 move.w $fffff6a0.w,d0
 addi.w #$ffa3,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffb2,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_166:
 move.l #$40000010,4(a6)
 move.w $fffff6a4.w,d0
 addi.w #$ffa3,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffb1,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_167:
 move.l #$40000010,4(a6)
 move.w $fffff6a4.w,d0
 addi.w #$ffa2,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffb0,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_168:
 move.l #$40000010,4(a6)
 move.w $fffff6a4.w,d0
 addi.w #$ffa1,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffaf,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_169:
 move.l #$40000010,4(a6)
 move.w $fffff6a8.w,d0
 addi.w #$ffa1,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffae,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_170:
 move.l #$40000010,4(a6)
 move.w $fffff6a8.w,d0
 addi.w #$ffa0,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffad,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_171:
 move.l #$40000010,4(a6)
 move.w $fffff6ac.w,d0
 addi.w #$ffa0,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffac,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_172:
 move.l #$40000010,4(a6)
 move.w $fffff6ac.w,d0
 addi.w #$ff9f,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffab,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_173:
 move.l #$40000010,4(a6)
 move.w $fffff6b0.w,d0
 addi.w #$ff9f,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffaa,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_174:
 move.l #$40000010,4(a6)
 move.w $fffff6b0.w,d0
 addi.w #$ff9e,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffa9,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_175:
 move.l #$40000010,4(a6)
 move.w $fffff6b4.w,d0
 addi.w #$ff9e,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffa8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_176:
 move.l #$40000010,4(a6)
 move.w $fffff6b4.w,d0
 addi.w #$ff9d,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffa7,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_177:
 move.l #$40000010,4(a6)
 move.w $fffff6b4.w,d0
 addi.w #$ff9c,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffa6,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_178:
 move.l #$40000010,4(a6)
 move.w $fffff6b8.w,d0
 addi.w #$ff9c,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffa5,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_179:
 move.l #$40000010,4(a6)
 move.w $fffff6b8.w,d0
 addi.w #$ff9b,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffa4,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_180:
 move.l #$40000010,4(a6)
 move.w $fffff6bc.w,d0
 addi.w #$ff9b,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffa3,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_181:
 move.l #$40000010,4(a6)
 move.w $fffff6bc.w,d0
 addi.w #$ff9a,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffa2,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_182:
 move.l #$40000010,4(a6)
 move.w $fffff6c0.w,d0
 addi.w #$ff9a,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffa1,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_183:
 move.l #$40000010,4(a6)
 move.w $fffff6c0.w,d0
 addi.w #$ff99,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ffa0,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_184:
 move.l #$40000010,4(a6)
 move.w $fffff6c0.w,d0
 addi.w #$ff98,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff9f,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_185:
 move.l #$40000010,4(a6)
 move.w $fffff6c4.w,d0
 addi.w #$ff98,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff9e,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_186:
 move.l #$40000010,4(a6)
 move.w $fffff6c4.w,d0
 addi.w #$ff97,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff9d,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_187:
 move.l #$40000010,4(a6)
 move.w $fffff6c8.w,d0
 addi.w #$ff97,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff9c,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_188:
 move.l #$40000010,4(a6)
 move.w $fffff6c8.w,d0
 addi.w #$ff96,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff9b,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_189:
 move.l #$40000010,4(a6)
 move.w $fffff6cc.w,d0
 addi.w #$ff96,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff9a,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_190:
 move.l #$40000010,4(a6)
 move.w $fffff6cc.w,d0
 addi.w #$ff95,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff99,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_191:
 move.l #$40000010,4(a6)
 move.w $fffff6d0.w,d0
 addi.w #$ff95,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff98,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_192:
 move.l #$40000010,4(a6)
 move.w $fffff6d0.w,d0
 addi.w #$ff94,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff97,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_193:
 move.l #$40000010,4(a6)
 move.w $fffff6d0.w,d0
 addi.w #$ff93,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff96,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_194:
 move.l #$40000010,4(a6)
 move.w $fffff6d4.w,d0
 addi.w #$ff93,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff95,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_195:
 move.l #$40000010,4(a6)
 move.w $fffff6d4.w,d0
 addi.w #$ff92,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff94,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_196:
 move.l #$40000010,4(a6)
 move.w $fffff6d8.w,d0
 addi.w #$ff92,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff93,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_197:
 move.l #$40000010,4(a6)
 move.w $fffff6d8.w,d0
 addi.w #$ff91,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff92,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_198:
 move.l #$40000010,4(a6)
 move.w $fffff6dc.w,d0
 addi.w #$ff91,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff91,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_199:
 move.l #$40000010,4(a6)
 move.w $fffff6dc.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff6de.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_200:
 move.l #$40000010,4(a6)
 move.w $fffff6e0.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff6e2.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_201:
 move.l #$40000010,4(a6)
 move.w $fffff6e4.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff6e6.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_202:
 move.l #$40000010,4(a6)
 move.w $fffff6e8.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff6ea.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_203:
 move.l #$40000010,4(a6)
 move.w $fffff6ec.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff6ee.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_204:
 move.l #$40000010,4(a6)
 move.w $fffff6f0.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff6f2.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_205:
 move.l #$40000010,4(a6)
 move.w $fffff6f4.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff6f6.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_206:
 move.l #$40000010,4(a6)
 move.w $fffff6f8.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff6fa.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_207:
 move.l #$40000010,4(a6)
 move.w $fffff6fc.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff6fe.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_208:
 move.l #$40000010,4(a6)
 move.w $fffff700.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff702.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_209:
 move.l #$40000010,4(a6)
 move.w $fffff704.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff706.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_210:
 move.l #$40000010,4(a6)
 move.w $fffff708.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff70a.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_211:
 move.l #$40000010,4(a6)
 move.w $fffff70c.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff70e.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_212:
 move.l #$40000010,4(a6)
 move.w $fffff710.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff712.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_213:
 move.l #$40000010,4(a6)
 move.w $fffff714.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff716.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_214:
 move.l #$40000010,4(a6)
 move.w $fffff718.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff71a.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_215:
 move.l #$40000010,4(a6)
 move.w $fffff71c.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff71e.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_216:
 move.l #$40000010,4(a6)
 move.w $fffff720.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff722.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_217:
 move.l #$40000010,4(a6)
 move.w $fffff724.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff726.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_218:
 move.l #$40000010,4(a6)
 move.w $fffff728.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff72a.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_219:
 move.l #$40000010,4(a6)
 move.w $fffff72c.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff72e.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_220:
 move.l #$40000010,4(a6)
 move.w $fffff730.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff732.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_221:
 move.l #$40000010,4(a6)
 move.w $fffff734.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff736.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_222:
 move.l #$40000010,4(a6)
 move.w $fffff738.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff73a.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_a_223:
 move.l #$40000010,4(a6)
 move.w $fffff73c.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffff73e.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
chain_b:
line_b_1:
 move.l #$40000010,4(a6)
 move.w $fffffc80.w,d0
 addi.w #$ffff,d0
 swap d0
 move.w #503,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_2:
 move.l #$40000010,4(a6)
 move.w $fffffc80.w,d0
 addi.w #$fffe,d0
 swap d0
 move.w #502,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_3:
 move.l #$40000010,4(a6)
 move.w $fffffc84.w,d0
 addi.w #$fffe,d0
 swap d0
 move.w #501,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_4:
 move.l #$40000010,4(a6)
 move.w $fffffc84.w,d0
 addi.w #$fffd,d0
 swap d0
 move.w #500,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_5:
 move.l #$40000010,4(a6)
 move.w $fffffc88.w,d0
 addi.w #$fffd,d0
 swap d0
 move.w #499,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_6:
 move.l #$40000010,4(a6)
 move.w $fffffc88.w,d0
 addi.w #$fffc,d0
 swap d0
 move.w #498,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_7:
 move.l #$40000010,4(a6)
 move.w $fffffc8c.w,d0
 addi.w #$fffc,d0
 swap d0
 move.w #497,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_8:
 move.l #$40000010,4(a6)
 move.w $fffffc8c.w,d0
 addi.w #$fffb,d0
 swap d0
 move.w #496,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_9:
 move.l #$40000010,4(a6)
 move.w $fffffc8c.w,d0
 addi.w #$fffa,d0
 swap d0
 move.w #495,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_10:
 move.l #$40000010,4(a6)
 move.w $fffffc90.w,d0
 addi.w #$fffa,d0
 swap d0
 move.w #494,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_11:
 move.l #$40000010,4(a6)
 move.w $fffffc90.w,d0
 addi.w #$fff9,d0
 swap d0
 move.w #493,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_12:
 move.l #$40000010,4(a6)
 move.w $fffffc94.w,d0
 addi.w #$fff9,d0
 swap d0
 move.w #492,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_13:
 move.l #$40000010,4(a6)
 move.w $fffffc94.w,d0
 addi.w #$fff8,d0
 swap d0
 move.w #491,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_14:
 move.l #$40000010,4(a6)
 move.w $fffffc98.w,d0
 addi.w #$fff8,d0
 swap d0
 move.w #490,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_15:
 move.l #$40000010,4(a6)
 move.w $fffffc98.w,d0
 addi.w #$fff7,d0
 swap d0
 move.w #489,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_16:
 move.l #$40000010,4(a6)
 move.w $fffffc9c.w,d0
 addi.w #$fff7,d0
 swap d0
 move.w #488,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_17:
 move.l #$40000010,4(a6)
 move.w $fffffc9c.w,d0
 addi.w #$fff6,d0
 swap d0
 move.w #487,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_18:
 move.l #$40000010,4(a6)
 move.w $fffffc9c.w,d0
 addi.w #$fff5,d0
 swap d0
 move.w #486,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_19:
 move.l #$40000010,4(a6)
 move.w $fffffca0.w,d0
 addi.w #$fff5,d0
 swap d0
 move.w #485,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_20:
 move.l #$40000010,4(a6)
 move.w $fffffca0.w,d0
 addi.w #$fff4,d0
 swap d0
 move.w #484,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_21:
 move.l #$40000010,4(a6)
 move.w $fffffca4.w,d0
 addi.w #$fff4,d0
 swap d0
 move.w #483,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_22:
 move.l #$40000010,4(a6)
 move.w $fffffca4.w,d0
 addi.w #$fff3,d0
 swap d0
 move.w #482,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_23:
 move.l #$40000010,4(a6)
 move.w $fffffca8.w,d0
 addi.w #$fff3,d0
 swap d0
 move.w #481,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_24:
 move.l #$40000010,4(a6)
 move.w $fffffca8.w,d0
 addi.w #$fff2,d0
 swap d0
 move.w #480,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_25:
 move.l #$40000010,4(a6)
 move.w $fffffcac.w,d0
 addi.w #$fff2,d0
 swap d0
 move.w #479,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_26:
 move.l #$40000010,4(a6)
 move.w $fffffcac.w,d0
 addi.w #$fff1,d0
 swap d0
 move.w #478,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_27:
 move.l #$40000010,4(a6)
 move.w $fffffcac.w,d0
 addi.w #$fff0,d0
 swap d0
 move.w #477,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_28:
 move.l #$40000010,4(a6)
 move.w $fffffcb0.w,d0
 addi.w #$fff0,d0
 swap d0
 move.w #476,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_29:
 move.l #$40000010,4(a6)
 move.w $fffffcb0.w,d0
 addi.w #$ffef,d0
 swap d0
 move.w #475,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_30:
 move.l #$40000010,4(a6)
 move.w $fffffcb4.w,d0
 addi.w #$ffef,d0
 swap d0
 move.w #474,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_31:
 move.l #$40000010,4(a6)
 move.w $fffffcb4.w,d0
 addi.w #$ffee,d0
 swap d0
 move.w #473,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_32:
 move.l #$40000010,4(a6)
 move.w $fffffcb8.w,d0
 addi.w #$ffee,d0
 swap d0
 move.w #472,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_33:
 move.l #$40000010,4(a6)
 move.w $fffffcb8.w,d0
 addi.w #$ffed,d0
 swap d0
 move.w #471,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_34:
 move.l #$40000010,4(a6)
 move.w $fffffcb8.w,d0
 addi.w #$ffec,d0
 swap d0
 move.w #470,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_35:
 move.l #$40000010,4(a6)
 move.w $fffffcbc.w,d0
 addi.w #$ffec,d0
 swap d0
 move.w #469,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_36:
 move.l #$40000010,4(a6)
 move.w $fffffcbc.w,d0
 addi.w #$ffeb,d0
 swap d0
 move.w #468,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_37:
 move.l #$40000010,4(a6)
 move.w $fffffcc0.w,d0
 addi.w #$ffeb,d0
 swap d0
 move.w #467,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_38:
 move.l #$40000010,4(a6)
 move.w $fffffcc0.w,d0
 addi.w #$ffea,d0
 swap d0
 move.w #466,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_39:
 move.l #$40000010,4(a6)
 move.w $fffffcc4.w,d0
 addi.w #$ffea,d0
 swap d0
 move.w #465,d0
 nop
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_40:
 move.l #$40000010,4(a6)
 move.w $fffffcc4.w,d0
 addi.w #$ffe9,d0
 swap d0
 move.w $fffffc82.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_41:
 move.l #$40000010,4(a6)
 move.w $fffffcc8.w,d0
 addi.w #$ffe9,d0
 swap d0
 move.w $fffffc86.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_42:
 move.l #$40000010,4(a6)
 move.w $fffffcc8.w,d0
 addi.w #$ffe8,d0
 swap d0
 move.w $fffffc8a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_43:
 move.l #$40000010,4(a6)
 move.w $fffffcc8.w,d0
 addi.w #$ffe7,d0
 swap d0
 move.w $fffffc8e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_44:
 move.l #$40000010,4(a6)
 move.w $fffffccc.w,d0
 addi.w #$ffe7,d0
 swap d0
 move.w $fffffc92.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_45:
 move.l #$40000010,4(a6)
 move.w $fffffccc.w,d0
 addi.w #$ffe6,d0
 swap d0
 move.w $fffffc96.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_46:
 move.l #$40000010,4(a6)
 move.w $fffffcd0.w,d0
 addi.w #$ffe6,d0
 swap d0
 move.w $fffffc9a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_47:
 move.l #$40000010,4(a6)
 move.w $fffffcd0.w,d0
 addi.w #$ffe5,d0
 swap d0
 move.w $fffffc9e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_48:
 move.l #$40000010,4(a6)
 move.w $fffffcd4.w,d0
 addi.w #$ffe5,d0
 swap d0
 move.w $fffffca2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_49:
 move.l #$40000010,4(a6)
 move.w $fffffcd4.w,d0
 addi.w #$ffe4,d0
 swap d0
 move.w $fffffca6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_50:
 move.l #$40000010,4(a6)
 move.w $fffffcd8.w,d0
 addi.w #$ffe4,d0
 swap d0
 move.w $fffffcaa.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_51:
 move.l #$40000010,4(a6)
 move.w $fffffcd8.w,d0
 addi.w #$ffe3,d0
 swap d0
 move.w $fffffcae.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_52:
 move.l #$40000010,4(a6)
 move.w $fffffcd8.w,d0
 addi.w #$ffe2,d0
 swap d0
 move.w $fffffcb2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_53:
 move.l #$40000010,4(a6)
 move.w $fffffcdc.w,d0
 addi.w #$ffe2,d0
 swap d0
 move.w $fffffcb6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_54:
 move.l #$40000010,4(a6)
 move.w $fffffcdc.w,d0
 addi.w #$ffe1,d0
 swap d0
 move.w $fffffcba.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_55:
 move.l #$40000010,4(a6)
 move.w $fffffce0.w,d0
 addi.w #$ffe1,d0
 swap d0
 move.w $fffffcbe.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_56:
 move.l #$40000010,4(a6)
 move.w $fffffce0.w,d0
 addi.w #$ffe0,d0
 swap d0
 move.w $fffffcc2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_57:
 move.l #$40000010,4(a6)
 move.w $fffffce4.w,d0
 addi.w #$ffe0,d0
 swap d0
 move.w $fffffcc6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_58:
 move.l #$40000010,4(a6)
 move.w $fffffce4.w,d0
 addi.w #$ffdf,d0
 swap d0
 move.w $fffffcca.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_59:
 move.l #$40000010,4(a6)
 move.w $fffffce4.w,d0
 addi.w #$ffde,d0
 swap d0
 move.w $fffffcce.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_60:
 move.l #$40000010,4(a6)
 move.w $fffffce8.w,d0
 addi.w #$ffde,d0
 swap d0
 move.w $fffffcd2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_61:
 move.l #$40000010,4(a6)
 move.w $fffffce8.w,d0
 addi.w #$ffdd,d0
 swap d0
 move.w $fffffcd6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_62:
 move.l #$40000010,4(a6)
 move.w $fffffcec.w,d0
 addi.w #$ffdd,d0
 swap d0
 move.w $fffffcda.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_63:
 move.l #$40000010,4(a6)
 move.w $fffffcec.w,d0
 addi.w #$ffdc,d0
 swap d0
 move.w $fffffcde.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_64:
 move.l #$40000010,4(a6)
 move.w $fffffcf0.w,d0
 addi.w #$ffdc,d0
 swap d0
 move.w $fffffce2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_65:
 move.l #$40000010,4(a6)
 move.w $fffffcf0.w,d0
 addi.w #$ffdb,d0
 swap d0
 move.w $fffffce6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_66:
 move.l #$40000010,4(a6)
 move.w $fffffcf4.w,d0
 addi.w #$ffdb,d0
 swap d0
 move.w $fffffcea.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_67:
 move.l #$40000010,4(a6)
 move.w $fffffcf4.w,d0
 addi.w #$ffda,d0
 swap d0
 move.w $fffffcee.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_68:
 move.l #$40000010,4(a6)
 move.w $fffffcf4.w,d0
 addi.w #$ffd9,d0
 swap d0
 move.w $fffffcf2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_69:
 move.l #$40000010,4(a6)
 move.w $fffffcf8.w,d0
 addi.w #$ffd9,d0
 swap d0
 move.w $fffffcf6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_70:
 move.l #$40000010,4(a6)
 move.w $fffffcf8.w,d0
 addi.w #$ffd8,d0
 swap d0
 move.w $fffffcfa.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_71:
 move.l #$40000010,4(a6)
 move.w $fffffcfc.w,d0
 addi.w #$ffd8,d0
 swap d0
 move.w $fffffcfe.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_72:
 move.l #$40000010,4(a6)
 move.w $fffffcfc.w,d0
 addi.w #$ffd7,d0
 swap d0
 move.w $fffffd02.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_73:
 move.l #$40000010,4(a6)
 move.w $fffffd00.w,d0
 addi.w #$ffd7,d0
 swap d0
 move.w $fffffd06.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_74:
 move.l #$40000010,4(a6)
 move.w $fffffd00.w,d0
 addi.w #$ffd6,d0
 swap d0
 move.w $fffffd0a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_75:
 move.l #$40000010,4(a6)
 move.w $fffffd04.w,d0
 addi.w #$ffd6,d0
 swap d0
 move.w $fffffd0e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_76:
 move.l #$40000010,4(a6)
 move.w $fffffd04.w,d0
 addi.w #$ffd5,d0
 swap d0
 move.w $fffffd12.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_77:
 move.l #$40000010,4(a6)
 move.w $fffffd04.w,d0
 addi.w #$ffd4,d0
 swap d0
 move.w $fffffd16.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_78:
 move.l #$40000010,4(a6)
 move.w $fffffd08.w,d0
 addi.w #$ffd4,d0
 swap d0
 move.w $fffffd1a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_79:
 move.l #$40000010,4(a6)
 move.w $fffffd08.w,d0
 addi.w #$ffd3,d0
 swap d0
 move.w $fffffd1e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_80:
 move.l #$40000010,4(a6)
 move.w $fffffd0c.w,d0
 addi.w #$ffd3,d0
 swap d0
 move.w $fffffd22.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_81:
 move.l #$40000010,4(a6)
 move.w $fffffd0c.w,d0
 addi.w #$ffd2,d0
 swap d0
 move.w $fffffd26.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_82:
 move.l #$40000010,4(a6)
 move.w $fffffd10.w,d0
 addi.w #$ffd2,d0
 swap d0
 move.w $fffffd2a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_83:
 move.l #$40000010,4(a6)
 move.w $fffffd10.w,d0
 addi.w #$ffd1,d0
 swap d0
 move.w $fffffd2e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_84:
 move.l #$40000010,4(a6)
 move.w $fffffd10.w,d0
 addi.w #$ffd0,d0
 swap d0
 move.w $fffffd32.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_85:
 move.l #$40000010,4(a6)
 move.w $fffffd14.w,d0
 addi.w #$ffd0,d0
 swap d0
 move.w $fffffd36.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_86:
 move.l #$40000010,4(a6)
 move.w $fffffd14.w,d0
 addi.w #$ffcf,d0
 swap d0
 move.w $fffffd3a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_87:
 move.l #$40000010,4(a6)
 move.w $fffffd18.w,d0
 addi.w #$ffcf,d0
 swap d0
 move.w $fffffd3e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_88:
 move.l #$40000010,4(a6)
 move.w $fffffd18.w,d0
 addi.w #$ffce,d0
 swap d0
 move.w $fffffd42.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_89:
 move.l #$40000010,4(a6)
 move.w $fffffd1c.w,d0
 addi.w #$ffce,d0
 swap d0
 move.w $fffffd46.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_90:
 move.l #$40000010,4(a6)
 move.w $fffffd1c.w,d0
 addi.w #$ffcd,d0
 swap d0
 move.w $fffffd4a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_91:
 move.l #$40000010,4(a6)
 move.w $fffffd20.w,d0
 addi.w #$ffcd,d0
 swap d0
 move.w $fffffd4e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_92:
 move.l #$40000010,4(a6)
 move.w $fffffd20.w,d0
 addi.w #$ffcc,d0
 swap d0
 move.w $fffffd52.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_93:
 move.l #$40000010,4(a6)
 move.w $fffffd20.w,d0
 addi.w #$ffcb,d0
 swap d0
 move.w $fffffd56.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_94:
 move.l #$40000010,4(a6)
 move.w $fffffd24.w,d0
 addi.w #$ffcb,d0
 swap d0
 move.w $fffffd5a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_95:
 move.l #$40000010,4(a6)
 move.w $fffffd24.w,d0
 addi.w #$ffca,d0
 swap d0
 move.w $fffffd5e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_96:
 move.l #$40000010,4(a6)
 move.w $fffffd28.w,d0
 addi.w #$ffca,d0
 swap d0
 move.w $fffffd62.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_97:
 move.l #$40000010,4(a6)
 move.w $fffffd28.w,d0
 addi.w #$ffc9,d0
 swap d0
 move.w $fffffd66.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_98:
 move.l #$40000010,4(a6)
 move.w $fffffd2c.w,d0
 addi.w #$ffc9,d0
 swap d0
 move.w $fffffd6a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_99:
 move.l #$40000010,4(a6)
 move.w $fffffd2c.w,d0
 addi.w #$ffc8,d0
 swap d0
 move.w $fffffd6e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_100:
 move.l #$40000010,4(a6)
 move.w $fffffd30.w,d0
 addi.w #$ffc8,d0
 swap d0
 move.w $fffffd72.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_101:
 move.l #$40000010,4(a6)
 move.w $fffffd30.w,d0
 addi.w #$ffc7,d0
 swap d0
 move.w $fffffd76.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_102:
 move.l #$40000010,4(a6)
 move.w $fffffd30.w,d0
 addi.w #$ffc6,d0
 swap d0
 move.w $fffffd7a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_103:
 move.l #$40000010,4(a6)
 move.w $fffffd34.w,d0
 addi.w #$ffc6,d0
 swap d0
 move.w $fffffd7e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_104:
 move.l #$40000010,4(a6)
 move.w $fffffd34.w,d0
 addi.w #$ffc5,d0
 swap d0
 move.w $fffffd82.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_105:
 move.l #$40000010,4(a6)
 move.w $fffffd38.w,d0
 addi.w #$ffc5,d0
 swap d0
 move.w $fffffd86.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_106:
 move.l #$40000010,4(a6)
 move.w $fffffd38.w,d0
 addi.w #$ffc4,d0
 swap d0
 move.w $fffffd8a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_107:
 move.l #$40000010,4(a6)
 move.w $fffffd3c.w,d0
 addi.w #$ffc4,d0
 swap d0
 move.w $fffffd8e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_108:
 move.l #$40000010,4(a6)
 move.w $fffffd3c.w,d0
 addi.w #$ffc3,d0
 swap d0
 move.w $fffffd92.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_109:
 move.l #$40000010,4(a6)
 move.w $fffffd3c.w,d0
 addi.w #$ffc2,d0
 swap d0
 move.w $fffffd96.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_110:
 move.l #$40000010,4(a6)
 move.w $fffffd40.w,d0
 addi.w #$ffc2,d0
 swap d0
 move.w $fffffd9a.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_111:
 move.l #$40000010,4(a6)
 move.w $fffffd40.w,d0
 addi.w #$ffc1,d0
 swap d0
 move.w $fffffd9e.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_112:
 move.l #$40000010,4(a6)
 move.w $fffffd44.w,d0
 addi.w #$ffc1,d0
 swap d0
 move.w $fffffda2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_113:
 move.l #$40000010,4(a6)
 move.w $fffffd44.w,d0
 addi.w #$ffc0,d0
 swap d0
 move.w $fffffda6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_114:
 move.l #$40000010,4(a6)
 move.w $fffffd48.w,d0
 addi.w #$ffc0,d0
 swap d0
 move.w $fffffdaa.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_115:
 move.l #$40000010,4(a6)
 move.w $fffffd48.w,d0
 addi.w #$ffbf,d0
 swap d0
 move.w $fffffdae.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_116:
 move.l #$40000010,4(a6)
 move.w $fffffd4c.w,d0
 addi.w #$ffbf,d0
 swap d0
 move.w $fffffdb2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_117:
 move.l #$40000010,4(a6)
 move.w $fffffd4c.w,d0
 addi.w #$ffbe,d0
 swap d0
 move.w $fffffdb6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_118:
 move.l #$40000010,4(a6)
 move.w $fffffd4c.w,d0
 addi.w #$ffbd,d0
 swap d0
 move.w $fffffdba.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_119:
 move.l #$40000010,4(a6)
 move.w $fffffd50.w,d0
 addi.w #$ffbd,d0
 swap d0
 move.w $fffffdbe.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_120:
 move.l #$40000010,4(a6)
 move.w $fffffd50.w,d0
 addi.w #$ffbc,d0
 swap d0
 move.w $fffffdc2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_121:
 move.l #$40000010,4(a6)
 move.w $fffffd54.w,d0
 addi.w #$ffbc,d0
 swap d0
 move.w $fffffdc6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_122:
 move.l #$40000010,4(a6)
 move.w $fffffd54.w,d0
 addi.w #$ffbb,d0
 swap d0
 move.w $fffffdca.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_123:
 move.l #$40000010,4(a6)
 move.w $fffffd58.w,d0
 addi.w #$ffbb,d0
 swap d0
 move.w $fffffdce.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_124:
 move.l #$40000010,4(a6)
 move.w $fffffd58.w,d0
 addi.w #$ffba,d0
 swap d0
 move.w $fffffdd2.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_125:
 move.l #$40000010,4(a6)
 move.w $fffffd5c.w,d0
 addi.w #$ffba,d0
 swap d0
 move.w $fffffdd6.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_126:
 move.l #$40000010,4(a6)
 move.w $fffffd5c.w,d0
 addi.w #$ffb9,d0
 swap d0
 move.w $fffffdda.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_127:
 move.l #$40000010,4(a6)
 move.w $fffffd5c.w,d0
 addi.w #$ffb8,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffd8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_128:
 move.l #$40000010,4(a6)
 move.w $fffffd60.w,d0
 addi.w #$ffb8,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffd7,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_129:
 move.l #$40000010,4(a6)
 move.w $fffffd60.w,d0
 addi.w #$ffb7,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffd6,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_130:
 move.l #$40000010,4(a6)
 move.w $fffffd64.w,d0
 addi.w #$ffb7,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffd5,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_131:
 move.l #$40000010,4(a6)
 move.w $fffffd64.w,d0
 addi.w #$ffb6,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffd4,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_132:
 move.l #$40000010,4(a6)
 move.w $fffffd68.w,d0
 addi.w #$ffb6,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffd3,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_133:
 move.l #$40000010,4(a6)
 move.w $fffffd68.w,d0
 addi.w #$ffb5,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffd2,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_134:
 move.l #$40000010,4(a6)
 move.w $fffffd68.w,d0
 addi.w #$ffb4,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffd1,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_135:
 move.l #$40000010,4(a6)
 move.w $fffffd6c.w,d0
 addi.w #$ffb4,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffd0,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_136:
 move.l #$40000010,4(a6)
 move.w $fffffd6c.w,d0
 addi.w #$ffb3,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffcf,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_137:
 move.l #$40000010,4(a6)
 move.w $fffffd70.w,d0
 addi.w #$ffb3,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffce,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_138:
 move.l #$40000010,4(a6)
 move.w $fffffd70.w,d0
 addi.w #$ffb2,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffcd,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_139:
 move.l #$40000010,4(a6)
 move.w $fffffd74.w,d0
 addi.w #$ffb2,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffcc,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_140:
 move.l #$40000010,4(a6)
 move.w $fffffd74.w,d0
 addi.w #$ffb1,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffcb,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_141:
 move.l #$40000010,4(a6)
 move.w $fffffd78.w,d0
 addi.w #$ffb1,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffca,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_142:
 move.l #$40000010,4(a6)
 move.w $fffffd78.w,d0
 addi.w #$ffb0,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffc9,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_143:
 move.l #$40000010,4(a6)
 move.w $fffffd78.w,d0
 addi.w #$ffaf,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffc8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_144:
 move.l #$40000010,4(a6)
 move.w $fffffd7c.w,d0
 addi.w #$ffaf,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffc7,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_145:
 move.l #$40000010,4(a6)
 move.w $fffffd7c.w,d0
 addi.w #$ffae,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffc6,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_146:
 move.l #$40000010,4(a6)
 move.w $fffffd80.w,d0
 addi.w #$ffae,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffc5,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_147:
 move.l #$40000010,4(a6)
 move.w $fffffd80.w,d0
 addi.w #$ffad,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffc4,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_148:
 move.l #$40000010,4(a6)
 move.w $fffffd84.w,d0
 addi.w #$ffad,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffc3,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_149:
 move.l #$40000010,4(a6)
 move.w $fffffd84.w,d0
 addi.w #$ffac,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffc2,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_150:
 move.l #$40000010,4(a6)
 move.w $fffffd88.w,d0
 addi.w #$ffac,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffc1,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_151:
 move.l #$40000010,4(a6)
 move.w $fffffd88.w,d0
 addi.w #$ffab,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffc0,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_152:
 move.l #$40000010,4(a6)
 move.w $fffffd88.w,d0
 addi.w #$ffaa,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffbf,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_153:
 move.l #$40000010,4(a6)
 move.w $fffffd8c.w,d0
 addi.w #$ffaa,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffbe,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_154:
 move.l #$40000010,4(a6)
 move.w $fffffd8c.w,d0
 addi.w #$ffa9,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffbd,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_155:
 move.l #$40000010,4(a6)
 move.w $fffffd90.w,d0
 addi.w #$ffa9,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffbc,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_156:
 move.l #$40000010,4(a6)
 move.w $fffffd90.w,d0
 addi.w #$ffa8,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffbb,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_157:
 move.l #$40000010,4(a6)
 move.w $fffffd94.w,d0
 addi.w #$ffa8,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffba,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_158:
 move.l #$40000010,4(a6)
 move.w $fffffd94.w,d0
 addi.w #$ffa7,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffb9,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_159:
 move.l #$40000010,4(a6)
 move.w $fffffd94.w,d0
 addi.w #$ffa6,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffb8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_160:
 move.l #$40000010,4(a6)
 move.w $fffffd98.w,d0
 addi.w #$ffa6,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffb7,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_161:
 move.l #$40000010,4(a6)
 move.w $fffffd98.w,d0
 addi.w #$ffa5,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffb6,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_162:
 move.l #$40000010,4(a6)
 move.w $fffffd9c.w,d0
 addi.w #$ffa5,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffb5,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_163:
 move.l #$40000010,4(a6)
 move.w $fffffd9c.w,d0
 addi.w #$ffa4,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffb4,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_164:
 move.l #$40000010,4(a6)
 move.w $fffffda0.w,d0
 addi.w #$ffa4,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffb3,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_165:
 move.l #$40000010,4(a6)
 move.w $fffffda0.w,d0
 addi.w #$ffa3,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffb2,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_166:
 move.l #$40000010,4(a6)
 move.w $fffffda4.w,d0
 addi.w #$ffa3,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffb1,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_167:
 move.l #$40000010,4(a6)
 move.w $fffffda4.w,d0
 addi.w #$ffa2,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffb0,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_168:
 move.l #$40000010,4(a6)
 move.w $fffffda4.w,d0
 addi.w #$ffa1,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffaf,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_169:
 move.l #$40000010,4(a6)
 move.w $fffffda8.w,d0
 addi.w #$ffa1,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffae,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_170:
 move.l #$40000010,4(a6)
 move.w $fffffda8.w,d0
 addi.w #$ffa0,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffad,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_171:
 move.l #$40000010,4(a6)
 move.w $fffffdac.w,d0
 addi.w #$ffa0,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffac,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_172:
 move.l #$40000010,4(a6)
 move.w $fffffdac.w,d0
 addi.w #$ff9f,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffab,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_173:
 move.l #$40000010,4(a6)
 move.w $fffffdb0.w,d0
 addi.w #$ff9f,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffaa,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_174:
 move.l #$40000010,4(a6)
 move.w $fffffdb0.w,d0
 addi.w #$ff9e,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffa9,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_175:
 move.l #$40000010,4(a6)
 move.w $fffffdb4.w,d0
 addi.w #$ff9e,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffa8,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_176:
 move.l #$40000010,4(a6)
 move.w $fffffdb4.w,d0
 addi.w #$ff9d,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffa7,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_177:
 move.l #$40000010,4(a6)
 move.w $fffffdb4.w,d0
 addi.w #$ff9c,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffa6,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_178:
 move.l #$40000010,4(a6)
 move.w $fffffdb8.w,d0
 addi.w #$ff9c,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffa5,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_179:
 move.l #$40000010,4(a6)
 move.w $fffffdb8.w,d0
 addi.w #$ff9b,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffa4,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_180:
 move.l #$40000010,4(a6)
 move.w $fffffdbc.w,d0
 addi.w #$ff9b,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffa3,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_181:
 move.l #$40000010,4(a6)
 move.w $fffffdbc.w,d0
 addi.w #$ff9a,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffa2,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_182:
 move.l #$40000010,4(a6)
 move.w $fffffdc0.w,d0
 addi.w #$ff9a,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffa1,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_183:
 move.l #$40000010,4(a6)
 move.w $fffffdc0.w,d0
 addi.w #$ff99,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ffa0,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_184:
 move.l #$40000010,4(a6)
 move.w $fffffdc0.w,d0
 addi.w #$ff98,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff9f,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_185:
 move.l #$40000010,4(a6)
 move.w $fffffdc4.w,d0
 addi.w #$ff98,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff9e,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_186:
 move.l #$40000010,4(a6)
 move.w $fffffdc4.w,d0
 addi.w #$ff97,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff9d,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_187:
 move.l #$40000010,4(a6)
 move.w $fffffdc8.w,d0
 addi.w #$ff97,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff9c,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_188:
 move.l #$40000010,4(a6)
 move.w $fffffdc8.w,d0
 addi.w #$ff96,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff9b,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_189:
 move.l #$40000010,4(a6)
 move.w $fffffdcc.w,d0
 addi.w #$ff96,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff9a,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_190:
 move.l #$40000010,4(a6)
 move.w $fffffdcc.w,d0
 addi.w #$ff95,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff99,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_191:
 move.l #$40000010,4(a6)
 move.w $fffffdd0.w,d0
 addi.w #$ff95,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff98,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_192:
 move.l #$40000010,4(a6)
 move.w $fffffdd0.w,d0
 addi.w #$ff94,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff97,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_193:
 move.l #$40000010,4(a6)
 move.w $fffffdd0.w,d0
 addi.w #$ff93,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff96,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_194:
 move.l #$40000010,4(a6)
 move.w $fffffdd4.w,d0
 addi.w #$ff93,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff95,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_195:
 move.l #$40000010,4(a6)
 move.w $fffffdd4.w,d0
 addi.w #$ff92,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff94,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_196:
 move.l #$40000010,4(a6)
 move.w $fffffdd8.w,d0
 addi.w #$ff92,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff93,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_197:
 move.l #$40000010,4(a6)
 move.w $fffffdd8.w,d0
 addi.w #$ff91,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff92,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_198:
 move.l #$40000010,4(a6)
 move.w $fffffddc.w,d0
 addi.w #$ff91,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff91,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_199:
 move.l #$40000010,4(a6)
 move.w $fffffddc.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffdde.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_200:
 move.l #$40000010,4(a6)
 move.w $fffffde0.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffde2.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_201:
 move.l #$40000010,4(a6)
 move.w $fffffde4.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffde6.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_202:
 move.l #$40000010,4(a6)
 move.w $fffffde8.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffdea.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_203:
 move.l #$40000010,4(a6)
 move.w $fffffdec.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffdee.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_204:
 move.l #$40000010,4(a6)
 move.w $fffffdf0.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffdf2.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_205:
 move.l #$40000010,4(a6)
 move.w $fffffdf4.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffdf6.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_206:
 move.l #$40000010,4(a6)
 move.w $fffffdf8.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffdfa.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_207:
 move.l #$40000010,4(a6)
 move.w $fffffdfc.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffdfe.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_208:
 move.l #$40000010,4(a6)
 move.w $fffffe00.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe02.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_209:
 move.l #$40000010,4(a6)
 move.w $fffffe04.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe06.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_210:
 move.l #$40000010,4(a6)
 move.w $fffffe08.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe0a.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_211:
 move.l #$40000010,4(a6)
 move.w $fffffe0c.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe0e.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_212:
 move.l #$40000010,4(a6)
 move.w $fffffe10.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe12.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_213:
 move.l #$40000010,4(a6)
 move.w $fffffe14.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe16.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_214:
 move.l #$40000010,4(a6)
 move.w $fffffe18.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe1a.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_215:
 move.l #$40000010,4(a6)
 move.w $fffffe1c.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe1e.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_216:
 move.l #$40000010,4(a6)
 move.w $fffffe20.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe22.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_217:
 move.l #$40000010,4(a6)
 move.w $fffffe24.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe26.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_218:
 move.l #$40000010,4(a6)
 move.w $fffffe28.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe2a.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_219:
 move.l #$40000010,4(a6)
 move.w $fffffe2c.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe2e.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_220:
 move.l #$40000010,4(a6)
 move.w $fffffe30.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe32.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_221:
 move.l #$40000010,4(a6)
 move.w $fffffe34.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe36.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_222:
 move.l #$40000010,4(a6)
 move.w $fffffe38.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe3a.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
line_b_223:
 move.l #$40000010,4(a6)
 move.w $fffffe3c.w,d0
 addi.w #$ff90,d0
 swap d0
 move.w $fffffe3e.w,d0
 addi.w #$ff90,d0
 move.l d0,(a6)
 movem.l (sp)+,d0/a0
 rte
hint_end:
 movem.l (sp)+,d0/a0
 rte
sprite_select:
 movea.w 4(a1),a5
 move.l $1c(a5),d0
 cmpi.l #$b498,$ff808c
 bne.s .done
 cmpi.w #$f0,$28(a5)
 bcs.s .done
 moveq #0,d0
.done:
 tst.l d0
 rts
sprite_y:
 cmpi.l #$b498,$ff808c
 bne.s .original
 move.l d0,-(sp)
 move.w $28(a5),d0
 subi.w #128,d0
 muls.w #200,d0
 divs.w #88,d0
 addi.w #128,d0
 cmpa.l #$ff8980,a5
 bne.s .car_done
 subi.w #10,d0
.car_done:
 move.w d0,(a0)
 move.l (sp)+,d0
 add.w d1,(a0)+
 rts
.original:
 move.w $28(a5),(a0)
 add.w d1,(a0)+
 rts
sprite_second:
 cmpi.l #$b498,$ff808c
 beq.s .skip
 move.l $20(a5),d0
 rts
.skip:
 moveq #0,d0
 rts
sprite_masks:
 move.w #$d8,$ff8280
 move.w #$d8,$ff8288
 cmpi.l #$b498,$ff808c
 bne.s .done
 move.w #$148,$ff8280
 move.w #$148,$ff8288
.done:
 jmp $8e4.w
main_update:
 jsr $ae7e.l
 jsr $11340.l
 lea $fff200,a0
 lea $ffc900,a2
 move.w 0(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 0(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 0(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 4(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 4(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 8(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 8(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 12(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 12(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 12(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 16(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 16(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 20(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 20(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 24(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 24(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 28(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 28(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 28(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 32(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 32(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 36(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 36(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 40(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 40(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 44(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 44(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 44(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 48(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 48(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 52(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 52(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 56(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 56(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 56(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 60(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 60(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 64(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 64(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 68(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 68(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 72(a0),(a2)+
 move.w 6(a0),(a2)+
 move.w 72(a0),(a2)+
 move.w 10(a0),(a2)+
 move.w 72(a0),(a2)+
 move.w 14(a0),(a2)+
 move.w 76(a0),(a2)+
 move.w 18(a0),(a2)+
 move.w 76(a0),(a2)+
 move.w 22(a0),(a2)+
 move.w 80(a0),(a2)+
 move.w 26(a0),(a2)+
 move.w 80(a0),(a2)+
 move.w 30(a0),(a2)+
 move.w 84(a0),(a2)+
 move.w 34(a0),(a2)+
 move.w 84(a0),(a2)+
 move.w 38(a0),(a2)+
 move.w 88(a0),(a2)+
 move.w 42(a0),(a2)+
 move.w 88(a0),(a2)+
 move.w 46(a0),(a2)+
 move.w 88(a0),(a2)+
 move.w 50(a0),(a2)+
 move.w 92(a0),(a2)+
 move.w 54(a0),(a2)+
 move.w 92(a0),(a2)+
 move.w 58(a0),(a2)+
 move.w 96(a0),(a2)+
 move.w 62(a0),(a2)+
 move.w 96(a0),(a2)+
 move.w 66(a0),(a2)+
 move.w 100(a0),(a2)+
 move.w 70(a0),(a2)+
 move.w 100(a0),(a2)+
 move.w 74(a0),(a2)+
 move.w 100(a0),(a2)+
 move.w 78(a0),(a2)+
 move.w 104(a0),(a2)+
 move.w 82(a0),(a2)+
 move.w 104(a0),(a2)+
 move.w 86(a0),(a2)+
 move.w 108(a0),(a2)+
 move.w 90(a0),(a2)+
 move.w 108(a0),(a2)+
 move.w 94(a0),(a2)+
 move.w 112(a0),(a2)+
 move.w 98(a0),(a2)+
 move.w 112(a0),(a2)+
 move.w 102(a0),(a2)+
 move.w 116(a0),(a2)+
 move.w 106(a0),(a2)+
 move.w 116(a0),(a2)+
 move.w 110(a0),(a2)+
 move.w 116(a0),(a2)+
 move.w 114(a0),(a2)+
 move.w 120(a0),(a2)+
 move.w 118(a0),(a2)+
 move.w 120(a0),(a2)+
 move.w 122(a0),(a2)+
 move.w 124(a0),(a2)+
 move.w 126(a0),(a2)+
 move.w 124(a0),(a2)+
 move.w 130(a0),(a2)+
 move.w 128(a0),(a2)+
 move.w 134(a0),(a2)+
 move.w 128(a0),(a2)+
 move.w 138(a0),(a2)+
 move.w 132(a0),(a2)+
 move.w 142(a0),(a2)+
 move.w 132(a0),(a2)+
 move.w 146(a0),(a2)+
 move.w 132(a0),(a2)+
 move.w 150(a0),(a2)+
 move.w 136(a0),(a2)+
 move.w 154(a0),(a2)+
 move.w 136(a0),(a2)+
 move.w 158(a0),(a2)+
 move.w 140(a0),(a2)+
 move.w 162(a0),(a2)+
 move.w 140(a0),(a2)+
 move.w 166(a0),(a2)+
 move.w 144(a0),(a2)+
 move.w 170(a0),(a2)+
 move.w 144(a0),(a2)+
 move.w 174(a0),(a2)+
 move.w 144(a0),(a2)+
 move.w 178(a0),(a2)+
 move.w 148(a0),(a2)+
 move.w 182(a0),(a2)+
 move.w 148(a0),(a2)+
 move.w 186(a0),(a2)+
 move.w 152(a0),(a2)+
 move.w 190(a0),(a2)+
 move.w 152(a0),(a2)+
 move.w 194(a0),(a2)+
 move.w 156(a0),(a2)+
 move.w 198(a0),(a2)+
 move.w 156(a0),(a2)+
 move.w 202(a0),(a2)+
 move.w 160(a0),(a2)+
 move.w 206(a0),(a2)+
 move.w 160(a0),(a2)+
 move.w 210(a0),(a2)+
 move.w 160(a0),(a2)+
 move.w 214(a0),(a2)+
 move.w 164(a0),(a2)+
 move.w 218(a0),(a2)+
 move.w 164(a0),(a2)+
 move.w 222(a0),(a2)+
 move.w 168(a0),(a2)+
 move.w 226(a0),(a2)+
 move.w 168(a0),(a2)+
 move.w 230(a0),(a2)+
 move.w 172(a0),(a2)+
 move.w 234(a0),(a2)+
 move.w 172(a0),(a2)+
 move.w 238(a0),(a2)+
 move.w 176(a0),(a2)+
 move.w 242(a0),(a2)+
 move.w 176(a0),(a2)+
 move.w 246(a0),(a2)+
 move.w 176(a0),(a2)+
 move.w 250(a0),(a2)+
 move.w 180(a0),(a2)+
 move.w 254(a0),(a2)+
 move.w 180(a0),(a2)+
 move.w 258(a0),(a2)+
 move.w 184(a0),(a2)+
 move.w 262(a0),(a2)+
 move.w 184(a0),(a2)+
 move.w 266(a0),(a2)+
 move.w 188(a0),(a2)+
 move.w 270(a0),(a2)+
 move.w 188(a0),(a2)+
 move.w 274(a0),(a2)+
 move.w 188(a0),(a2)+
 move.w 278(a0),(a2)+
 move.w 192(a0),(a2)+
 move.w 282(a0),(a2)+
 move.w 192(a0),(a2)+
 move.w 286(a0),(a2)+
 move.w 196(a0),(a2)+
 move.w 290(a0),(a2)+
 move.w 196(a0),(a2)+
 move.w 294(a0),(a2)+
 move.w 200(a0),(a2)+
 move.w 298(a0),(a2)+
 move.w 200(a0),(a2)+
 move.w 302(a0),(a2)+
 move.w 204(a0),(a2)+
 move.w 306(a0),(a2)+
 move.w 204(a0),(a2)+
 move.w 310(a0),(a2)+
 move.w 204(a0),(a2)+
 move.w 314(a0),(a2)+
 move.w 208(a0),(a2)+
 move.w 318(a0),(a2)+
 move.w 208(a0),(a2)+
 move.w 322(a0),(a2)+
 move.w 212(a0),(a2)+
 move.w 326(a0),(a2)+
 move.w 212(a0),(a2)+
 move.w 330(a0),(a2)+
 move.w 216(a0),(a2)+
 move.w 334(a0),(a2)+
 move.w 216(a0),(a2)+
 move.w 338(a0),(a2)+
 move.w 220(a0),(a2)+
 move.w 342(a0),(a2)+
 move.w 220(a0),(a2)+
 move.w 346(a0),(a2)+
 move.w 220(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 224(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 224(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 228(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 228(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 232(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 232(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 232(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 236(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 236(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 240(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 240(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 244(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 244(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 248(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 248(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 248(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 252(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 252(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 256(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 256(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 260(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 260(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 264(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 264(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 264(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 268(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 268(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 272(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 272(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 276(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 276(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 276(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 280(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 280(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 284(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 284(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 288(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 288(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 292(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 292(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 292(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 296(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 296(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 300(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 300(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 304(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 304(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 308(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 308(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 308(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 312(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 312(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 316(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 316(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 320(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 320(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 320(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 324(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 324(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 328(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 328(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 332(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 332(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 336(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 336(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 336(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 340(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 340(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 344(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 344(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 348(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 348(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 352(a0),(a2)+
 move.w 354(a0),(a2)+
 move.w 356(a0),(a2)+
 move.w 358(a0),(a2)+
 move.w 360(a0),(a2)+
 move.w 362(a0),(a2)+
 move.w 364(a0),(a2)+
 move.w 366(a0),(a2)+
 move.w 368(a0),(a2)+
 move.w 370(a0),(a2)+
 move.w 372(a0),(a2)+
 move.w 374(a0),(a2)+
 move.w 376(a0),(a2)+
 move.w 378(a0),(a2)+
 move.w 380(a0),(a2)+
 move.w 382(a0),(a2)+
 move.w 384(a0),(a2)+
 move.w 386(a0),(a2)+
 move.w 388(a0),(a2)+
 move.w 390(a0),(a2)+
 move.w 392(a0),(a2)+
 move.w 394(a0),(a2)+
 move.w 396(a0),(a2)+
 move.w 398(a0),(a2)+
 move.w 400(a0),(a2)+
 move.w 402(a0),(a2)+
 move.w 404(a0),(a2)+
 move.w 406(a0),(a2)+
 move.w 408(a0),(a2)+
 move.w 410(a0),(a2)+
 move.w 412(a0),(a2)+
 move.w 414(a0),(a2)+
 move.w 416(a0),(a2)+
 move.w 418(a0),(a2)+
 move.w 420(a0),(a2)+
 move.w 422(a0),(a2)+
 move.w 424(a0),(a2)+
 move.w 426(a0),(a2)+
 move.w 428(a0),(a2)+
 move.w 430(a0),(a2)+
 move.w 432(a0),(a2)+
 move.w 434(a0),(a2)+
 move.w 436(a0),(a2)+
 move.w 438(a0),(a2)+
 move.w 440(a0),(a2)+
 move.w 442(a0),(a2)+
 move.w 444(a0),(a2)+
 move.w 446(a0),(a2)+
 lea $fff900,a0
 lea $ffcd00,a2
 move.w 0(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 0(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 0(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 4(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 4(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 8(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 8(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 12(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 12(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 12(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 16(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 16(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 20(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 20(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 24(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 24(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 28(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 28(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 28(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 32(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 32(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 36(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 36(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 40(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 40(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 44(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 44(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 44(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 48(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 48(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 52(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 52(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 56(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 56(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 56(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 60(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 60(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 64(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 64(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 68(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 68(a0),(a2)+
 move.w 2(a0),(a2)+
 move.w 72(a0),(a2)+
 move.w 6(a0),(a2)+
 move.w 72(a0),(a2)+
 move.w 10(a0),(a2)+
 move.w 72(a0),(a2)+
 move.w 14(a0),(a2)+
 move.w 76(a0),(a2)+
 move.w 18(a0),(a2)+
 move.w 76(a0),(a2)+
 move.w 22(a0),(a2)+
 move.w 80(a0),(a2)+
 move.w 26(a0),(a2)+
 move.w 80(a0),(a2)+
 move.w 30(a0),(a2)+
 move.w 84(a0),(a2)+
 move.w 34(a0),(a2)+
 move.w 84(a0),(a2)+
 move.w 38(a0),(a2)+
 move.w 88(a0),(a2)+
 move.w 42(a0),(a2)+
 move.w 88(a0),(a2)+
 move.w 46(a0),(a2)+
 move.w 88(a0),(a2)+
 move.w 50(a0),(a2)+
 move.w 92(a0),(a2)+
 move.w 54(a0),(a2)+
 move.w 92(a0),(a2)+
 move.w 58(a0),(a2)+
 move.w 96(a0),(a2)+
 move.w 62(a0),(a2)+
 move.w 96(a0),(a2)+
 move.w 66(a0),(a2)+
 move.w 100(a0),(a2)+
 move.w 70(a0),(a2)+
 move.w 100(a0),(a2)+
 move.w 74(a0),(a2)+
 move.w 100(a0),(a2)+
 move.w 78(a0),(a2)+
 move.w 104(a0),(a2)+
 move.w 82(a0),(a2)+
 move.w 104(a0),(a2)+
 move.w 86(a0),(a2)+
 move.w 108(a0),(a2)+
 move.w 90(a0),(a2)+
 move.w 108(a0),(a2)+
 move.w 94(a0),(a2)+
 move.w 112(a0),(a2)+
 move.w 98(a0),(a2)+
 move.w 112(a0),(a2)+
 move.w 102(a0),(a2)+
 move.w 116(a0),(a2)+
 move.w 106(a0),(a2)+
 move.w 116(a0),(a2)+
 move.w 110(a0),(a2)+
 move.w 116(a0),(a2)+
 move.w 114(a0),(a2)+
 move.w 120(a0),(a2)+
 move.w 118(a0),(a2)+
 move.w 120(a0),(a2)+
 move.w 122(a0),(a2)+
 move.w 124(a0),(a2)+
 move.w 126(a0),(a2)+
 move.w 124(a0),(a2)+
 move.w 130(a0),(a2)+
 move.w 128(a0),(a2)+
 move.w 134(a0),(a2)+
 move.w 128(a0),(a2)+
 move.w 138(a0),(a2)+
 move.w 132(a0),(a2)+
 move.w 142(a0),(a2)+
 move.w 132(a0),(a2)+
 move.w 146(a0),(a2)+
 move.w 132(a0),(a2)+
 move.w 150(a0),(a2)+
 move.w 136(a0),(a2)+
 move.w 154(a0),(a2)+
 move.w 136(a0),(a2)+
 move.w 158(a0),(a2)+
 move.w 140(a0),(a2)+
 move.w 162(a0),(a2)+
 move.w 140(a0),(a2)+
 move.w 166(a0),(a2)+
 move.w 144(a0),(a2)+
 move.w 170(a0),(a2)+
 move.w 144(a0),(a2)+
 move.w 174(a0),(a2)+
 move.w 144(a0),(a2)+
 move.w 178(a0),(a2)+
 move.w 148(a0),(a2)+
 move.w 182(a0),(a2)+
 move.w 148(a0),(a2)+
 move.w 186(a0),(a2)+
 move.w 152(a0),(a2)+
 move.w 190(a0),(a2)+
 move.w 152(a0),(a2)+
 move.w 194(a0),(a2)+
 move.w 156(a0),(a2)+
 move.w 198(a0),(a2)+
 move.w 156(a0),(a2)+
 move.w 202(a0),(a2)+
 move.w 160(a0),(a2)+
 move.w 206(a0),(a2)+
 move.w 160(a0),(a2)+
 move.w 210(a0),(a2)+
 move.w 160(a0),(a2)+
 move.w 214(a0),(a2)+
 move.w 164(a0),(a2)+
 move.w 218(a0),(a2)+
 move.w 164(a0),(a2)+
 move.w 222(a0),(a2)+
 move.w 168(a0),(a2)+
 move.w 226(a0),(a2)+
 move.w 168(a0),(a2)+
 move.w 230(a0),(a2)+
 move.w 172(a0),(a2)+
 move.w 234(a0),(a2)+
 move.w 172(a0),(a2)+
 move.w 238(a0),(a2)+
 move.w 176(a0),(a2)+
 move.w 242(a0),(a2)+
 move.w 176(a0),(a2)+
 move.w 246(a0),(a2)+
 move.w 176(a0),(a2)+
 move.w 250(a0),(a2)+
 move.w 180(a0),(a2)+
 move.w 254(a0),(a2)+
 move.w 180(a0),(a2)+
 move.w 258(a0),(a2)+
 move.w 184(a0),(a2)+
 move.w 262(a0),(a2)+
 move.w 184(a0),(a2)+
 move.w 266(a0),(a2)+
 move.w 188(a0),(a2)+
 move.w 270(a0),(a2)+
 move.w 188(a0),(a2)+
 move.w 274(a0),(a2)+
 move.w 188(a0),(a2)+
 move.w 278(a0),(a2)+
 move.w 192(a0),(a2)+
 move.w 282(a0),(a2)+
 move.w 192(a0),(a2)+
 move.w 286(a0),(a2)+
 move.w 196(a0),(a2)+
 move.w 290(a0),(a2)+
 move.w 196(a0),(a2)+
 move.w 294(a0),(a2)+
 move.w 200(a0),(a2)+
 move.w 298(a0),(a2)+
 move.w 200(a0),(a2)+
 move.w 302(a0),(a2)+
 move.w 204(a0),(a2)+
 move.w 306(a0),(a2)+
 move.w 204(a0),(a2)+
 move.w 310(a0),(a2)+
 move.w 204(a0),(a2)+
 move.w 314(a0),(a2)+
 move.w 208(a0),(a2)+
 move.w 318(a0),(a2)+
 move.w 208(a0),(a2)+
 move.w 322(a0),(a2)+
 move.w 212(a0),(a2)+
 move.w 326(a0),(a2)+
 move.w 212(a0),(a2)+
 move.w 330(a0),(a2)+
 move.w 216(a0),(a2)+
 move.w 334(a0),(a2)+
 move.w 216(a0),(a2)+
 move.w 338(a0),(a2)+
 move.w 220(a0),(a2)+
 move.w 342(a0),(a2)+
 move.w 220(a0),(a2)+
 move.w 346(a0),(a2)+
 move.w 220(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 224(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 224(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 228(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 228(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 232(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 232(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 232(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 236(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 236(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 240(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 240(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 244(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 244(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 248(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 248(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 248(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 252(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 252(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 256(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 256(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 260(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 260(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 264(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 264(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 264(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 268(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 268(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 272(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 272(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 276(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 276(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 276(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 280(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 280(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 284(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 284(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 288(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 288(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 292(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 292(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 292(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 296(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 296(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 300(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 300(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 304(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 304(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 308(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 308(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 308(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 312(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 312(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 316(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 316(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 320(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 320(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 320(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 324(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 324(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 328(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 328(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 332(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 332(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 336(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 336(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 336(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 340(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 340(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 344(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 344(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 348(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 348(a0),(a2)+
 move.w 350(a0),(a2)+
 move.w 352(a0),(a2)+
 move.w 354(a0),(a2)+
 move.w 356(a0),(a2)+
 move.w 358(a0),(a2)+
 move.w 360(a0),(a2)+
 move.w 362(a0),(a2)+
 move.w 364(a0),(a2)+
 move.w 366(a0),(a2)+
 move.w 368(a0),(a2)+
 move.w 370(a0),(a2)+
 move.w 372(a0),(a2)+
 move.w 374(a0),(a2)+
 move.w 376(a0),(a2)+
 move.w 378(a0),(a2)+
 move.w 380(a0),(a2)+
 move.w 382(a0),(a2)+
 move.w 384(a0),(a2)+
 move.w 386(a0),(a2)+
 move.w 388(a0),(a2)+
 move.w 390(a0),(a2)+
 move.w 392(a0),(a2)+
 move.w 394(a0),(a2)+
 move.w 396(a0),(a2)+
 move.w 398(a0),(a2)+
 move.w 400(a0),(a2)+
 move.w 402(a0),(a2)+
 move.w 404(a0),(a2)+
 move.w 406(a0),(a2)+
 move.w 408(a0),(a2)+
 move.w 410(a0),(a2)+
 move.w 412(a0),(a2)+
 move.w 414(a0),(a2)+
 move.w 416(a0),(a2)+
 move.w 418(a0),(a2)+
 move.w 420(a0),(a2)+
 move.w 422(a0),(a2)+
 move.w 424(a0),(a2)+
 move.w 426(a0),(a2)+
 move.w 428(a0),(a2)+
 move.w 430(a0),(a2)+
 move.w 432(a0),(a2)+
 move.w 434(a0),(a2)+
 move.w 436(a0),(a2)+
 move.w 438(a0),(a2)+
 move.w 440(a0),(a2)+
 move.w 442(a0),(a2)+
 move.w 444(a0),(a2)+
 move.w 446(a0),(a2)+
 rts
sprite_dma:
 move.w #$148,$ff8280
 move.w #$148,$ff8288
 jsr $510.w
 dc.w $2d7c
 dc.w $9540
 dc.w $96c1
 dc.w $0004
 dc.w $2d7c
 dc.w $977f
 dc.w $9340
 dc.w $0004
 dc.w $3d7c
 dc.w $9401
 dc.w $0004
 dc.w $21fc
 dc.w $7c00
 dc.w $0082
 dc.w $825c
 dc.w $2d78
 dc.w $825c
 dc.w $0004
 move.l #$7f800003,4(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 move.l #$413a413a,(a6)
 jmp $526.w
