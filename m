Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C08606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/lzbBqK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrJm3B8vz30Vb;
	Tue, 29 Dec 2026 09:16:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496168;
	cv=none; b=TX8kcIFUEowSMpG2oUjMuo9mSBIHCcxwwucCd5AoYObyULGJdnLd/Tuxj8L98uBWbn7hr+NiA2LukSHIw58xBzUnumfoqQl7mZUJmd1fpdmw778r8vyZdT5MKvtiJWeXQQsLzw/JmeaUYUMPh+dJfLMRrOqBkORWNV9/8FK6kyk5vGPlfFispwHhPnOxq/bmVNO0ZFtp1/F0Qia9JQ8bFruL8HaaJuwWJuPxhWw+JjE6Hp8w/nslWfTMvzPQHvZ0VRLPFBJLbYWF6vEUqMfmZ9K5Yj/rSZkD7AcseQJFv5kwVsnhkiPgaRi6jPleRY/ZKJsfMt1Wz4iG7Gx0bcaBtA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496168; c=relaxed/relaxed;
	bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=B3sCNskMmHWWsqy3FLmRtl9dcl9tsKZWD1ewQVIeJgSq754N2kNrI2TxAWSAgej4052FyoNaIvKJAUvPTFDia1KKpV75IXegOnkn1U+1fkIC6wt9+Zp/GlwksjGH2D3rPyfUiC6YsFE4YJPNVFtIMqDnzEeDkj6LoJpIptuSei/RZrwTbadIt3yRN0f/J1Ip8apjPifxzQgRngCQEktff2ep4Ec5WbFcx/Gp8cnkS80NEqEl01M0m3P8dxbP2+p2lv98mZhZcgnuq9PZ1tr4evrrMRtdqLwjZhj7Sd6GDiZja8lnsVWNbySgYkEpjLpTy8C43a8j8oUUG6GFKDatdw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/lzbBqK; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/lzbBqK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com [IPv6:2a00:1450:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrJk5j17z2ySN
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:16:06 +1100 (AEDT)
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c599178442fso838546566b.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 14:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496164; x=1799100964; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=g/lzbBqKsguWXMWwZ+gH4uiskO7P6il8fVNmYGodnDN4ELBi84HoiE2TgvTSPUUCKt
         YiE+n8g5Wrg8Kdujhhp+5fCLvi077nEMxW25DPvZ6o1K29qF+q8tRzVPF6zcnCY3bXmd
         vRypeeh65bzT7qsHiCjywOg8YG+TNSDZPLgeDTW44dsiSm+D5FzqgSAj3RYTZZ9C2MAb
         avFE56fX0LKzLTERAhfXB0CyWqZ1QcIBeJ3r/CgouznyPEDQzlWoTFLCW5nHM2dun6ib
         G01JGNSnvfpLaxv4G2M8r6JjbDijmHQq0uJ5pTcwkLdkzOyGM4/ruGK/OLzEi+Uvkkv2
         SqqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496164; x=1799100964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=TwCQsIqAubRdSprvuDEjlmGeDtUvDOdSbKSb10u2e8DsTlPBO4GqMnvaR59fSiJsOP
         nrZ/27IT+BEWmpz8SPP/AhxUVJYSeo80UIikPbkCQN4sc18BCForaUsB7YX3tWtgzJoB
         jbeuDb6P40ZSslB/pSaRMi4dQPwOuUwn+akzjm2fzMM8D1XUOZz8ojt3nqrDwnmi5Zj5
         SK2ulugTa47fOlVsD6rTPUSEyg13uk7Cdg23i6d5gjLLD4/fr84+kLtLvyGb1JO6T68u
         NqxDa+JMiVM/T6agZaxK3AMHt4mQnyJkjexJoz2twGXlFaaQrJVnYWK8gmJISDVGPNqx
         gUSg==
X-Gm-Message-State: AB4q+uEzDfeUAkErbT7PDIGkrFqiBoWUGo2lKCVNZhgwmnVJcMzuZYdy
	u0cGGd83YV9TnhY6qQu6UgwfLNdgidLbbjSpALVmdCK9qDQzdOBgdKvV
X-Gm-Gg: AZFdTZeUefRwOHHxg5PRGS3ZdAskZjOelcZk9mAikt2x59dmhffzkFiKklHGkO+r1wT
	Ogcja+fMd7EyX3LxWWLA6fETgtTkgPKwkVOicpXt4WFdPvTZeQ12ypAUuD0NYVslTer0cf0Qj8p
	S4P8iENkcnUq95xPURuuMhSXwGSEHQBujI7Tlk+j1OpWZa22qUJqToPAbX0Trr00A9Du1ZeZCm6
	qU/NJHDLA+DYvfP0kBpXH1NPKDfjjpryp6ARWww380x7vSaohqOPdCUBYJyVX2piY+gon4/ls0N
	JBRDL89sxUqz/hwFtvcElLdhZQ0UjMNrb1BkUxADFadWJgFTYR3r/vSqpoenDT4u8r//GBt7/mT
	GVta31UDti/+VPBERQOJcMFDqlIChGTKbRKPiSs6zVVl9rKRe3ZJNXhFMf0cdjVul4OkcVJ69ji
	b/lSzJygbXcimAiyOlnzex12fYOSXuouJG+XhbhjKmQPNMoF4mXBlDxvUSDHnZvYeKHzDgnnC17
	L7hMvwDkRiBNl1Ji5xbpw5RVERTe3PNxCnBgYhHgzKsyDxyuERAg3KVD/G2q5iHtEdS22zqiGFo
	52ighKd/l79H6GKa76InPqIElm8xyrCzVhYRr5nrPu5bDRVif6rQcAo5ED+FvCyDQQzO79iqyfr
	TgBxaaQGUBhmwnzq5VI09dwBpX8UTlNOGI2u4mXV9IT+F11ANSi+Gk7wtlxbCY4paI3KoTI9Qhu
	lMixEjYQsgoWQ1KUncNa1bIOp/ME4PMUcctI2Sio9x
X-Received: by 2002:a17:907:60ce:b0:c55:8ac5:91d with SMTP id a640c23a62f3a-c59ea80397emr1212394666b.15.1798496163504;
        Mon, 28 Dec 2026 14:16:03 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm796130966b.80.2026.12.28.14.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:16:03 -0800 (PST)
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
Subject: [PATCH bpf 2/2] bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32
Date: Tue, 29 Dec 2026 01:15:47 +0300
Message-Id: <20261228221547.711994-3-utkuerol71@gmail.com>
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


