Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB7E606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+pKsmWz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jysBP1v0Fz30VX;
	Tue, 29 Dec 2026 09:55:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798498541;
	cv=none; b=ha5Jg54WckFaqZjAxhzCUGDtX4xj8o7fGm1X221Zp8PAL7oBiPg3XSQaHVoJ0E+F8Oh+4WjmbmfiMsZ8R9Mhljv9ai3R1rpn8OElNp36jbWBXzbA/nlzO+YNOoPoXf4L3I7u0udmkz7t9cREWOo0oaKPC+AE5YmkwjrxVAHl0BuylVrLSeClUGjpJDlnxdb70s1CDKxkU9dN9LCVX3XeEqivUhuLMQUg+55Zc+lRG13IRX50RnPQlPncAAW/yacA3rEnifKKTsfmgBJAESPh/Ya8DLnSQDkCDOIH7bpZwdfd9NcAwhxJ1mwUc/eqMLe9dsP/qjaX7QDL8qtcIWLo4w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798498541; c=relaxed/relaxed;
	bh=RjCDJJzfB165MMmAFFVG8sb0EZxsC/wS+jFvOZDb+3U=;
	h=Content-Type:MIME-Version:Message-Id:In-Reply-To:References:
	 Subject:From:To:Cc:Date; b=Wdj47++0vrytl3rB1CMumbEOuZnGkJYShjf42FPASWCKs2uPiLqvJvRQIvtQ3Axj06o8lDvKiNw5/gCCYh82Srkq8swkn0M6MjAG9XzbmS/qqLDq0IW72CGSyXqeEuMzkiVyRrWopC7eXpyqihT+XbTpDSm9UgC55J9bwfJ8fjcxZ37/0+pNXI5VP44T9id/5wTeEvvBIzqnVIPgYDuIJrLGWegQ9ntpsd8yze+VJ6s4/JQo7NRpvsujcUoeIUjUZ2hxzF+3eoUo1iXY42u71L+j7nHRBRuwgr6ugteyfkCOAi8+9vb3w8zedNmextCb2sPqYeXICqAp1QeuM5TQsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+pKsmWz; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+pKsmWz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jysBN2bB9z30VT
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:55:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A3026613EE;
	Mon, 28 Dec 2026 22:55:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A199F1F000D9;
	Mon, 28 Dec 2026 22:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498537;
	bh=RjCDJJzfB165MMmAFFVG8sb0EZxsC/wS+jFvOZDb+3U=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=I+pKsmWzyEaxHJY42xn8+hCaevg7XGGHqTfTTlq1mBxV97nwtMdKx4E3EB+zg4Y4u
	 elo7/3X4b6gvJ2Q07Hx0V3OIPou9FZFpZGdJcwZPoMQPdwEMEfiiu1dg8MxDl7sz+t
	 VLf48lo+TMPnjNLmDRAiTcfr9m5A0nAIxdcYpBofRTEHR9rUBhn1PF/yUyPRbzcPMs
	 VhZK2frVpurGiOFF4xX4mCs32nkuf/UFTyHLOtfMaAgKkXl0e7CnrVpoX/g/8wIadN
	 EbS0zj5Knq38Xe9XrYpt12lBTxyHFfma/4gpaCYvqyV9lEQlr9Lyhx5HGQVIu3Fi2B
	 YB5vVwla+k4PQ==
Content-Type: multipart/mixed; boundary="===============7336091254886489896=="
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <e0d541cc336e95e9e958ed9805d5c26b3849e502e2e18d21914c1a7cd394defc@mail.kernel.org>
In-Reply-To: <20261228221547.711994-2-utkuerol71@gmail.com>
References: <20261228221547.711994-2-utkuerol71@gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
From: bot+bpf-ci@kernel.org
To: utkuerol71@gmail.com,bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,hbathini@linux.ibm.com,chleroy@kernel.org,naveen@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,ritesh.list@gmail.com,sshegde@linux.ibm.com,utkuerol71@gmail.com,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 28 Dec 2026 22:55:34 +0000 (UTC)
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7336091254886489896==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32

TL;DR: Commit message only: the patch looks correct, but the claim that the
merge could be re-added with three conditions is questionable, since some JIT
sequences (64-bit MUL by power of two, 16-bit BPF_END) read dst_reg directly.

> bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
>
> When an ALU instruction follows a register MOV to the same destination,
> the powerpc32 JIT drops the MOV and lets the ALU instruction read the
> source of the MOV directly. The check for this only looks at the opcodes
> and the destination registers, so it also merges when that changes the
> result. For the merge to be correct, all of these would have to hold:
>
>  - insn[i] is not a jump target. Otherwise a branch that skips the MOV
>    lands on the merged instruction and still uses the source of the MOV
>    instead of the current value of the destination.
>
>  - The source register of insn[i], if it has one, is not its destination
>    register. Otherwise it is read as an operand while it still holds the
>    value from before the dropped MOV.
>
>  - The MOV is not sign extending (insn[i - 1].off == 0). Otherwise the
>    sign extension is lost.
>
> None of them is checked. [ ... ]
>
> Remove the merge. This costs a register move in the cases where it was
> correct, but the JIT does not track jump targets, so keeping it would
> need new code that is harder to backport. It can be added back on top
> with the three conditions above. src2_reg is now always dst_reg, it is
> left in place to keep the fix small.

[ ... ]

This isn't a bug in the code, but the changelog says the merge "can be added
back on top with the three conditions above".  Are those three conditions
sufficient?

Some emission sequences in bpf_jit_build_body() read dst_reg directly
instead of src2_reg, so the old merge gave wrong results for them even when
all three conditions hold.

For example, ALU64 BPF_MUL by a power of two:

	} else if (imm > 0 && is_power_of_2(imm)) {
		imm = ilog2(imm);
		EMIT(PPC_RAW_RLWINM(dst_reg_h, src2_reg_h, imm, 0, 31 - imm));
		EMIT(PPC_RAW_RLWIMI(dst_reg_h, dst_reg, imm, 32 - imm, 31));
		EMIT(PPC_RAW_SLWI(dst_reg, src2_reg, imm));

The rlwimi reads the top bits of dst_reg, not src2_reg.  For the
straight-line sequence "r1 = r2; r1 *= 4" there is no jump target, the MUL K
has no source register, and the MOV has off == 0, so the old check would
still merge it.  The high word would then come out as
(r2_hi << 2) | (old_r1_lo >> 30) instead of (r2_hi << 2) | (r2_lo >> 30).

The same applies to BPF_END with BPF_FROM_LE and imm 16:

	case 16:
		/* Copy 16 bits to upper part */
		EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg, 16, 0, 15));
		/* Rotate 8 bits right & mask */
		EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 24, 16, 31));

rlwimi keeps the low half of the old dst_reg.  With the merge,
"r1 = r2; r1 = le16 r1" gives ((r2 & 0xff) << 8) | ((old_r1 >> 8) & 0xff)
instead of the byte-swapped low half of r2.  BPF_END has no source register,
so all three conditions hold here too.

Removing the merge fixes these cases as well, so the patch itself looks
correct.  Could the changelog either add a fourth condition (the JIT
sequence for insn[i] must read only src2_reg/src2_reg_h, never
dst_reg/dst_reg_h, before writing them) or drop the sentence about adding
the merge back?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52400728433
--===============7336091254886489896==--

