Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57761606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 00:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBErtS0T
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jytzN1D0hz3bcP;
	Tue, 29 Dec 2026 11:16:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::529"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798503376;
	cv=none; b=H2yCjPT2cFM3nNZiyH9wLcO0Ei/cD5YEC7A5D7tS1asFb0eTnQ9wjEHdIfDmk0/JSbaO5EDxcFX/gNa4hL1WReFWe1A5v2N/7ITUHgFN3B+wHWEsQ/q6uiHX2XVQsBu9Fpj6rAj3Xv/Ln/ZW4MtomoinWtSRtKqJqrRHq1AY0bpsFhg/VI9fWRbTcVKUDEJFZ5QZAYD1kzje0AXwtMFPYYdKG6YEJjU4OQh9GlfSgv9E5hzaE3yxq32ZiZ+5jKjdacWI+I4Ns589UXjRRqylpBJYkIosUlZ43cIwq6RGExK9Jp8+nPKlbsswvTm5qMqvBUngEqNdBO5wu5hKEpwWvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798503376; c=relaxed/relaxed;
	bh=SMp6VV1uNKG5xjl9UOnn4LpsNf6qK1CuFju8KeNB7kE=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=bJHLMQ3WiviFXxHJreXpZ1tHyzLUP8zOG2Vq5LjA4G6aGCP2clC9ZKw388hSIJ+tgdTe4rID92hK5YyKIleobB/LUhhV6WkA7mp3nzUDmyotaGsdDR04coHdD4L5i7XMgWMg/LbfUZb2nA6s73xeBp8dwk0PhhKUQv5In40uaSi/USmBE8PH0PEbZX1YLjJ4efKLDu10KP5aUjUB6dchfbn6uLdboWnmXe/zFHhzfGM9SIwZSvm9qH7Wi2zl3fJOqfQjuQPmG42sJj1PAyu9juo3oECOOobOWRSFdiLcPY0N0SYNAuShIqfhax+2T6/7vZYiGLLMxUSWD3ZE5BG7AQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBErtS0T; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBErtS0T;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com [IPv6:2a00:1450:4864:20::529])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jytzM2BYmz2yrC
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 11:16:15 +1100 (AEDT)
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso6532489a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 16:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503372; x=1799108172; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMp6VV1uNKG5xjl9UOnn4LpsNf6qK1CuFju8KeNB7kE=;
        b=pBErtS0T00tpO6h2UcRAwEfCNioIsWYtVUuJ+M3/Rt6gQawqtpbyzrresSLUj8cpjl
         PiPrVsLA9FnZBn2JcGjuEgn7HpO2XV0an3ME+sGppPs8G66Ve/j1A+qhrj/VkZWMGQ34
         wzBYJuy/BqDB3i7xM2uLKdKCp+LgdiWi1YTd7Sd4kN/I0rlC9hzdJSOa0Sioy3ZiZ7N0
         BZ9268KIJXChxQkSlMwljKvvpLnExVykSWx04uUOnEj/ByT5TC76vZ26avg7FI9w7XSO
         J5kYlUKTuLnEbfbBFNgqCADt4Jwg0kWitXeIORMEHzWWz0OACZ46OyJ4QJITQzLNt4uM
         aKDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503372; x=1799108172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMp6VV1uNKG5xjl9UOnn4LpsNf6qK1CuFju8KeNB7kE=;
        b=JXVUbpVevjjWspUTqX642KIjXIX6dXRgrxMWJ3pTmMv2zCfMg7sxphR/ae1EP1mDpQ
         X+IjRi+Y5onam/gQjIugVZcOht9bk7M1SFb6QbC92pQYLfbttpuqRPdfyhWzpKwqbXye
         qIi4+nINRx72mdkKN8pUM4wsTl4IgRZ4vcsDoSYjeTNXLO7HK1qp/QQLTAACvkT0NufP
         7+eHgCNdu3u9auulG/xBF3mzS6Tl0zyehNvtIGH6ljccB4mM/ZPyoTiao/Ufh9BaUkjE
         28aYqVvGJ265ARt8mQorJMOD9JUQnI0yIBmzLkxRft0bYoNQ2GpiNauO1kXBHTLjCOZG
         xe/w==
X-Gm-Message-State: AB4q+uEk4gBhG3wK+aNEceZbESsp4VCF8l6tomc9KsJ0F3hrLYTvOq5f
	RwH/OiVKSx9VkQXhXlNO2SU9p0a97zg7jKtLGB6pOzr6FmRvFFntXnDl
X-Gm-Gg: AZFdTZfFjHXG3hfSyGsiJwpkNFUeiKOc4J5MWiQtHttMe00HoUElvz7rYKQ+nfCdI+N
	1/uzJ3Ck/UTxN0AKTnOA/f2+3DtCH0PJci9wmnEv7gdsshwltO4RZtQ8tUdePyjF9QcX1IDTWE1
	8gDcbJW/aBHLX3mV9HdDPMaJ/ylskeDvCykAzHEMr+u9kxlyzhT/paedl8UhCirgZXesDkR3MWZ
	+DuilgSfJdr/+cQrmwXPKCciGgAQBxDHYS5XZFib4l7tAsvBDCAaPBq+M+Fyrtf2tCQdrgFBcvD
	MhpSBXHo7x1kaXgf6H8hqBtA90ysTlfZKSqhofJPuMvcZY37tt15pruPvL3VTKbwOknRpu+HvUA
	l74Phx7QUSVb+ACeB3FukjDSfdW/ZL0yFSSdOt10upsaVYaAhqyVJMfuFJ+3oD4dDJLoFdASh9R
	Qqr6G4wN9038FzII1S1qAHHXWXnJyy0xAeFq60ay5lyqZuentmcuih/GZc959tZG0ahT0wW2xHN
	JT0oPIBIUkrM1dgeAe4HnmLCbzJ3J8LM637I6oSSkqFDtdhApT6UpxUojWgHS0bJFsfqpEsIHny
	IQNUjIUFdXyHBFZJKlrAYFVPHO6lvRNicrPCPPS3fONnLoKCHdeC0oZ0tUnQI/r9QbAFnurfKtx
	9GM0EInQVV7UKTDDHfK1wAjF1PwFooV/Np8XxFWD6E0YxuI2dBvunOk0Nrsf7uievumoxQrbEOZ
	J40uEg/K4vk6mS6yGmq6FcRFz+3zENbfDaJmd41T3L
X-Received: by 2002:a05:6402:1953:b0:6d6:8888:f142 with SMTP id 4fb4d7f45d1cf-6d688983f53mr7000752a12.42.1798503371799;
        Mon, 28 Dec 2026 16:16:11 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm4989121a12.2.2026.12.28.16.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:10 -0800 (PST)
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
	stable@vger.kernel.org,
	Josef Schlehofer <pepe.schlehofer@gmail.com>
Subject: [PATCH bpf v3 2/2] bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32
Date: Tue, 29 Dec 2026 03:15:00 +0300
Message-Id: <20261229001500.742424-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229001500.742424-1-utkuerol71@gmail.com>
References: <20261228230655.733979-1-utkuerol71@gmail.com>
 <20261229001500.742424-1-utkuerol71@gmail.com>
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

RFC 9669 masks the count of a shift by register with 0x1F for 32-bit
operations (Section 4.1), and the interpreter implements that.

The powerpc32 JIT emits a bare slw, srw or sraw for these. They take the
count from the low six bits of the register, so when bit 5 of the count
is set the result is zero (or filled with the sign for sraw) instead of
the value shifted by the count masked with 31. For example, with r1 = 32
and w0 = 1, w0 <<= w1 gives 1 in the interpreter and 0 in the JIT.

Mask the count into r0 before the shift. The source register is
preserved, and r0 is already used as a scratch register by the 64-bit
shifts.

The 64-bit shifts by register are not affected: they are built from word
shifts by count, 32 - count and count + 32, for which the 6-bit count
gives the same result as masking the count with 63.

This was found and fixed with the assistance of an AI coding tool
(Claude Code), as a follow-up to the same problem in the powerpc64 JIT.
Tested under qemu-system-ppc (mac99, G4) with pmac32_defconfig, BPF_JIT=y
and BPF_JIT_ALWAYS_ON=n, comparing the JIT with the interpreter for
LSH/RSH/ARSH by register with 13 counts from 0 to 127 on two values. Over
three boots each, 30 of 78 32-bit cases differed before and none after;
none of the 78 64-bit cases differed before or after.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Cc: stable@vger.kernel.org
Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 86adafddc372..b27e418b3b82 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -666,8 +666,14 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			if (IMM_H(imm))
 				EMIT(PPC_RAW_XORIS(dst_reg, src2_reg, IMM_H(imm)));
 			break;
+		/*
+		 * slw/srw/sraw take a 6-bit count, but the BPF ISA masks the
+		 * count of 32-bit shifts with 31, so mask it first. The 64-bit
+		 * shifts below rely on the 6-bit count and need no masking.
+		 */
 		case BPF_ALU | BPF_LSH | BPF_X: /* (u32) dst <<= (u32) src */
-			EMIT(PPC_RAW_SLW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SLW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_LSH | BPF_X: /* dst <<= src; */
 			bpf_set_seen_register(ctx, tmp_reg);
@@ -704,7 +710,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			break;
 		case BPF_ALU | BPF_RSH | BPF_X: /* (u32) dst >>= (u32) src */
-			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_RSH | BPF_X: /* dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
@@ -742,7 +749,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_X: /* (s32) dst >>= src */
-			EMIT(PPC_RAW_SRAW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRAW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_ARSH | BPF_X: /* (s64) dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
-- 
2.34.1


