Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7870606A325
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DvP6bMTz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf6Qt0L9Lz3f5G;
	Wed, 02 Dec 2026 03:53:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796144005;
	cv=none; b=dSBfzPMMLAz0tnDB6kglb6CGwdXP3cFSqox+4abWZKxEp0s5Qk1f0gwJ81uaBb5VhcU9YBVu8ezaUmSDuTnRb5mi0rcB6GZoM0YbkjW9f84l3VrruvmsCb+JBaICLFyp+9QfxplfdyzY8xcBtikwd//EM/nXdfrItOaJ6NY8lQI+LSo8bdiWmBMYKkcWJjIxf4pD63/0pjZGr23e/t5Fbc4bfP+/lGUjzpzDEW095bEefGV434XvQ5NPkqKrzdCvhntWICiEtC9D+3AM3/TATw2kCdFCVYjiOg/bpqXipu+VdMTLjXS/12IYO9qFx0SqPlUbm+wX05VWPM++tp6YtA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796144005; c=relaxed/relaxed;
	bh=NgogK2S1K+rejOL14bWdtQ+n0zVV/tvTZrEWygMYVlI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NcYkuu4VuixS5bWaxuO7ZDv2j5LmbzC8ea8YlqsrGAqTmYQaZuNuDoaA67JrhaYAdXn/59dhffF2FIvle8abTVUmS4z8aUqpGOgUOB8rEQ0Oh1ASsr4L1GZiBjugADBGs8Mu3fYjmDnH46XlLiwzwbSqH4BRCV6KPLWe9N6GwJGkeQ6Dh7hruJRGBpp/0hRLbfCY1W4C+xL3NQUjHfQzsRig7Tk42atHp7deBsAg2Ot1Ky4TjoVTBmvInlg7KzTVVfTROPK0/zwIXBcfD+8HS98Ad4CtSbGWu1i/fE0u69Qz14CDJxW/c/7dKRAtoTCeV88UXN0/OT3F55NCy4NbyA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de; dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DvP6bMTz; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org) smtp.mailfrom=lukasstockner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DvP6bMTz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lukasstockner.de (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com [IPv6:2a00:1450:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf6Qq5F5jz3f1c
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:53:23 +1100 (AEDT)
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso10744958f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796144000; x=1796748800; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NgogK2S1K+rejOL14bWdtQ+n0zVV/tvTZrEWygMYVlI=;
        b=DvP6bMTzJhb3CGMCXP+Ek9ZnYsMin8Z6iwc575PoLe9hYT5i3I45/PKTtmYKhfK1k1
         Lmh0KKNJaF5Y7eGdKh7iR8Tu6ngEVVnZztqCY1Mlge+qyTrcYC0hp9KvzXg6rFp0BdSo
         j53g1O677RR6AAmg8yF4T9qGOSqYa8TaQMvG8I197weT7M73/cSi3v8ekRFkbL2DUH+X
         Oxf11vo5lU9ymLXq1WXvfQrQCFlfY+w2s/j5tV7sp1JetJVkahrCWXKINqA9TNHREHtH
         io+pHT2TeEiAbVRiYlRBHzRBQjdgueq0/fwZ1djmIajpL1xIHRk3xJDGKpK9E8wrxorR
         5iGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144000; x=1796748800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NgogK2S1K+rejOL14bWdtQ+n0zVV/tvTZrEWygMYVlI=;
        b=FpKDhF4n/JpDFn2OksBuP76TWqfaQcuVp/P5nCblsLDWTZ23GkMKGVwXOr85LaoSwo
         Gjl2TvajHhvcyrGAVhRG4R2RTOxF1EzHUcOiQiig72ul6FLZrBPe1S8G1vbabYIrVt1f
         XOM7fUV3JkzUBiqNQ5raWja7IZhfCgqq5CmziNmtKYlHGB9RSJnPygi3ynnxPyWJTrwx
         Bt82CCI5a0W4OWwe4kpp9UNzecmO3qKLiphuCTTh4wfUAK4dso/Jagg9sUGG/CjdPZLS
         /Uyz19YGkfXis2YEnJ/ImmUFca+QaoZNVd/4Ld3ySmzanSynDMVNeYZeDgFlcNqQoAUd
         NCYQ==
X-Forwarded-Encrypted: i=1; AL+hErEaIEPGlGA/h9tnbTvYtEv0XVnj8DuyZrE9KA5gXuFaEhxqky3HqrH2CVH+kI0xv6eLH4XdmbyM4bgZaHM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8nvR+kD0+eVTC/UVsf1Mlq1yPdeC2C7iQjo+nKH13j8MaJh38W
	saAtIWQ6o43O8ZGvvvQduT61Uhm8LKGngwucGeMzAEc6Zeg785M+BMpsZ5Mo2MNyz38=
X-Gm-Gg: AZFdTZemA9O4JWAsY50ulNKqH90u+3iU5Fd4VpKWRNlI0b0ohqQIN8w/59BS7EIwivF
	gG+kgiMozhYSLnFCoGUyZuIsiv5GnG3PGCidamB+KPopDOflKlf/EQYPb8+FeFn0gP7yfJyzBcm
	1J6Z/nikwqpWmB+x2PflKnUug+9LPtUsubvHlILjGquulhPIfuriHcCOXN15Jf/GoHdCdhlSY3V
	Ia1b/S9oHO6nY2UKEu+3yrVgEFIDhb89uaAaPsVqGDDAn+eCgHl7IC3TvVRYl1E20Nf7029WeFf
	/aZYYzUTimY6KLBR25NDwhM1xGOqieUmGPTHkowxX4uFrEwjr22nj4TBDvnlSRdRCaRZdHgNgFI
	xEHvm7rhDzPT9eWLU/DNMa+7EcREKm01E+UVgIglac64roNucMw2r5mik9fqJGNqij0owYk8oOw
	EqpWCASTfz7N+ZYxr1aznvmOZHbdlBH0srj1gqKPy4/VnNYZqjAAc5BfxWiVDAY4vB3KH1mkkaw
	MA0N2f1kWYSpp5/8C7WbX5E5wclS8GbNHmXpCBgiw/+1L2fxLlgLaOGhxkAKagPvVuwiDhqscho
	Cw97yTl5KEi3U84A9dpU2j+hHFJd1fk7+yZZhz/08LzLuGFU1oQrSo741acvB9N0W/6jVxFCDjk
	KkXTGJT8wi0n+1k5NelZn
X-Received: by 2002:a05:6000:4009:b0:4ab:7c3:101 with SMTP id ffacd0b85a97d-4abb514617emr75850575f8f.22.1796144000294;
        Tue, 01 Dec 2026 08:53:20 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:19 -0800 (PST)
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
Subject: [PATCH v2 6/7] powerpc32/bpf: use src2_reg for all ALU operations
Date: Tue,  1 Dec 2026 17:53:12 +0100
Message-ID: <20261201165313.413960-7-lukas@lukasstockner.de>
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

ALU operations in the PPC32 eBPF JIT are supposed to use src2_reg, not
dst_reg, as the second source operand in order to work correctly when
a MOV was folded into them.

However, a few operations don't correctly do this yet, so fix them.

Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 32 ++++++++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 2c3d94c94ed7..83457b21d0a8 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -495,7 +495,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			} else if (imm > 0 && is_power_of_2(imm)) {
 				imm = ilog2(imm);
 				EMIT(PPC_RAW_RLWINM(dst_reg_h, src2_reg_h, imm, 0, 31 - imm));
-				EMIT(PPC_RAW_RLWIMI(dst_reg_h, dst_reg, imm, 32 - imm, 31));
+				EMIT(PPC_RAW_RLWIMI(dst_reg_h, src2_reg, imm, 32 - imm, 31));
 				EMIT(PPC_RAW_SLWI(dst_reg, src2_reg, imm));
 			} else {
 				bpf_set_seen_register(ctx, tmp_reg);
@@ -603,6 +603,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				EMIT(PPC_RAW_SUBFZE(dst_reg_h, src2_reg_h));
 				imm = -imm;
 				src2_reg = dst_reg;
+				src2_reg_h = dst_reg_h;
 			}
 			if (imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
@@ -635,6 +636,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_AND | BPF_K: /* dst = dst & imm */
 			if (imm >= 0)
 				EMIT(PPC_RAW_LI(dst_reg_h, 0));
+			else if (dst_reg_h != src2_reg_h)
+				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			fallthrough;
 		case BPF_ALU | BPF_AND | BPF_K: /* (u32) dst = dst & imm */
 			if (!IMM_H(imm)) {
@@ -660,6 +663,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			/* Sign-extended */
 			if (imm < 0)
 				EMIT(PPC_RAW_LI(dst_reg_h, -1));
+			else if (dst_reg_h != src2_reg_h)
+				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			fallthrough;
 		case BPF_ALU | BPF_OR | BPF_K:/* dst = (u32) dst | (u32) imm */
 			if (IMM_L(imm)) {
@@ -668,6 +673,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			if (IMM_H(imm))
 				EMIT(PPC_RAW_ORIS(dst_reg, src2_reg, IMM_H(imm)));
+			else if (dst_reg != src2_reg)
+				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 			break;
 		case BPF_ALU64 | BPF_XOR | BPF_X: /* dst ^= src */
 			if (dst_reg == src_reg) {
@@ -687,6 +694,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_XOR | BPF_K: /* dst ^= imm */
 			if (imm < 0)
 				EMIT(PPC_RAW_NOR(dst_reg_h, src2_reg_h, src2_reg_h));
+			else if (dst_reg_h != src2_reg_h)
+				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			fallthrough;
 		case BPF_ALU | BPF_XOR | BPF_K: /* (u32) dst ^= (u32) imm */
 			if (IMM_L(imm)) {
@@ -695,6 +704,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			if (IMM_H(imm))
 				EMIT(PPC_RAW_XORIS(dst_reg, src2_reg, IMM_H(imm)));
+			else if (dst_reg != src2_reg)
+				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 			break;
 		case BPF_ALU | BPF_LSH | BPF_X: /* (u32) dst <<= (u32) src */
 			EMIT(PPC_RAW_SLW(dst_reg, src2_reg, src_reg));
@@ -720,7 +731,10 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			if (imm < 0)
 				return -EINVAL;
 			if (!imm) {
-				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
+				if (dst_reg != src2_reg)
+					EMIT(PPC_RAW_MR(dst_reg, src2_reg));
+				if (dst_reg_h != src2_reg_h)
+					EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			} else if (imm < 32) {
 				EMIT(PPC_RAW_RLWINM(dst_reg_h, src2_reg_h, imm, 0, 31 - imm));
 				EMIT(PPC_RAW_RLWIMI(dst_reg_h, src2_reg, imm, 32 - imm, 31));
@@ -742,7 +756,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
 			EMIT(PPC_RAW_ADDI(tmp_reg, src_reg, 32));
 			EMIT(PPC_RAW_SLW(_R0, src2_reg_h, _R0));
-			EMIT(PPC_RAW_SRW(tmp_reg, dst_reg_h, tmp_reg));
+			EMIT(PPC_RAW_SRW(tmp_reg, src2_reg_h, tmp_reg));
 			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
 			EMIT(PPC_RAW_SRW(dst_reg_h, src2_reg_h, src_reg));
 			EMIT(PPC_RAW_OR(dst_reg, dst_reg, tmp_reg));
@@ -834,8 +848,11 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			break;
 		case BPF_ALU | BPF_MOV | BPF_X: /* (u32) dst = src */
 			/* special mov32 for zext */
-			if (imm == 1)
+			if (imm == 1) {
+				if (dst_reg != src2_reg)
+					EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				EMIT(PPC_RAW_LI(dst_reg_h, 0));
+			}
 			else if (off == 8)
 				EMIT(PPC_RAW_EXTSB(dst_reg, src_reg));
 			else if (off == 16)
@@ -858,6 +875,9 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_END | BPF_FROM_LE:
 			switch (imm) {
 			case 16:
+				/* Copy lower half if needed. */
+				if (dst_reg != src2_reg)
+					EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				/* Copy 16 bits to upper part */
 				EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg, 16, 0, 15));
 				/* Rotate 8 bits right & mask */
@@ -901,7 +921,9 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				break;
 			case 32:
 			case 64:
-				/* nop */
+				/* nop, just move if needed */
+				if (dst_reg != src2_reg)
+					EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				break;
 			}
 			break;
-- 
2.56.0


