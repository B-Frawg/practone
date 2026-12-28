.section .text.vthunk, "ax", %progbits

.global dk_vt_thunk_58
.hidden dk_vt_thunk_58
.type dk_vt_thunk_58, %function
dk_vt_thunk_58:
    adrp x16, g_dk_seen
    str  x0, [x16, :lo12:g_dk_seen]
    adrp x16, g_dk_calls
    ldr  x17, [x16, :lo12:g_dk_calls]
    add  x17, x17, #1
    str  x17, [x16, :lo12:g_dk_calls]
    b    dk_movement_hook

.global dk_vt_thunk_60
.hidden dk_vt_thunk_60
.type dk_vt_thunk_60, %function
dk_vt_thunk_60:
    adrp x16, g_dk_seen
    str  x0, [x16, :lo12:g_dk_seen]
    adrp x16, g_dk_calls
    ldr  x17, [x16, :lo12:g_dk_calls]
    add  x17, x17, #1
    str  x17, [x16, :lo12:g_dk_calls]
    b    dk_calcanim_hook

.global model_vt_thunk_60
.hidden model_vt_thunk_60
.type model_vt_thunk_60, %function
model_vt_thunk_60:
    b    model_calcanim_hook

.macro CHUNK_MSG_THUNK n
.global chunk_msg_thunk_\n
.hidden chunk_msg_thunk_\n
.type chunk_msg_thunk_\n, %function
chunk_msg_thunk_\n:
    adrp x16, g_unbreakable
    ldrb w16, [x16, :lo12:g_unbreakable]
    cbz  w16, 1f
    mov  w0, #0
    ret
1:
    adrp x16, g_chunk_orig
    add  x16, x16, :lo12:g_chunk_orig
    ldr  x16, [x16, #(\n * 8)]
    br   x16
.endm

CHUNK_MSG_THUNK 0
CHUNK_MSG_THUNK 1
CHUNK_MSG_THUNK 2
CHUNK_MSG_THUNK 3
CHUNK_MSG_THUNK 4
CHUNK_MSG_THUNK 5
CHUNK_MSG_THUNK 6
CHUNK_MSG_THUNK 7
CHUNK_MSG_THUNK 8
CHUNK_MSG_THUNK 9
CHUNK_MSG_THUNK 10

.global chunk_kill_thunk
.hidden chunk_kill_thunk
.type chunk_kill_thunk, %function
chunk_kill_thunk:
    adrp x16, g_unbreakable
    ldrb w16, [x16, :lo12:g_unbreakable]
    cbz  w16, 1f
    adrp x16, g_throw_break_lr
    add  x16, x16, :lo12:g_throw_break_lr
    ldr  x17, [x16]
    cmp  x30, x17
    b.ne 1f
    ret
1:
    adrp x16, g_chunk_kill_orig
    ldr  x16, [x16, :lo12:g_chunk_kill_orig]
    br   x16

.global chunk_destroy_thunk
.hidden chunk_destroy_thunk
.type chunk_destroy_thunk, %function
chunk_destroy_thunk:
    adrp x16, g_unbreakable
    ldrb w16, [x16, :lo12:g_unbreakable]
    cbz  w16, 1f
    adrp x16, g_throw_break_lr
    add  x16, x16, :lo12:g_throw_break_lr
    ldr  x17, [x16]
    cmp  x30, x17
    b.eq 2f
    ldr  x17, [x16, #8]
    cmp  x30, x17
    b.eq 2f
    ldr  x17, [x16, #24]
    cmp  x30, x17
    b.ne 1f
2:
    ret
1:
    adrp x16, g_chunk_destroy_orig
    ldr  x16, [x16, :lo12:g_chunk_destroy_orig]
    br   x16

.global chunk_hitfx_thunk
.hidden chunk_hitfx_thunk
.type chunk_hitfx_thunk, %function
chunk_hitfx_thunk:
    adrp x16, g_unbreakable
    ldrb w16, [x16, :lo12:g_unbreakable]
    cbz  w16, 1f
    adrp x16, g_throw_break_lr
    add  x16, x16, :lo12:g_throw_break_lr
    ldr  x17, [x16, #16]
    cmp  x30, x17
    b.ne 1f
    mov  w0, #1
    ret
1:
    adrp x16, g_chunk_hitfx_orig
    ldr  x16, [x16, :lo12:g_chunk_hitfx_orig]
    br   x16

.macro PAULINE_THUNK n
.global pauline_thunk_\n
.hidden pauline_thunk_\n
.type pauline_thunk_\n, %function
pauline_thunk_\n:
    adrp x16, g_give_pauline
    ldrb w16, [x16, :lo12:g_give_pauline]
    cbz  w16, 1f
    adrp x16, g_pauline_lr
    add  x16, x16, :lo12:g_pauline_lr
    ldr  x17, [x16]
    cmp  x30, x17
    b.eq 2f
    ldr  x17, [x16, #8]
    cmp  x30, x17
    b.eq 2f
    ldr  x17, [x16, #16]
    cmp  x30, x17
    b.eq 2f
    ldr  x17, [x16, #24]
    cmp  x30, x17
    b.eq 2f
1:
    adrp x16, g_pauline_orig
    add  x16, x16, :lo12:g_pauline_orig
    ldr  x16, [x16, #(\n * 8)]
    br   x16
2:
    adrp x0, g_pauline_mgr
    add  x0, x0, :lo12:g_pauline_mgr
    ret
.endm

PAULINE_THUNK 0
PAULINE_THUNK 1
