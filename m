Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD30606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHOWPlXa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrJh3Rc6z30DH;
	Tue, 29 Dec 2026 09:16:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::631"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496164;
	cv=none; b=bqu+VafCSasbDU8WmSNP7NqZqY4r7qC5zKbV6Zd6znHxXIx9gS7EbY4D57RTSe08dDijF2FWdIJHKVHJPVz6sIfsZJY7dnVNcFjKjZeRpT812JKnl4P6UyvFYS6O9vrCFYj0myF+KYgPEa1lMD2U0CYgmnKs2V94VKuyS/F6kyQxn9cRvW7gCCg/qIgVSSHUbfFzN6Au2eIvDpWjGzaPPnVq3v7qG9Iflo3JVmpkO04E+tadRvHUsdZwEDpUfGp4XfIffIKKGXjQ7EQgArr+eLJA22zCsC0D28jUCjV2J5L1ygdZPYku+m6j4DJEAV3K/sWHxTg3zlhYSimPDwS+9g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496164; c=relaxed/relaxed;
	bh=a4Z3VYb0vx/4/Wd4ZasAe8soQZ0uuURuH8523f3tWkQ=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=B3rdyYAqMc2yXVNrzK8GtEzwQ3/00tybOGJCqcJfUPoAIuFiRNAKd+xKwF+4o+ux7t8OilxEqEZ77cQjq2jjVC7++HOhbZXwCLy3Id7Ylxr41Edm8SotJANb34GWNSp/5Yank3W+E3B8B3c+sZ2KIQnJBpsNc+exhtmKUgCnGWhD8AhiBizrlJwH0R/LmQdq6tASFf5HQXSKWCAU/sKbipt7oJrdh9c9F5+AbCrCxCo8+lnVprNSmEwNjYVe859T7khB3WPGINMlsnt6KuEuNTThJc7o0OceCb0rsnv8UzepW0LDtS2oLgUZZThkS9m3oFm3FICAp0N92A1wkHEOtg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHOWPlXa; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHOWPlXa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com [IPv6:2a00:1450:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrJg30sDz2ySN
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:16:03 +1100 (AEDT)
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso796635866b.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 14:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496160; x=1799100960; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a4Z3VYb0vx/4/Wd4ZasAe8soQZ0uuURuH8523f3tWkQ=;
        b=XHOWPlXa42YE4OV9UnaIpXNUAfxR6PUTjrEGKyzejLv3DrMuOmdsYjBnzZGKJb4Ito
         4ZJwOeTqlnQLm+iJkHy4R/HhYc+i3fMxgrlc73+MshiblgpeSzeLfdgDxNbx3rIxD+H+
         WFDeg0MvrOszEpAVEJKPm3WSwAqjCBnVFB8ciufEhgL57ylcViIFH6Di51cX0hK/Mq7B
         fdhLT7b0p9AlLUsIKQHSbf/QA3NeEZ3dF9Xj1CA+0n4lPiRyeeopbJnUp+jS/qaMPH1z
         XdO5My2vf96xGvwsdFq9MkrdIPuEJb5y5BMupdXcv+ip+D4A53/aDNeJTHGxiW5OJ0S1
         bnqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496160; x=1799100960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a4Z3VYb0vx/4/Wd4ZasAe8soQZ0uuURuH8523f3tWkQ=;
        b=oC3Qn5Kt73qmWOoCWLgQzzs3jFgi6Ovp3KwtEf26j7m/GruER/30EiO1K+3sUKojd2
         uihfa0ivTe/eZOV3qX7beWADkY/meXgqDESoJY/4rz3VnxvKRYtXQXpTpv/K3mSZoe1r
         y/jn0UnsYR1xtwx0BG7WB7pUXXt0NHi7A0anWYZv85hSP2gM6sFKIhvxulWQ5KpcE7yi
         dg8lfspAre6eCe+fBtKR34E34XX8z8RSNAFHLhEuJRukwMSO+vlY3Dx05qNxf5FnKRS9
         hUY2NeNkSfiXHOlN+YrBwjiybpxUAEf2/cXSXlRlTo5gohGLlufLHdsOidVScpLI5FqO
         D6xA==
X-Gm-Message-State: AB4q+uEZKkD9cBVBHeJBag3233JgKCs13C91BRLxtaSATbPjOAzBb536
	9dhZaMpDSaA62Qx7KNqAtCt5H8sbK1gkek5EB+ufqqJYgrYDYEmMXT8G
X-Gm-Gg: AZFdTZepzArzyfRJkzlhkoekGZ2HAAo6OC80y4xaNbRyynhwH7+QwJJV0tO3L9Oy38h
	CqS9lm825fXC8VYSo0C5HQyJDoHxfkN6/Pn+7gFMloE5G8iTGuPfSuHusozxy2P1jqI2VALRrn8
	yYY+n5t5qgyZq9rs1v81svuR+327sKzPsz5CQwIb0x6uGwb6iDQ7EzjVHxRvW4qdDDcfKppen1D
	MC3av2QEP0vLbZE28ckAF4L8nwqBn6HAkXSfqYFZZ3yZg5iPfe2LgoiZ9xKeuofnHo7Aj61qo3r
	Ei8od8t1Lbt6sk0iwM2k3dpeIYfJUTSiB6G0Hb96g7UUdNILKaLsr76q/QgPbv/sI96Aw4ciCHO
	40mAUNgT5KOdHP4FCBJMRvBP9BZvxJyeg3A23lcckqzpnYZcEkASKgM3JnrywNvMVX5EvT87Ciu
	svLs5+kC9GKXjyFf2EkyVQcU/ZGVMD7/p9YXlAwccuhP00e8/a+KZrSkPKFnJwYUk7ffPRuCX2Q
	CY+m0o0DBq3p+fsAOcU2xexmAT41kEGL4Gte2NYrTDVw7vmKELWzk5CJ/GMysG1GPwTNRLoYarp
	j4hlGsugdDRgLiU45unpybPsvYbmuS4sJLU4Kzn+97xoOwlgjlpEeefpE1r6IOSfKy+GDObxUVA
	xXfRBJNs6fCHGxTMnYWvU/m/mbawoSDQsKI+LbPcSjNervT6HJSEp0JIlbSlV3oul3F5vJTUvTz
	gJKhwK9+iJCl3Hm2Fh03O3+hchdJmApj9k+rNjY1zc
X-Received: by 2002:a17:907:1990:b0:c55:8609:1d33 with SMTP id a640c23a62f3a-c59ea810e84mr1202275566b.24.1798496159633;
        Mon, 28 Dec 2026 14:15:59 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm796130966b.80.2026.12.28.14.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:15:59 -0800 (PST)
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
Subject: [PATCH bpf 1/2] bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
Date: Tue, 29 Dec 2026 01:15:46 +0300
Message-Id: <20261228221547.711994-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228221547.711994-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com>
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
need new code that is harder to backport. It can be added back on top
with the three conditions above. src2_reg is now always dst_reg, it is
left in place to keep the fix small.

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


