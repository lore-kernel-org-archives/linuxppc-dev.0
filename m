Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE967606A327
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p6Df27PQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf6Qt6y5Fz3f7G;
	Wed, 02 Dec 2026 03:53:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::333"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796144006;
	cv=none; b=ao4p08IsKS+nAn2xoqUxnh8uVe02auQLLteUvTWk7YsCkaSiZ19oyrSY1V9deoof7qxUINBk5oXWmX1avTJa1IWX5BD8XBICkPz/tM79xIXYiAwVYhL8rRxJ/dl68KNbU6TvYvQtK9AyQhbGjMpBkEVxXkEweVRQG2pgbomv1lPOj9vj4vX6MVePqrgxMkp7B11uECxe5+fmjUDcNHnTPAzCCR6+xB5y1c9srEzxC89EIC1qn2gRq6fZyEeDIP59EohRlg4V1iBKKfaharnPOxlJoMVLajzdmHecXtKoWR8ADdmTyew9c6ufJSXT09m9g3xFsGp2rD81uH1YOeTdPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796144006; c=relaxed/relaxed;
	bh=zrqSTPUROAnUHv+YEvsHuBuJbjUdkEiMhSkqWKMgPNY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=KXSIXN9u41SeQ2Bb6pBvaVk+COSKuHRTs1dnkEpoYLtP5g3qkNmwi5XOzicUAimZS4R+uOmrdResj8U6LxuV+u9dXSKmccP+e8bsVO3WNjg0yS9cMNPNgZ+X2fP/vUdPMw4xv2fYEtYYxyfTwst32LNTPeqR3vhmnCJOJ6Qi2AQGf7rsntdDH1MpfYSBN64hmroUddpoRUg4U02gYXH2z/76nC4PRqgHtQT/Hddfy38Ng78TIGlCnchYNPP2vj0WccVnRjPgQ/LuILjkRQ80lKWyWGm+tlUAPMfslD8Q84wHfZs5FVJCLkyX8GWtyiTlHgZ9AvICtrRw0eIkJxrk1g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de; dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p6Df27PQ; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org) smtp.mailfrom=lukasstockner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p6Df27PQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lukasstockner.de (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org)
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com [IPv6:2a00:1450:4864:20::333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf6Qr5bTGz3f3s
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:53:24 +1100 (AEDT)
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso148033385e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796144001; x=1796748801; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrqSTPUROAnUHv+YEvsHuBuJbjUdkEiMhSkqWKMgPNY=;
        b=p6Df27PQbnQXb2NTTiyspDNZu64DbN1JqdFDh6t9oBaXXTi0G45BupwtMAk0boNHLE
         q9NS/2lkxdPC9YTTiGM15wR3SH994wvid4M2KV1sy7yMMLaIUO096fGRQjKCEbnd9nKX
         9CS1XLh+mdpmsjRt133T383X8c9tT6bETV3Mh8ggOnl5mPiGU41lC8+zysWQZbCL90kZ
         tfGztjM9yODL5CenznCj21PHY3Gme2gYv/vpeLJ074hJb0jhW6Uf6jJP+1AlsXBieLmL
         jmOjaFL7ndMEETcs2U5nHXPzEhE4JJXHKqVbWOTBBrXSuC0FwdVA/i8n/78aEhD/rYEZ
         ossw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144001; x=1796748801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrqSTPUROAnUHv+YEvsHuBuJbjUdkEiMhSkqWKMgPNY=;
        b=i53RB4zTzjU27DCNCsBbPMVuOAxAvzS/wMCEzY7VIhJkQ51JG1pCehw7arjbNf7wwV
         tM3Fqb69nOvcIDyyr1Bi6gBayBDDqmVOO5qfUMPwiij995IwiN5o1NGZTPti9WEGH0pn
         I+jS4M6yWKjZVTtcMC+eCo3jVi3E8c6QdfRf1C29PNQB/TEjV+C+UG/pFDW9a05FjmW4
         btQ1k79+zV5xBB1JzWFpXwQGf2uYEkNIWsdTHyvTC2geVQ8KNS/vyXe0+OczdVjv2kw6
         /fObfeqdORyeaq5lKl10x6EDWhDAaQNg8Mn/Seqed6irN2TepAbWXRRwIeiBsFUjvIO/
         jR5Q==
X-Forwarded-Encrypted: i=1; AL+hErGdtPP7rRqwGIHqLwFMdb2cJupnXmkd+ltVu8EQ0u15R8eutZKT7bjlCOB63aW1CP4zNo/Y2/KVRLCf+Rw=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/59GeQ5SQFTFHCBM7+Fkf77B9+oK5n+kjiMhH0o83nT5xeExlQ
	2my9uQK+zz9V3VUqsavShYNGes/lJw3DxwzdCwKgX+VT2K6aQLMAJujNlqx2FpXB1qM=
X-Gm-Gg: AZFdTZfu8xg2FAoykqHTOYm18p6uUvIfe0vdIiAg+wGeWUCS7FLgDqPgN0yXvtqArKb
	1/6s7hD93iO9ocroFNgNbA8hnQ9emNsGfq2K7FEzyq7c02D8UZDA3NUPrYF9k2AGhtytDuxPr4I
	bPLxv44VfOtEP5THAV12T7SFXWM7cVK7YkkbWoNZ8rDz3ICDgO4G05Wnnphe2DDPevogC2uzvnR
	N5snHBfRF+h2Zm+0riWpf0tzor7aADgq+P1dhPJC8S6mJfasQslNJYAZ6v4nkx8+B1Woe305nA4
	djAkOtMnvrfITgwHYdICpNpfNmXjfiNz+fuGVjPp1qPWEuh9i8NmNoku2nXLAL587o23GZ/IJ9S
	Eg1+BnNslUBGYCkhnpL6eoqcfGBTAzwcFXuIIcGIOWihT38jRWbN2ls6G3av+PRMKw/2Wc+ARab
	WuJA39zIZq3HIUiMUWGkdf5VNItAaWjfwYu16z24/F+jKAmVJ6vNKRPmECfV6dRdrh9nKFqLqR1
	YU9ADEv6BQX2Y4q19dzZunHJQn8/8SvRDJFjAYGVuZbSwc8sHK+ijjE9EqMMIAeJAt+XqVDwND6
	G3k370mPUC+IXCMubW4M3ty3y4ZKkgSr+UaXPUTUOew94J+2lqZedzV9EO6JQmM4XapKs9lG/0s
	Rq5gRp5SB4l4SaMWRnPcw
X-Received: by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bb88819940mr878921315e9.30.1796144001115;
        Tue, 01 Dec 2026 08:53:21 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:20 -0800 (PST)
From: Lukas Stockner <lukas@lukasstockner.de>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	bpf@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Lukas Stockner <lukas@lukasstockner.de>
Subject: [PATCH v2 7/7] powerpc32/bpf: don't fold MOV into jump targets
Date: Tue,  1 Dec 2026 17:53:13 +0100
Message-ID: <20261201165313.413960-8-lukas@lukasstockner.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201165313.413960-1-lukas@lukasstockner.de>
References: <20261201165313.413960-1-lukas@lukasstockner.de>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a BPF program jumps to an ALU instruction that was combined with
a preceding MOV, it will incorrectly execute both the MOV and the
ALU operation.

Therefore, avoid 3-op folding if the second instruction is a jump
target.

Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit.h        | 4 ++--
 arch/powerpc/net/bpf_jit_comp.c   | 8 ++++----
 arch/powerpc/net/bpf_jit_comp32.c | 6 +++---
 arch/powerpc/net/bpf_jit_comp64.c | 5 +++--
 include/linux/bpf.h               | 2 ++
 kernel/bpf/core.c                 | 9 +++++++++
 6 files changed, 23 insertions(+), 11 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit.h b/arch/powerpc/net/bpf_jit.h
index 4da8bde92e1e..fea87cc88b85 100644
--- a/arch/powerpc/net/bpf_jit.h
+++ b/arch/powerpc/net/bpf_jit.h
@@ -224,8 +224,8 @@ static inline void bpf_clear_seen_register(struct codegen_context *ctx, int i)
 
 void bpf_jit_init_reg_mapping(struct codegen_context *ctx);
 int bpf_jit_emit_func_call_rel(u32 *image, u32 *fimage, struct codegen_context *ctx, u64 func);
-int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct codegen_context *ctx,
-		       u32 *addrs, int pass, bool extra_pass);
+int bpf_jit_build_body(struct bpf_verifier_env *env, struct bpf_prog *fp, u32 *image, u32 *fimage,
+		       struct codegen_context *ctx, u32 *addrs, int pass, bool extra_pass);
 void bpf_jit_build_prologue(u32 *image, struct codegen_context *ctx);
 void bpf_jit_build_epilogue(u32 *image, u32 *fimage, struct codegen_context *ctx);
 void bpf_jit_build_fentry_stubs(u32 *image, u32 *fimage, struct codegen_context *ctx);
diff --git a/arch/powerpc/net/bpf_jit_comp.c b/arch/powerpc/net/bpf_jit_comp.c
index ce2966c52ac5..01151a78f2b2 100644
--- a/arch/powerpc/net/bpf_jit_comp.c
+++ b/arch/powerpc/net/bpf_jit_comp.c
@@ -289,7 +289,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	}
 
 	/* Scouting faux-generate pass 0 */
-	if (bpf_jit_build_body(fp, NULL, NULL, &cgctx, addrs, 0, false))
+	if (bpf_jit_build_body(env, fp, NULL, NULL, &cgctx, addrs, 0, false))
 		/* We hit something illegal or unsupported. */
 		goto out_err;
 
@@ -303,7 +303,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	if (cgctx.seen & SEEN_TAILCALL || !is_offset_in_branch_range((long)cgctx.idx * 4)) {
 		cgctx.idx = 0;
 		cgctx.alt_exit_addr = 0;
-		if (bpf_jit_build_body(fp, NULL, NULL, &cgctx, addrs, 0, false))
+		if (bpf_jit_build_body(env, fp, NULL, NULL, &cgctx, addrs, 0, false))
 			goto out_err;
 	}
 
@@ -344,8 +344,8 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		cgctx.exentry_idx = 0;
 		cgctx.alt_exit_addr = 0;
 		bpf_jit_build_prologue(code_base, &cgctx);
-		if (bpf_jit_build_body(fp, code_base, fcode_base, &cgctx, addrs, pass,
-				       extra_pass)) {
+		if (bpf_jit_build_body(env, fp, code_base, fcode_base, &cgctx, addrs,
+				       pass, extra_pass)) {
 			bpf_arch_text_copy(&fhdr->size, &hdr->size, sizeof(hdr->size));
 			bpf_jit_binary_pack_free(fhdr, hdr);
 			goto out_err;
diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 83457b21d0a8..ec2d5ce2f70a 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -334,8 +334,8 @@ static int bpf_jit_emit_tail_call(u32 *image, struct codegen_context *ctx, u32 o
 }
 
 /* Assemble the body code between the prologue & epilogue */
-int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct codegen_context *ctx,
-		       u32 *addrs, int pass, bool extra_pass)
+int bpf_jit_build_body(struct bpf_verifier_env *env, struct bpf_prog *fp, u32 *image, u32 *fimage,
+		       struct codegen_context *ctx, u32 *addrs, int pass, bool extra_pass)
 {
 	const struct bpf_insn *insn = fp->insnsi;
 	int flen = fp->len;
@@ -368,7 +368,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
 		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
 		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
-		    insn[i - 1].off == 0) {
+		    insn[i - 1].off == 0 && !bpf_insn_is_jump_target(env, fp, i)) {
 			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
 			src2_reg_h = src2_reg - 1;
 			if (BPF_SRC(code) == BPF_X && insn[i].src_reg == insn[i - 1].dst_reg) {
diff --git a/arch/powerpc/net/bpf_jit_comp64.c b/arch/powerpc/net/bpf_jit_comp64.c
index c1e86fe0bd79..d7edb2723f42 100644
--- a/arch/powerpc/net/bpf_jit_comp64.c
+++ b/arch/powerpc/net/bpf_jit_comp64.c
@@ -964,8 +964,9 @@ static int emit_atomic_ld_st(const struct bpf_insn insn, struct codegen_context
 }
 
 /* Assemble the body code between the prologue & epilogue */
-int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct codegen_context *ctx,
-		       u32 *addrs, int pass, bool extra_pass)
+int bpf_jit_build_body(struct bpf_verifier_env *env __always_unused, struct bpf_prog *fp,
+		       u32 *image, u32 *fimage, struct codegen_context *ctx, u32 *addrs, int pass,
+		       bool extra_pass)
 {
 	enum stf_barrier_type stf_barrier = stf_barrier_type_get();
 	bool sync_emitted, ori31_emitted;
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 1dd9db16f324..c1a7a0be3a9c 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1697,6 +1697,8 @@ void bpf_jit_uncharge_modmem(u32 size);
 bool bpf_prog_has_trampoline(const struct bpf_prog *prog);
 bool bpf_insn_is_indirect_target(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
 				 int insn_idx);
+bool bpf_insn_is_jump_target(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
+				 int insn_idx);
 u16 bpf_out_stack_arg_cnt(const struct bpf_verifier_env *env, const struct bpf_prog *prog);
 #else
 static inline int bpf_trampoline_link_prog(struct bpf_tramp_node *node,
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 0bfd23a41401..27c200f43dd5 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1662,6 +1662,15 @@ bool bpf_insn_is_indirect_target(const struct bpf_verifier_env *env, const struc
 	return env->insn_aux_data[insn_idx].indirect_target;
 }
 
+bool bpf_insn_is_jump_target(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
+				 int insn_idx)
+{
+	if (!env)
+		return false;
+	insn_idx += prog->aux->subprog_start;
+	return env->insn_aux_data[insn_idx].jump_target;
+}
+
 u16 bpf_out_stack_arg_cnt(const struct bpf_verifier_env *env, const struct bpf_prog *prog)
 {
 	const struct bpf_subprog_info *sub;
-- 
2.56.0


