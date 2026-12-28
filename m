Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE41606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TP+Pp/s5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jysYZ6TYvz3bhY;
	Tue, 29 Dec 2026 10:12:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798499538;
	cv=none; b=EbO6Daq/6ntYPrqMTc259wOtR6eNcqx4E1dbEfnwcNqAu6orgIKooUqdjqmxVBLBNU/03107wnoUXCJH4/894D5Pk399jrXknt/0eQchJWK2feaGqjlJQbc0rAA6a4Ep30o1q7lLAO0BiU5/xLPYdOoyCI9FCycNGdZDC7uRnNZspW62SGpdjVscQeEvthcuDToQH2JB9Y7jPkGShTacVkCijXTPjRUmqfeWbf0D7ogK6zbJdCpPC5SgkaoCUs0Z5CtVijt3BwiOju4IYw9T90Icg/v3CrHIhbW8nwdibtgtuJjt9ABw65fZ4hUFuhDrIIbnvRgUaOVwqZvPbPtjYw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798499538; c=relaxed/relaxed;
	bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=P8mlfax7XKwsL5rF/Y6h+2N6KIQBOO6wBye3kpdutFD715WqEPPsQ5qpqr818gKz5dYqs3welfyeqPbKUx+qux/DJTer240OZ1UWX/hzvl6EuFwdOYL6+yNa1JqaAkLtvc/lW0DTCFXQ2wZw/lT7r+41q1wwoMk0kU+1x6AG+nOs0Rqgy8HcRoM3stN1b3/xYDg1QPpFXTDm7vvoYj78QjQ3jl9kCdF6B1jaqN/nQbVpStIi+QbRSS1hEkcW/PmsBjxumVEYFibLOTX5rVQx4kkUONSnT4H69hE1HR8hkR8D1hHuHSWDOUM8WLWSXPbnOlmc9jBrZ99lD/9LFLFlmQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TP+Pp/s5; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TP+Pp/s5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com [IPv6:2a00:1450:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jysYZ0FXDz30gY
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 10:12:17 +1100 (AEDT)
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c521de65d01so776420466b.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 15:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499535; x=1799104335; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=TP+Pp/s5AeXTVjJ7nXdC01tmr95zyFTdga4sC4RumUFR4x6OarGIzlmUJMDyRRow70
         d/iXjfz9vZ9bLUrrVYD7WkobePg/WtVXjeTt6PXi2Hp2at/jGvhWU1yH+WvN2wOLIwHb
         ZSSNayAuP6RTd0fLupwL0MHKYX12I3qx0ky26ZNEhFRCufKXh2dnXDPC6tO2pEhg3bXR
         BS/1H0CxDRW4X96STA/ZVl4oHnl9QJUCrI8nmMnXRdxiRFi+1GpMDmZQf0QPenFNUfse
         J8Aay9EBMx+iYVtsJKXgrt/BsPzjHGCtJqAFP1b2Sn2WEbvPATkwIdsF6zHopMeI+LJJ
         XS3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499535; x=1799104335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=kiA9ndyOX6cjvZ0EVinpTdugK5kW3oaIc4CHmvEnBYPXFRH0QAUZX38nTcBgUxWdkn
         +bs9topynVbd+lv7fxjsVMeHuw72FfhTzXAsm7wZKkogg8Ry5ZECh2pioQIkj0+iyHrp
         I9uhZicefXFx1HMnxUq+UsklKbflAecjhreoKgqBnRGd8yBZshdPQMtbo8j3rnxWyj3Z
         GnIdYLCz2zOdDN5c2olndkyxSZ6X5ksWXQ/E7m6Bis5fgCUiyqTiPNjNLLAK/oSU1gNM
         bvS0lHBP8AxoW2WWQNS7UsCv2wNSi9aptcJR1XJ0hRuiOyKyKHWvMub8cp0S19v/BSnM
         azig==
X-Gm-Message-State: AB4q+uENCXTC3oi036IK24WHzsT1YLmqJO7AJ/+lHt+Jkn3Kf/yIIM/J
	PRz41aWSmHTtLZovXIXEXxHbG1CfyApZzCr4sqoGzw2MmyXsX87jcatn
X-Gm-Gg: AZFdTZcdOZqEcksUzzN6dArhZabQCxhpS3aXIH9P/o1Pwx3QUtH6ydyRRVUzXNRSnjZ
	ZoYTZD46wUlnniukK2ysM3HLgONcL0r/YCH9o0BE5PIJgN/pg+ZhrzHY7n1+tpDipPdf8xDIRmt
	CCcRPkwedrL/Px6XNTfNUf3Yi82WFFAQBdgGRgvLTZa2FRL0tvvUVUSGWdQWufq2LCvrYYrlhpo
	6c7Up7RcU1FlKn+KhLRG2xpwsCanPQ2Cx0yfSnNZBTNIqktO+hLBsw2KB4CFb99PNJEBUC2zz0b
	s4ZSRIcl26y+KWhDpSaW36yofvlA3P2FqIxQb1bVW5mXXpvr1KhG1BR7lf9R02NorLI8JPo//H7
	c0Oj41RqvVQRARm2COA4l5dOMl0/OpiDkE1vrc2mxquoU1M3U3wXI/4aWHEgENQPsSSHwy1wcvH
	DMCo7ra0y+6CmL76jD3qB+LGWewSDi5zAvInmfAEsX1sfcFF/4KJzjxfczEl4uvu1bOeM2sHT51
	2ABqfOft63oqFLWwrqAcKFMBptE09Uf9zXozJ0/UqFb/J27pHWkTG4fxDNeHt1cM2b/xcJYCvVJ
	/hG8v/9+SxIx8nNmV+gtIiiJIifHK23+3TCkfyACcq+UpVT7LmKi9UtkGGzTUajIZ4QXeSTF7An
	RiNorDF/dTYWR9f2MWk1FPdarP/fz8FQXjUclWtbbfY4smgU+pHb+nmxUsfQC0ptNvch5MJnzzK
	hijHU5rOhTRRdHsHTXOEcLkxV9cMM8Nv0rfTjsBJ5LqBrOSC1OUeLbTxdWix7MZg==
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr1357010966b.18.1798499534655;
        Mon, 28 Dec 2026 15:12:14 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a41ce89bfsm248350366b.75.2026.12.28.15.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:12:13 -0800 (PST)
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
Subject: [PATCH bpf v2 2/2] bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32
Date: Tue, 29 Dec 2026 02:11:50 +0300
Message-Id: <20261228231150.734223-3-utkuerol71@gmail.com>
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


