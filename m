Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAAD606A6A3
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 12:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKQNkpjj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyZgN2yFMz2yjm;
	Mon, 28 Dec 2026 23:01:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798459280;
	cv=none; b=Rgwj4kCGWLKJQ1jBRafkDY0NXQvz277JuTO3w0xlCSYnwC8v9ne+iumEYTk2pLdeVDqw0xzgjteBoyLnHjWCk6l2dUE00+zzIji8u2j/hwnFbIji2kUU2TKQp6DtmRilnbz2ORlBA6ejkHo4kkso8nHZzEkXKxallQ96eNAMFDbo3jJ7sHKqDik9an/ROkg4TRO52I+o6DIx6zMuoV6xHQi9l9vCn6f1/omVIhfaXoR69NUFDs9+lcPCVfV3oZ2QxoK2Riu/EKVooNFrzSUTBig1XF8yJn7vUu60Y/e1VJgAmHsrgK1SgRSIvVBg5HTc/iQ82mPvCzusSfIjiiBwpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798459280; c=relaxed/relaxed;
	bh=nbLNyLDw0kJCaKczgR2W+tx1L9qpT9q+IeCsuGnSAyM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IfKpoq6/jaaIkUmlox4TbGKHma5DzqKVoEPN2dvi3lZDvBGl/ni5670g3XBvDgprKmBpOlqm+hJEbyHwoGpGXZzZZ1/oakHaKSlOnzJ8jb0kJVv+rHjbsFHWMbLHTSVt+XQfz1UPAMK5I9SGtaIOk83WOx4P/37ACSYXZYid9RsA3cIrNbBd1dMrmHD07/GhZ3Ni6oi9hm5CAg/tk18A5AFSDu1YySqD5C9utzojcWVrYQIPBW+NGp+jiqlkQu57Kdgm9SHLx4mXMzetIMAUWdPF6NEC43KwlNGDwA4HeC5c/EDWKxq9zVpgfc6DlEhSCnrpcIXGig5OvOzbAKQXSg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKQNkpjj; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKQNkpjj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com [IPv6:2a00:1450:4864:20::32a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyZgL3BtWz2yDs
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 23:01:18 +1100 (AEDT)
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so36711455e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 04:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459275; x=1799064075; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nbLNyLDw0kJCaKczgR2W+tx1L9qpT9q+IeCsuGnSAyM=;
        b=aKQNkpjjt9bjhWZTm2J9DOGpDn+szzqseNArZyqHiUTEOC0kRyWm8Insjm43h354ws
         QfGFMObZ/OixSk41u3JNR2Q4eKxFEYcE7NEDlO2sluJ4SVo13wT4Nmp4c5xMXTIO/F+U
         V6Ac3u1cMXB0M8BpiAoWQLHPKAaxwNLmMeFKtfZmJ1UpR9ZEJdHP5Cf9XZrVBUv297X1
         t+71qsSQqzzMwn7LO6TL2zWgtkrbXaRBzQO3w1f1lxJ5g0UcVD8x+4hsAW/6+YxH01KV
         JUlTqVwrabCnNfRD/RNbRkwciZ9uPAG5+qznI2i50N3gLFYalpuJ8dKHfVFZ3+QA3kpi
         ceiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459275; x=1799064075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nbLNyLDw0kJCaKczgR2W+tx1L9qpT9q+IeCsuGnSAyM=;
        b=fy9uwIlRX+OhPn/TvnnMwC7ftKCIQyVREF18BKSzq7+P7xSAu6DD+bSw/7Bf6d4aZ/
         wSfH0AfwxoXnUwYK9BZwAHycz7bsOWJh7W7766U5SwI70CM7xuUMkdArEgjL6n4OforJ
         JbO5+Fqns2WPnPiPEDwaf2IjT6qRnfQKwU6wu2rDKiyoG4LY5wS4bNgs44zgQRkU60rP
         y+WgMsd4hK+ubiajrE7lVKHP5/RIqV7oFOwmXfLmDo7XjsYXCh16/KDNQCahyPgDOguU
         CXlg2mQlaaulqn16yzOX+rCZxYrvCs407Mf6VwkGv2IdCp9MO+exTPysaFxdYpz+4Qb3
         +TTw==
X-Forwarded-Encrypted: i=1; AL+hErGuJPRF7cobCHLyqr1rcDM0BmS9FrE8InAE0Og9SVtwkx01BtJ8FvpEWYDGagBgKaiF3qCU7XV2Mx7JgaI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHdnSeO09em1QfNWg2YByPI4wNaIdxjROjA+VcW1GYffqpyzqq+
	BGKEUOVgEpza9Qf3olHxs0PzjLDPMo9yo77HHdzj+uSQzhU6PHCXrABy
X-Gm-Gg: AZFdTZebW3iokH53iG7JGyY4YucZoM47tKjjX7E243NJpoJMxUUY2ZabrBlE36jBhoF
	rYp2RoLnhsk9/99m7vJkFUHUpSM9HbodDOsLpBiHMXpmWA8Bc0ymE2a5GATRbnXzZsNkJY7GeEG
	KtyI/dRjS4YOlzLTqhV9iM1YgsxKdmffSp9b+lEwI8DxPQeVFcsSwPgdtbVaWc9fxpH4GVQMviM
	cOGA4Sa3/jiifbqNdMow3jteUo0yCAKemX1LMlzW/IgznJ+mhvaWk05543CfJDdyBtGiZrperS5
	TPr9WsdhscS4o8gXjxZvJOAOw5upYfzBoiuFIpfIQD57MreVEj8erGmhdsHtqb0g4lTDFezm7fI
	H5c6MhYij1cpb/F22ZT9OdMHyVJOaQsLW3XP41qDJvxwvrR4LBsK5EGH3UnWK5nTCpc4Lu5jmwp
	IjVoDfpOJAI/2JK+4vTCvtv/yCV45757MIf/akoaWEOUhqhoBINdsAbMCQ4mx+MmnGAcTW5z12R
	z9Gu1/CjLsTKByZomvG2kGmclMATrsjMnVoGdLXkNmLS07pcO3Pob58DrJ9DGj380oqLPQ7wdOm
	chm6nL9JHNMax1Yjns0miisTdEJPbW5RL27U+s7h5BFVIZW2PrXHGknOOlAJ1kodUxMj2R1xUlO
	xZwpcJ71lz2Dp4Zful5yxKQXjT499ao5rmfhJy17s4pTu32zAT/kOSQjPLa1G5cs/pYmH/RzHd4
	mmvLdqKkFvBkeNHmhBGZ+/OizxwPYG0s5hfOlw4ArhIdX66o+uPCgEZ5vTTyiX19iNdh7X2R9JB
	fxwuCOvzW1kyHi+aCFmJ2qW
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr313138545e9.27.1798459274531;
        Mon, 28 Dec 2026 04:01:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:14 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] powerpc32/bpf: Fix division and modulo by an immediate power of two
Date: Mon, 28 Dec 2026 13:01:08 +0100
Message-ID: <20261228120110.57898-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
References: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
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

The JIT replaces a division by a power of two with a shift, but some
results are wrong:

The unsigned 64-bit division uses an arithmetic shift, which is wrong
when the highest bit of the dividend is set.

The unsigned 64-bit division and modulo use the absolute value of a
negative immediate. But the immediate is sign extended to 64 bits, so as
an unsigned number it is very large. Return -EOPNOTSUPP for it, as for
the other 64-bit divisions that the JIT does not support.

The signed divisions round down and not towards zero, and the 32-bit one
does not work with INT_MIN. On Linux 7.3.10, this makes one test of
test_bpf fail on e500v2:

test_bpf: #876 ALU32_SDIV_K: all immediate value magnitudes jited:1 ret 0 != 1 (0x0 != 0x1)FAIL (1 times)

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 60 +++++++++++++++++++------------
 1 file changed, 37 insertions(+), 23 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 8b842642c05d..bac2bf1d4303 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -344,6 +344,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		u32 save_reg, ret_reg;
 		s16 off = insn[i].off;
 		s32 imm = insn[i].imm;
+		/* abs(INT_MIN) does not fit into an int */
+		u32 abs_imm = imm < 0 ? -(u32)imm : imm;
 		bool func_addr_fixed;
 		u64 func_addr;
 		u32 true_cond;
@@ -511,11 +513,11 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				return -EINVAL;
 			if (imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
-			} else if (is_power_of_2((u32)imm)) {
-				if (off)
-					EMIT(PPC_RAW_SRAWI(dst_reg, src2_reg, ilog2(imm)));
-				else
-					EMIT(PPC_RAW_SRWI(dst_reg, src2_reg, ilog2(imm)));
+			} else if (off && imm > 0 && is_power_of_2(imm)) {
+				EMIT(PPC_RAW_SRAWI(dst_reg, src2_reg, ilog2(imm)));
+				EMIT(PPC_RAW_ADDZE(dst_reg, dst_reg));
+			} else if (!off && is_power_of_2((u32)imm)) {
+				EMIT(PPC_RAW_SRWI(dst_reg, src2_reg, ilog2((u32)imm)));
 			} else {
 				PPC_LI32(_R0, imm);
 				if (off)
@@ -552,46 +554,58 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_MOD | BPF_K: /* dst %= imm */
 			if (!imm)
 				return -EINVAL;
-			if (imm < 0)
-				imm = -imm;
-			if (!is_power_of_2(imm))
+			/* Without a sign, a negative imm is a large number */
+			if (!is_power_of_2(abs_imm) || (!off && imm < 0))
 				return -EOPNOTSUPP;
-			if (imm == 1) {
+			if (abs_imm == 1) {
 				EMIT(PPC_RAW_LI(dst_reg, 0));
 				EMIT(PPC_RAW_LI(dst_reg_h, 0));
 			} else if (off) {
 				EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, 31));
 				EMIT(PPC_RAW_XOR(dst_reg, src2_reg, dst_reg_h));
 				EMIT(PPC_RAW_SUBFC(dst_reg, dst_reg_h, dst_reg));
-				EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 0, 32 - ilog2(imm), 31));
+				EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 0, 32 - ilog2(abs_imm), 31));
 				EMIT(PPC_RAW_XOR(dst_reg, dst_reg, dst_reg_h));
 				EMIT(PPC_RAW_SUBFC(dst_reg, dst_reg_h, dst_reg));
 				EMIT(PPC_RAW_SUBFE(dst_reg_h, dst_reg_h, dst_reg_h));
 			} else {
-				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 0, 32 - ilog2(imm), 31));
+				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 0, 32 - ilog2(abs_imm), 31));
 				EMIT(PPC_RAW_LI(dst_reg_h, 0));
 			}
 			break;
 		case BPF_ALU64 | BPF_DIV | BPF_K: /* dst /= imm */
 			if (!imm)
 				return -EINVAL;
-			if (!is_power_of_2(abs(imm)))
+			/* Without a sign, a negative imm is a large number */
+			if (!is_power_of_2(abs_imm) || (!off && imm < 0))
 				return -EOPNOTSUPP;
 
-			if (imm < 0) {
-				EMIT(PPC_RAW_SUBFIC(dst_reg, src2_reg, 0));
-				EMIT(PPC_RAW_SUBFZE(dst_reg_h, src2_reg_h));
-				imm = -imm;
-				src2_reg = dst_reg;
-			}
-			if (imm == 1) {
+			if (abs_imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			} else {
-				imm = ilog2(imm);
-				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 32 - imm, imm, 31));
-				EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg_h, 32 - imm, 0, imm - 1));
-				EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, imm));
+				int shift = ilog2(abs_imm);
+
+				if (off) {
+					/* A shift rounds down, a division towards zero */
+					EMIT(PPC_RAW_SRAWI(_R0, src2_reg_h, 31));
+					EMIT(PPC_RAW_RLWINM(_R0, _R0, 0, 32 - shift, 31));
+					EMIT(PPC_RAW_ADDC(dst_reg, src2_reg, _R0));
+					EMIT(PPC_RAW_ADDZE(dst_reg_h, src2_reg_h));
+					src2_reg = dst_reg;
+					src2_reg_h = dst_reg_h;
+				}
+				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 32 - shift, shift, 31));
+				EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg_h, 32 - shift, 0,
+						    shift - 1));
+				if (off)
+					EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, shift));
+				else
+					EMIT(PPC_RAW_SRWI(dst_reg_h, src2_reg_h, shift));
+			}
+			if (imm < 0) {
+				EMIT(PPC_RAW_SUBFIC(dst_reg, dst_reg, 0));
+				EMIT(PPC_RAW_SUBFZE(dst_reg_h, dst_reg_h));
 			}
 			break;
 		case BPF_ALU | BPF_NEG: /* (u32) dst = -dst */
-- 
2.54.0 (Apple Git-157)


