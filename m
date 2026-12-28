Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD68606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ny3q9C/w
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jysYT5Qy0z30g6;
	Tue, 29 Dec 2026 10:12:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::636"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798499533;
	cv=none; b=auLw7htZfbQ2N9aDdadoxYwG5W07Wm5S0klPb04ygfY/C5VWWhjM4umvqvvxU/YNYH/Ay7LHmZp7WoKmafgsfbd74VrOU15WOyjvJhOzXMwwJAtJhgnAEc9YeqdYkpJcNRlhyuIx7HEl7lY88DXZgaN3fVQ4mYJ2zalLualyQ6WN9isqyMVhvIQMkmqKTwLGB8IHqUMzHc9dUynQ2NqqnWUh5ZFnrI3QtJipadcrXeYnaO2XU5L3kdDHZIqn2RnBHiE8QcSzwZ9y2hy9poiWOOVxqZfafDWa0SBg8oMBE40dryjP4GXsq7h256zC95QF0P4oZ/z1GZYYikqR1bJtcg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798499533; c=relaxed/relaxed;
	bh=/eo9zFj6uKBxFvE728VDSCOnAmcW305JNfHgzvkVcg4=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=kXISqiKaSpwY3LrVX69crSr2XAZe6nTgHWvcanN1qA36e7mzuyo/AZMzaGpAgI86d9bUQYBiANlS3mXS5cZzV2sjpjnTR8a9p0c8v6KTTbn1xcLLdnOD6NdvwS2ecto0KdzLIaLj7KVzetXvGyfkPdAbZUTl2XfiabWMElmSXLobGXTWispA20Lf2rj8eXMgtV8F8gId1m3xPQqK0CAOwxK/lnBw4OgIubVHVo+EtRYuK1MGy7+8dKalzd5bC4HKOWJS33lkRnmvECj2Ssh9ditKSA0FCfnxeBBFZHjfIBMY2C1rkqZncEshq8PzdOkevL7uEu9EFJkWeAKFuxm02w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ny3q9C/w; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ny3q9C/w;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com [IPv6:2a00:1450:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jysYS3pFWz30fh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 10:12:12 +1100 (AEDT)
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c566eb60272so895594966b.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 15:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499529; x=1799104329; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/eo9zFj6uKBxFvE728VDSCOnAmcW305JNfHgzvkVcg4=;
        b=ny3q9C/wSJhVDyroEqSUXND8FaaYRQ0HGboMqF4NlIuPf/QB/Dvz9cbiLE+jfK4UJR
         WHrRmXW19nqkbSMc29hON605Ke56ycyPEqn1hcs/IKnWWNe+LrU08gNBYsCSOoqzhXIa
         6Au7DxKiQjqZwZ/bCkSsf1+bBzC2Ru3+oxMQCGEyjvW/SRjYdsw0Q1pwcs8KGx8YHgCn
         PF/f/WDks6lMaJj3pcRoj6K1PNFZ0TFMiW8GOaz3jMJ4ZPujVW7g7Yj0yOpPFjlzGYln
         UySDcADtIPPqJazePWsYdrkXGHIf1+06/cJJ8NuCaT9czYBGdvKaC86Lbz69ncs0GtFJ
         WJIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499529; x=1799104329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/eo9zFj6uKBxFvE728VDSCOnAmcW305JNfHgzvkVcg4=;
        b=I0pwvKq7OFFI/yCEzNg8QPtcGTrW3BtLplphcpd0UuL5IHQUW78ftohyA/lE1CJlpt
         g3Hs63wCcL0uDhGLyQzRLCl8Gc/Ml/RPS4C4so8dvapuNkpDzQwiG9tACXoN6gG2yv/w
         PhTIxpdM/Xz2h0n1CnJX7K5yPIBBphCwL5H03S8Ojb89bI1Qj8SVXEQpAaS7SuJ4DjoC
         /hhpEe5ruwQ7AoibJcoIu4tLKJHccGymwGpznyUb015inItiPSxYRRLsQfN/0lNQs+Um
         v3WiEyqQsDZKq5ztccK5HQD6MbkEqCoD8y0mIDhDXA2jfY9pW6J4/+xjTQ73yGPBXNje
         UlOw==
X-Gm-Message-State: AB4q+uFNjtrTRZ6UiTW4l9/roKe1cIEOcC5MgjMlAhC22v76g9Ec9yZq
	7S5AIOnZVz1j11a/6kXlith/tlfhHsdIFRXIrxfxq3os5Jm3WGsHY7VF
X-Gm-Gg: AZFdTZdgCt6flDpgSYgjjKICnHhR6ZqKCf3kul71u5TvC+Vc7XqhUS8IOAzvjueU0kU
	mvb5SnXpzcCwmz/c8e9CwMxi/eOscKzXnciJOE0+tsjdQUH6ykgxWWnFHX6Llz/iGXeo975iruW
	1au7ApFJtcYYjHcmyPgn1vJyPbVS4zqbweYQ6sBvSg5QPK572qWL9FV7iwauJ+KbyxT6ggAP2Zl
	3n73DzflVOs1xu2DWaR50m2JLTBjZpHyQybKRzfC+QOmNPT8S+qZC1NZJDD4+OUFKpbHHivH/1T
	MoMBrcQ9QKIuE2fQNq/5bn/e/zXIwEja/ycxBzHY5lzIzAfOjAe2Y8t3f5EZboQOfgSEhGL5GFV
	xiaxZ8GJiewX5FPRgGwwSVeJ2b1sTxnw9C9+11nzb54RxrQM2m/QQVxftgnZSrU+DH+Fy8sMoWy
	NXHXkUFpRu4Na7alXPXHyRTHLu33N5sv7Q1W+krZNfC4go9yDGRY62daCjM3Uemut4+Wl6gq4gn
	VVxSw6Ju76yEHsnEPUEpTUmchP84pQcjwJSj7LKz1VbL6x6j0Kh4Zdvv7kxpIBFGJV8kNF+XmZ9
	vUQF5wJDT1KJy4uGaQwEaItM6OQqFwLqbVJEsDhK/ag1SfbFAbbzFdHjuEq9DidQLPHR3uuGxUY
	PqCliTHvuyDcAxhj15B5eryXs81lCLEk+FtxJZqSh5gk7VkCF3VcrQ9vGExS22g0u4P77lIno3f
	usY3XpGvlmSov1np4GTdAH5oR2EKFhsFvVDhQ5y7uj
X-Received: by 2002:a17:907:3fa6:b0:c55:71c3:b7a5 with SMTP id a640c23a62f3a-c59ea81af16mr1445067166b.32.1798499529259;
        Mon, 28 Dec 2026 15:12:09 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a41ce89bfsm248350366b.75.2026.12.28.15.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:12:08 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v2 1/2] bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
Date: Tue, 29 Dec 2026 02:11:49 +0300
Message-Id: <20261228231150.734223-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228231150.734223-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com>
 <20261228231150.734223-1-utkuerol71@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an ALU instruction follows a register MOV to the same destination,
the powerpc32 JIT drops the MOV and lets the ALU instruction read the
source of the MOV directly. The check for this only looks at the opcodes
and the destination registers, so it also merges when that changes the
result. For the merge to be correct, all of these would have to hold:

 - insn[i] is not a jump target. Otherwise a branch that skips the MOV
   lands on the merged instruction and still uses the source of the MOV
   instead of the current value of the destination.

 - The source register of insn[i], if it has one, is not its destination
   register. Otherwise it is read as an operand while it still holds the
   value from before the dropped MOV.

 - The MOV is not sign extending (insn[i - 1].off == 0). Otherwise the
   sign extension is lost.

None of them is checked. The result then differs from the interpreter
and from the value the verifier tracks for the register, so bounds
established by the verifier may not hold at run time. The first case
does not need unusual code, a conditional assignment followed by
arithmetic on the same variable is enough.

Remove the merge. This costs a register move in the cases where it was
correct, but the JIT does not track jump targets, so keeping it would
need new code that is harder to backport. src2_reg is now always dst_reg,
it is left in place to keep the fix small.

This was found and fixed with the assistance of an AI coding tool
(Claude Code) while working on the shift fix in the next patch. Tested
under qemu-system-ppc (mac99, G4) with pmac32_defconfig, BPF_JIT=y and
BPF_JIT_ALWAYS_ON=n, comparing the JIT with the interpreter on 12 small
programs that cover the three cases. Over three boots each, 10 differed
before and none after. A reproducer is available to maintainers on
request.

Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..86adafddc372 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -331,7 +331,6 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 
 	for (i = 0; i < flen; i++) {
 		u32 code = insn[i].code;
-		u32 prevcode = i ? insn[i - 1].code : 0;
 		u32 dst_reg = bpf_to_ppc(insn[i].dst_reg);
 		u32 dst_reg_h = dst_reg - 1;
 		u32 src_reg = bpf_to_ppc(insn[i].src_reg);
@@ -349,15 +348,6 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		u32 true_cond;
 		u32 tmp_idx;
 
-		if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
-		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
-		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
-		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
-			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
-			src2_reg_h = src2_reg - 1;
-			ctx->idx = addrs[i - 1] / 4;
-		}
-
 		/*
 		 * addrs[] maps a BPF bytecode address into a real offset from
 		 * the start of the body code.
-- 
2.34.1


