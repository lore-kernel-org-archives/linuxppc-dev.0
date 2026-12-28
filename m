Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22280606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 21:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vr6OXPAj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyqQb2M9Pz2yfR;
	Tue, 29 Dec 2026 08:36:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::52b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798482464;
	cv=none; b=P2YxJtA4qmM/SMEe3z+PGj5N1zoCj6MqwKvbXj79QVudoebdq7z7cxrN9qvJlXtLlpA8cdPW1CflAhSyPY3h41A9WyI8rWw8rJva5JCa12LeDHAHkgCRF76GbjVEwgOl+iQRGVVPGnPEEzVDhr7JAs3G7vMWbdlXTXFBdclkMqOtj+BLfYthGOynwnuO3lhNfR4IOSl07/QukMWnlD+2o5IeRW7LqRDgZ+kQm4QvCEdpp934DxfBKjjts3PwXbLLOM+0f0Yunh7iy8o7G/Z929HvATpUtBQMCKlWWCD98smHgoN+2iDBh7N44LEAdJAzFuZBEt2g48RumCgm0PptRg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798482464; c=relaxed/relaxed;
	bh=7AMYwa9Xi3ILSUDFuvqdPR4UIUSaNdQjPay+m5j/1RI=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=nEAWoBcDvB4nJlBbBrcmr3qcsHW7JJQXcyI5adK5rTKKAXCY2oRILmKCIbBDOIpdOcxo6GnaKgK6spYIDqrq/h9ylFDpyU6gBNUb9b3VGJVeu+p6HlRxWqUdhA89WTyztY1UWiQw51BF6InqlOZWET56kfq9mE23d/MwsK42XdCK54efa/ds/Mh26mVKC8AopOJ4ryQWf65jIeXigZZosvGc1j2MYER6m6cRLUwPL8q1uaja1gxCGUXAZpv2/GVNR8wTBSh0Qy+uluFlqsLZleTD/7Uwsn+7VZRScuBbL2u2if1+JIn4Q28zqCjOOhX0LSf558PQ2BDx5Qq/6izb6g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vr6OXPAj; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vr6OXPAj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com [IPv6:2a00:1450:4864:20::52b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jylFC2Pjjz2yRc
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 05:27:42 +1100 (AEDT)
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso6454202a12.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 10:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798482454; x=1799087254; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AMYwa9Xi3ILSUDFuvqdPR4UIUSaNdQjPay+m5j/1RI=;
        b=vr6OXPAjXQM67dfIvh2Fa1XOb5axajlrQvnmiMb3hhcgaCqXUCCxcfjARgWIYTYjnF
         uW601zVUvMzrgPJkFIfm23FtS7uJGe3P4QDL/eSqu7s4Z6r0PgaYboW94dLrD67c12K+
         3nGGsErfJbo3bESlcPiC4RlQ9TrrucA0eOW7fdmZ34IpUQZgoMrHgRU5O0ZKTAeaNv17
         WP1nif8A7Qq/e2dqTEwK62Bj86I6UUEX+H0DqXQ4Op+29WocUt/R/9QE5xi/hs2GjknE
         PBJTqSvivBQHTnVpHT3299lx7gXePD1wnBEjbejhJz0T/kEu3iTAfW/kGxAQhFuRaBTD
         l4eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482454; x=1799087254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AMYwa9Xi3ILSUDFuvqdPR4UIUSaNdQjPay+m5j/1RI=;
        b=N7KQlILcMZJVGcMdIc88/lyFAFQcQZXMojS54a+uI4ryUOsLLdJDXIrSqV7s2MqNDH
         SZqJw5bMBAExUVzYO+GaE5JuYOFN15ZT5saPRlX+lnoaXk69Ef5DI8fVfUlEL7I7Wr0C
         dsoZ1tWGlqHjY6vuRp9PiNfOauQhWRNt86y5CK5gmh0qntWzdtvlRbDvTrZz690PypBw
         k6pYG6hVey067OcwMyrIZ8bsy4pxLDg/EslDxy8zmTxUaQSuh5YsW+X0LLQ51RYwYIRC
         SEsmFicHkqd3w9xe2LXpQQ6e3YguqSGj7apRxyx4QdrVSytAiKG78Iuv2wqwTpnLwZ76
         cd2g==
X-Gm-Message-State: AB4q+uGomCNyB1/OFsPH+u1IavT2EZHHj+MBUPVqSjcC2/sPITNEiDBw
	Qsa0hGX4AQJf9+U66soA09HezwVDazrsSwwKEnltto4pJkQy6AcTqxpF
X-Gm-Gg: AZFdTZfnnhzT04UOcidkUTSnCMU6ZDuHy9ocjpsReWD/v/C2Cb9ZuPOndLmz2ZvZRQf
	8sjj+eCP9nUqDvf3ThnMmuID6vfrDG6vazzc7LkspJX0RfaE/AbwBSA4hB087VcHzCQq2TWi4GV
	8U8jj1mPIsF6ndd7YDLJkYqU2qJJSutDt7eWS0F+mSQSFcYxy/gH++zMHJ2fq7oiAKXOj27bIyQ
	fNmZVFtM59WdIEFMBta52uRaCgys0xBKmlyOfzTk62yO9rTM/RUMrAysxA0L4SgDBQezDLcvNkB
	6jc32U/QgEZpp6xw418Aw9esFc4J20nIa9O5nYTGPAEFWDqPbCeypt05G6QY4+t6ZLWfDXOlhSp
	nwknFGgwtn+9ZiW5OK2czHP9cH4fX9VNJ5y65WSfjPCXUs/7YY6R+VwlMv7B0uJs+c9HPhCT+1x
	DDJQsucxZ+NROMWt96X87LLgiGvswy+NY1RvVJizgRK+9bWBciWadXQM2XsmX20SRqGdZROtDDD
	lYeICUbGvRedezdOyRizqkj5d04BWW6IB3a6htA/WksjqxT1m1+Wsl48zn0AUb06Z98+XhYltl6
	WHZHzZZ/mX40KCrocoXHzYcmXIUsew2PU02c62Jq7PmaQXNL7wv+q+m93jxADV1RwJXoWavLEJz
	CEDGQVhIZ/x4UiMGa6oUA1YsQmqfsU6IJ01SyctlZM40LLq3XtjW6q3uIThBqTQ4xl4rJMkRRA8
	N/WEXK65wIXkmtT4RaHDLCHOaObFGTzf1s2xxqebhsLg==
X-Received: by 2002:a05:6402:c550:b0:6d6:38e:ba62 with SMTP id 4fb4d7f45d1cf-6d6038ebf39mr4652053a12.43.1798482454476;
        Mon, 28 Dec 2026 10:27:34 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm6839191a12.16.2026.12.28.10.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:27:33 -0800 (PST)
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
Subject: [PATCH bpf] bpf, powerpc: Mask the count of shifts by register
Date: Mon, 28 Dec 2026 21:27:23 +0300
Message-Id: <20261228182723.664809-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

RFC 9669 defines shifts by register as dst <<= (src & mask), dst >>=
(src & mask) and the arithmetic variant, with a mask of 0x3F for
64-bit and 0x1F for 32-bit operations (Section 4.1). The interpreter
implements that. The x86-64 JIT gets it from the hardware, which
masks the count, and so does arm64 for word shifts, so both conform
without extra work.

The shifts by register of the powerpc64 JIT do not conform. The
32-bit forms emit slw, srw and sraw, whose count is taken from the
low six bits of the second operand, so a count of 32..63 clears the
destination (or fills it with the sign for sraw) instead of
shifting by the count masked with 31. The 64-bit forms emit sld,
srd and srad, whose count is taken from the low seven bits, so a
count of 64..127 does the same instead of masking with 63.

This mirrors commit 4d8c247f1a21 ("bpf, s390: Mask the count of
32-bit shifts by register"), except that there only the 32-bit
forms differed; here both widths do, because the Power ISA
shift-count fields are wider than the operand.

The impact is a silent semantic divergence, not a memory-safety
violation: the verifier widens the result of a shift by register to
the full range, so the JIT value stays inside the tracked range and
bounds checks still hold. Logic that relies on the shift result
(hashing, bucketing, indexing) silently computes a different value,
e.g.

  r1 = 32
  r7 = 1
  w7 <<= w1
  r7 &= 1
  r7 *= 8
  ... r6 = map_lookup(...); r6 += r7; *(u64 *)r6 = 1;

stores into the second half of the map value under the interpreter
and the x86-64 JIT, but into the first half under the powerpc64 JIT.
The verifier accepts the program in all three cases.

Mask the count with the operand width before the shift: rlwinm for
the 32-bit forms (& 31) and rldicl for the 64-bit forms (& 63),
emitted into a temporary so the source register is preserved.
Shifts by immediate are unaffected.

Only arch/powerpc/net/bpf_jit_comp64.c is covered here.
arch/powerpc/net/bpf_jit_comp32.c appears to carry the same defect in
its 32-bit forms, so it needs a follow-up patch.

This bug was found and fixed with the assistance of AI coding tools.
It was located by differential testing of the JIT against the eBPF
interpreter after observing that the sibling s390x fix had no
powerpc counterpart. Verified before and after on a pseries POWER9
guest under qemu-system-ppc64 with CONFIG_BPF_JIT_ALWAYS_ON
disabled: the reproducer returns JIT=0/INTERP=1 before and
JIT=1/INTERP=1 after, over three boots each; x86-64 was checked as a
conforming reference (JIT=1/INTERP=1).

Fixes: 156d0e290e96 ("powerpc/ebpf/jit: Implement JIT compiler for extended BPF")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>

---
 arch/powerpc/net/bpf_jit_comp64.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp64.c b/arch/powerpc/net/bpf_jit_comp64.c
index 63606a123275..d56dfc7d5dfb 100644
--- a/arch/powerpc/net/bpf_jit_comp64.c
+++ b/arch/powerpc/net/bpf_jit_comp64.c
@@ -1094,15 +1094,27 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_XORIS(dst_reg, dst_reg, IMM_H(imm)));
 			}
 			goto bpf_alu32_trunc;
+		/*
+		 * The eBPF ISA defines shifts by register as dst <<= (src & 31)
+		 * for 32-bit and dst <<= (src & 63) for 64-bit (RFC 9669,
+		 * Section 4.1), which the interpreter implements. The Power ISA
+		 * word shifts (slw/srw/sraw) take a 6-bit count and doubleword
+		 * shifts (sld/srd/srad) a 7-bit count, so a count beyond the
+		 * operand width zeroes the result (or fills it with the sign for
+		 * sraw/srad) instead of shifting by the count masked with the
+		 * width. Mask the count into a temporary first.
+		 */
 		case BPF_ALU | BPF_LSH | BPF_X: /* (u32) dst <<= (u32) src */
 			/* slw clears top 32 bits */
-			EMIT(PPC_RAW_SLW(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(tmp1_reg, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SLW(dst_reg, dst_reg, tmp1_reg));
 			/* skip zero extension move, but set address map. */
 			if (insn_is_zext(&insn[i + 1]))
 				addrs[++i] = ctx->idx * 4;
 			break;
 		case BPF_ALU64 | BPF_LSH | BPF_X: /* dst <<= src; */
-			EMIT(PPC_RAW_SLD(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLDICL(tmp1_reg, src_reg, 0, 58));
+			EMIT(PPC_RAW_SLD(dst_reg, dst_reg, tmp1_reg));
 			break;
 		case BPF_ALU | BPF_LSH | BPF_K: /* (u32) dst <<== (u32) imm */
 			/* with imm 0, we still need to clear top 32 bits */
@@ -1115,12 +1127,14 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				EMIT(PPC_RAW_SLDI(dst_reg, dst_reg, imm));
 			break;
 		case BPF_ALU | BPF_RSH | BPF_X: /* (u32) dst >>= (u32) src */
-			EMIT(PPC_RAW_SRW(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(tmp1_reg, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRW(dst_reg, dst_reg, tmp1_reg));
 			if (insn_is_zext(&insn[i + 1]))
 				addrs[++i] = ctx->idx * 4;
 			break;
 		case BPF_ALU64 | BPF_RSH | BPF_X: /* dst >>= src */
-			EMIT(PPC_RAW_SRD(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLDICL(tmp1_reg, src_reg, 0, 58));
+			EMIT(PPC_RAW_SRD(dst_reg, dst_reg, tmp1_reg));
 			break;
 		case BPF_ALU | BPF_RSH | BPF_K: /* (u32) dst >>= (u32) imm */
 			EMIT(PPC_RAW_SRWI(dst_reg, dst_reg, imm));
@@ -1132,10 +1146,12 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				EMIT(PPC_RAW_SRDI(dst_reg, dst_reg, imm));
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_X: /* (s32) dst >>= src */
-			EMIT(PPC_RAW_SRAW(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(tmp1_reg, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRAW(dst_reg, dst_reg, tmp1_reg));
 			goto bpf_alu32_trunc;
 		case BPF_ALU64 | BPF_ARSH | BPF_X: /* (s64) dst >>= src */
-			EMIT(PPC_RAW_SRAD(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLDICL(tmp1_reg, src_reg, 0, 58));
+			EMIT(PPC_RAW_SRAD(dst_reg, dst_reg, tmp1_reg));
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_K: /* (s32) dst >>= imm */
 			EMIT(PPC_RAW_SRAWI(dst_reg, dst_reg, imm));
-- 
2.34.1


