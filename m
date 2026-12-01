Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55650606A329
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 17:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaA5SXQ4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf7cX1wB8z3f8N;
	Wed, 02 Dec 2026 04:46:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796147212;
	cv=none; b=g7z41IRABnXHO+wpFRiR5N9ie9WA312J4R5w9llLlNUYnCNYP6hq4FXJLMvhwhyQDMN6Hey33ivGBDAsWdG77hp+KTHD6nxNMb8Y1IHCBogWvaPPF9pXDrNzjTT+vHfNWKBWYJMw6wf7FPmFH7bnTcz4giPtRLrUIRMeYS238ENFw8CLaD7ljtc+8GXGQaLSoRfAb04JbChHxvCdyS/PTAYXxAIaRu3q0dU6UcYWGLfQOA/cMsnJx6szlvdMODghpWNGMeqsfmWa4SP+/VVZBPeP5Dtup0mkdPkoTJ0cFhq4Wvu2QBsWeNsrOGiC9aK1mSz/No3Bp6dllQt49Et38A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796147212; c=relaxed/relaxed;
	bh=oifILLwtsLBUQheeZvSWDumFeZiTsleeoRXIDL8gAYM=;
	h=Content-Type:MIME-Version:Message-Id:In-Reply-To:References:
	 Subject:From:To:Cc:Date; b=KiinFhuL+7hCaUdP9iQBUuH10lHbJgAG9PrKOU4L0PaJ+snkLMkfBTIPNHP1uSVf+thcHND+LhTv68nXVyrzKzsp2Ef5vqXpmbAv2MKYNqOTT9iVuxT+NqCsvAAFbu69GRvX24eU+4hYytubFVBd+zkBDtGzo/c7WD5xuXpFnamg4ZTdCtqgze50k+hCvkUJwlp3sGqrldVbV6fsoVoX9tiNYsPWo8SCqYqqrtfCUM88gv7vfl0KXbYmjDS8Hs/f4QVrqfgZyFsQbnsVCruFANbvp6SSKvccBUTUNTxur+q1C3SIVMSwTh5c/Jd/DEpC9+6qwaOgE9eJn77oxzFVDQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaA5SXQ4; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaA5SXQ4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf7cW0MK7z3dd4
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 04:46:51 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D36845565;
	Tue,  1 Dec 2026 17:46:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA511F0089C;
	Tue,  1 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147209;
	bh=oifILLwtsLBUQheeZvSWDumFeZiTsleeoRXIDL8gAYM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=TaA5SXQ4kB+Bkeq7e8pAOy3CWYYjIQ/rkkCYtzVmjqI0jygbZwEHvWJcI1JtgSRn+
	 lDbyoX16NbH1Dbytykdizv/lWlXJUnb1595fB8c0VgePSRoq5Tgwv/lKcESBTbkgjf
	 zh8ujrJImpl8ydtwjYcd4JMh+K46X+ncjmTKDz/q2hLgF97gxGgIoN3RpnTi9sT5Ft
	 i9rjfp/uV3my7uufmsZfqmKJs2ceBTz1nP33J2m6EVb+IiGBwecOsN30jVAcSbzaJO
	 FC3YZgSERwZf30fVb3cD56f8JIwYg2agvyuKdlCpb32WhQHB7RvrP+klZObxG/L3K0
	 iZyH5EuuyapLA==
Content-Type: multipart/mixed; boundary="===============1789583603075104863=="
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
Message-Id: <1596cf168f1ad8603d53fa2d9bee7fdc55a46b2391939e37b384d1b908196e4d@mail.kernel.org>
In-Reply-To: <20261201165313.413960-8-lukas@lukasstockner.de>
References: <20261201165313.413960-8-lukas@lukasstockner.de>
Subject: Re: [PATCH v2 7/7] powerpc32/bpf: don't fold MOV into jump targets
From: bot+bpf-ci@kernel.org
To: lukas@lukasstockner.de,hbathini@linux.ibm.com,chleroy@kernel.org,naveen@kernel.org,bpf@vger.kernel.org,linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com,mpe@ellerman.id.au,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,lukas@lukasstockner.de,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 17:46:47 +0000 (UTC)
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1789583603075104863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> powerpc32/bpf: don't fold MOV into jump targets

TL;DR:
- ppc32 MOV folding may still miscompile jump targets for classic BPF (no
  verifier env) and after verifier rewrites move jump_target
- Possible wrong results or an out-of-bounds access

> diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
> --- a/arch/powerpc/net/bpf_jit_comp32.c
> +++ b/arch/powerpc/net/bpf_jit_comp32.c

[ ... ]

> @@ -368,7 +368,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
>  		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
>  		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
>  		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
> -		    insn[i - 1].off == 0) {
> +		    insn[i - 1].off == 0 && !bpf_insn_is_jump_target(env, fp, i)) {

[ ... ]

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> @@ -1984,6 +1984,15 @@ bool bpf_insn_is_indirect_target(const struct bpf_verifier_env *env, const struc
>  	return env->insn_aux_data[insn_idx].indirect_target;
>  }
>
> +bool bpf_insn_is_jump_target(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
> +				 int insn_idx)
> +{
> +	if (!env)
> +		return false;

Without a verifier env this reports "not a jump target", so the ppc32 JIT
keeps folding the MOV into the next ALU insn even when that insn is a
branch target.  The NULL default is safe in bpf_insn_is_indirect_target()
because programs without a verifier have no indirect jumps, but they do
have direct jumps.

bpf_prog_select_runtime() calls __bpf_prog_select_runtime(NULL, fp, err),
which reaches bpf_int_jit_compile(NULL, fp).  This is the path for classic
BPF (bpf_migrate_filter(): SO_ATTACH_FILTER, seccomp, bpf_prog_create()).
bpf_convert_filter() emits:

    case BPF_MISC | BPF_TXA:
            *insn = BPF_MOV64_REG(BPF_REG_A, BPF_REG_X);

so a classic filter such as:

    jeq #0, L, 0
    txa
 L: add #1
    ret a

becomes 'if A == 0 goto L; A = X; L: w0 += 1'.  The fold condition
matches, and the taken branch computes X + 1 instead of A + 1.

Can this path, reachable without privileges, still miscompile?  Should the
NULL env case return true, or should the JIT compute branch targets itself
from fp->insnsi?

> +	insn_idx += prog->aux->subprog_start;
> +	return env->insn_aux_data[insn_idx].jump_target;

Is jump_target still valid at JIT time?  It is set once by
mark_jump_target() in bpf_check_cfg(), but the rewrite passes later in
bpf_check() move the instructions around.

When a pass replaces an insn with a multi-insn patch through
bpf_patch_list_add(), jumps to the old insn land on the first insn of the
patch, while patch_list_adj_aux() copies the old aux data (including
jump_target) to the last insn of the patch.  Only indirect_target and
nospec are moved to the landing insn:

    if (p->target != p->self) {
            slot[p->target].indirect_target = last->indirect_target;
            slot[p->target].nospec = last->nospec;

PowerPC has bpf_jit_needs_zext() == true, so
bpf_opt_subreg_zext_lo32_rnd_hi32() rewrites ALU32 insns whose upper half
is live into [insn, BPF_ZEXT_REG(dst)] via bpf_patch_list_add().  After
that, the ALU32 insn at the jump target has jump_target == 0 and the zext
after it has jump_target == 1.

For example:

    if w3 > 15 goto L
    w1 = w3                // MOV X, off 0
 L: w1 += 1                // ALU32, jump target
    r1 <<= 3               // reads r1 as 64-bit, so zext is inserted after L

bpf_insn_is_jump_target(env, fp, L) now returns false, so
bpf_jit_build_body() still folds the MOV into the ADD, and the taken
branch lands on the fused 'w1 = w3 + 1'.  Since w3 is unbounded here, the
runtime value differs from what the verifier tracked, which could lead to
an out-of-bounds access.

Jumps inserted by rewrites also never call mark_jump_target().  The other
users of bpf_is_jump_target() (verifier.c) run before any rewrite, so this
is the first consumer after the rewrites.

Would it be more robust to have the ppc32 JIT compute branch targets from
fp->insnsi (as arm64 does with ctx.tb/find_tb()), or to have
patch_list_adj_aux() move jump_target to p->target and mark the targets of
inserted jumps?

> +}

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46701268444
--===============1789583603075104863==--

