// x0-x2 - parameters to Unix system calls
// x16 - Mach System Call function number
// read(0, buffer, len)
// write(1, buffer, len)
//

.global _start			// Provide program starting address to linker
.align 4			// Make sure everything is aligned properly

.text
_start:

readloop:
	// read(0, buf, 4)
	mov 	x0, #0
	adrp	x1, buff@PAGE
	add 	x1, x1, buff@PAGEOFF
	mov 	x2, #4
	mov 	x16, #3
	svc 	#0x80

	// EOF
	cbz		x0, doneread

	// get digits and add num to freq
	// x19 - buffer
	// x20 - frequency
	adrp 	x19, buff@PAGE
	add 	x19, x19, buff@PAGEOFF
	adrp 	x20, freq@PAGE
	add 	x20, x20, freq@PAGEOFF

	// w9 - lil endian
	// buf[0] buf[1] buf[2] \0
	ldr 	w9, [x19]

	ubfx	w10, w9, #0, #8		// buf[0]
	ubfx	w11, w9, #8, #8		// buf[1]
	ubfx	w12, w9, #16, #8	// buf[2]

	sub		w10, w10, #'0'
	sub 	w11, w11, #'0'
	sub 	w12, w12, #'0'

	mov 	w13, #10

	madd 	w11, w10, w13, w11
	madd 	w12, w11, w13, w12 	// idx

	// x[idx] += 1
	ldr		w14, [x20, w12, uxtw #2]			// x[idx]
	add		w14, w14, #1
	str		w14, [x20, w12, uxtw #2]

	b 		readloop

doneread:
	mov 	w9, #1	// top
	mov		w10, #0	// topidx

	mov		w11, #0	// loop counter

	// freq pointer
	adrp 	x20, freq@PAGE
	add 	x20, x20, freq@PAGEOFF

topthree:
	mov		w12, #0	// idx
	mov		w15, #-1

loopfreq:
	ldr		w13, [x20, w12, uxtw #2]			// x[idx]
	cbz		w13, skipeq
	cmp		w13, w15
	b.hs	skipeq
	mov		w15, w13
	mov		w10, w12

skipeq:
	add		w12, w12, #1
	cmp		w12, #1000
	b.ne		loopfreq

	mul		w9, w9, w10							// top
	str		wzr, [x20, w10, uxtw #2]			// x[topidx] = 0


	// outer loop
	add		w11, w11, #1
	cmp		w11, #3
	b.ne		topthree

	// construct answer
	adrp 	x10, ans@PAGE
	add 	x10, x10, ans@PAGEOFF


	mov		w11, #10		// '\n'
	strb	w11, [x10, #11]

	add		x12, x10, #11	// &ans[11]
	mov 	w13, #11
	mov 	w14, #10

extract:
	udiv 	w15, w9, w14
	msub 	w16, w15, w14, w9
	add 	w16, w16, #'0'
	strb 	w16, [x12, #-1]!
	mov 	w9, w15
	subs 	w13, w13, #1
	b.ne 	extract

	// write(1, ans, 12)
	mov		x0, #1
	mov 	x1, x10
	mov		x2, #12
	mov		x16, #4
	svc		#0x80

// Setup the parameters to exit the program
// and then call the kernel to do it.
	mov     x0, #0		// Use 0 return code
	mov     x16, #1		// System call number 1 terminates this program
	svc     #0x80		// Call kernel to terminate the program

.bss
freq: 	.skip 4000
buff: 	.skip 4
ans:	.skip 12
