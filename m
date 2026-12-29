Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DB2606A335
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 22:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhvIiAtB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzSt24gr6z2yQn;
	Wed, 30 Dec 2026 09:43:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::535"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798584218;
	cv=none; b=cqzTRn3lgoVvQxnpp6WS7A81hUeB0WjJqUtPzEV4eoxhRr3pXkHIgeedMKOMhAQXfEvku5A0K6Z6JsQPxYJiRvgdffvdPNqLSa6INXIerwp506J8aBPcmoWPMMSurLM83Xx/Xn25hR3LjDZVw7EGMVjz0nu9g+x/ET+WrSfBGE6AZVMkvF1HoR3zOOLRZjIg2dW2tyP2tpAEN8oArHN7GUXmz/JyXu/gV2g7S8lGZ1rqPNuJkNOeuxwdhap8miJg8dxXNqTKmIiAF3BxxRmuZQeZ14yJkDBTon28kDHcfJi2G8DxO7NjzCNpPTVWjgCTf1qqRIV/8lZMfFSGoO3VoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798584218; c=relaxed/relaxed;
	bh=FDHBYwBt0sKMCaE+r/fjkZpBR6/bKUrRIx6ua2vHdmY=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=AON7iLTPDdm9Dn3RfghNPycqAwPzlmwc+Z9brmvVXAF3BGZS3u7kNvbGo+vk7VhgViHbODvAMS71d2spBMKDPDn9nCND497KT6s3AJIVspQ7hL1iuJxDmNWwxyh9HNTrwJVvOIdt7xLkAkmvjh+O5GbaMih+go8MUgvkzN1rCHA3XoT6OSvwDWqQN6xW3eJjbKJapHgcjVLLVKtF61R5JRhOrbOhs43oPuAo/dZD9Ql1VPAxWcT5xbt+sne7Uck78Ny2JlGT9qjuczX0tjLrFB+sqIT9BK2weEzbRAvaX0agAcLWufdB0VtZceWlEZhsQVMtCQVY8wqr9iHj2Toqjg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhvIiAtB; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhvIiAtB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com [IPv6:2a00:1450:4864:20::535])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzSt14S9pz30hC
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 09:43:37 +1100 (AEDT)
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so2374640a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 14:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584214; x=1799189014; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FDHBYwBt0sKMCaE+r/fjkZpBR6/bKUrRIx6ua2vHdmY=;
        b=NhvIiAtBQJ8mvFsB5lwnQiX6cI7RBbSPotIsdwFKvyBPpjs0gWxqnB9HgjKPZ8IAX1
         FOGSr6pZqOwdv9R9F1bCn9i3wCwqSEeMeAzpQdNbksSh3ovwFD8guQRnXzk/qvrPrmfj
         NDzEDbKmkuY1bzeU6KyKY1IwrtFz3z4pdpMTdJP525y0r8rxwapDsXI1xjvYZHbt3ofk
         B+uE7pM1JmmaLl2ldjOyFezjnax178ztmD5MnvfChhTwHkwJgiKn6YZ6SjiEPGShl/jG
         k8OQnG8LdNhrtlU+jwJ/eoUMYWQ0kKOxnh9pqB2mzweyLyUFDxbBlOgPRyotfHf1oRMy
         2osQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584214; x=1799189014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FDHBYwBt0sKMCaE+r/fjkZpBR6/bKUrRIx6ua2vHdmY=;
        b=KdJNMXczDDkUGsqgTveXUZ7HzfDwwgXkkNatKa+QwLrr39x0Z4TAM5g6Jx0imHELRs
         wz/dD5MsKDpEZhYaVFW1qoefp1mu3hiy2CNIDUJCCD025OTHKq5LWiADsIUucRM9alRf
         iHo657kRBqSOkS5oohlAWlcn5KQ1T8rSSoTUDc0mmKzHjOiGry2zUx740r62iR7QHNVz
         JzJaRH+NOGEDziqdNXdNBNOysQCQpVxMJjT4jobfbKA/wfT64ZQXversQU+l/JDCSaiW
         UAYt5kYVBGwr7lc9S2gAfXCr9Fkp8A7aPc8YZz0L0R4GK4cZdPp/C1w4DwrbrtFIHer3
         2q/g==
X-Forwarded-Encrypted: i=1; AL+hErF6UA2PBBvODNUM8Zy5lLtfVB5mEaciI6p4AVcE0rzcpiuPocpN5NyMjUMCjUYu7DOoP9IO84/Cy+I+F3M=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFTy852Pm8SVp2fN7plklCzehd85vCD5znwBUj3AkjL62nSN8lF
	0ekIxMMjiq36OQpVfesidj5leYsIeQmSSTsGB0VoEdgznqF5fx3Yl4gM
X-Gm-Gg: AZFdTZf3tUSnGUXm1wWftaczjlg4/Z/9AioV7XZuXi1EsHfX7MxtcPZtiFKzOjpuNJg
	T88eMlsSQ9OZUX56zHUDMaJ7iqQdtIrGNprgp19JMcoJeiVxnzgFF8U8UpX4EYMVH/GwOpDz9MK
	wlu8Dg/EYsue1xq/CxKUpV2TLRne4aDqkhK7w0QJ3E5Z1/CSsxqVW5A4PtbngiGeenN2gGoYALY
	RqxZrbLV9rdUhZJQzAVab1LJP5PFHzJBe0lm6rjpJ+A5YRYxpEMmSHMSqSHhxZ7dbM9cj54YVqL
	nGrww/IaxFn40CRjWRXmFCxatZjfn7bn1+SkQjz1hVfd6uEQD32yJKFB1tq84ukXZj5ax7uvr6q
	mEqz9Al2vdKEaAbN87IgHaFwQPPfFa+F94yLD8Y12S3vVfimOtY6g6q3W8HdCZF+wuMbvKRsHPj
	MpaLPAYKDMmA8uqNQjZX2QysQQbfOJVOwtXlr3V4c+xKPtXKDRCqqyNiUd173VEpaTaCksZNSrq
	aLkn1YMv4m7sd2Wure6qfb2hhT7yvRugP7FonwmofvVAECe0OQ0CENMRhqKJ7Gmqp/CvbR9bVdv
	zx4QJrwrEp566y1IUCObg6mihBivApogs4qvX0OM1dWDmP30CT2s9Xlwbf2iQS8044koWwvcK7l
	RFT2/UH1eQ2dnPB4omrfWAF/3pcW48sUfPPe5sQFFuykKyFbsl8FxOB4l9kb9Z7fgYiheO7eLIg
	cq6pMsq3Azu4qm9rowfjmqto9wtxwaKLRMazOYTTmc
X-Received: by 2002:a05:6402:1ecf:b0:6bb:aaf:5d94 with SMTP id 4fb4d7f45d1cf-6d2ff8cb12fmr13200574a12.25.1798584214366;
        Tue, 29 Dec 2026 14:43:34 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm8084924a12.25.2026.12.29.14.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:34 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	hbathini@linux.ibm.com,
	chleroy@kernel.org,
	naveen@kernel.org
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 2/3] bpf, powerpc: Fix 64-bit right shifts by the same register on PPC32
Date: Wed, 30 Dec 2026 01:43:22 +0300
Message-Id: <20261229224323.1656722-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229224323.1656722-1-utkuerol71@gmail.com>
References: <20261229224323.1656722-1-utkuerol71@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 64-bit right shifts by register write the low word of dst before the
last use of the shift count. When dst and src are the same register, the
count is overwritten and the high word is shifted by a wrong amount. For
example, r1 >>= r1 with r1 = 0x5892c1e70000ffff gives 0x5892c1e700000000
instead of 0.

Write the low word after the last use of the count. The left shift
already does that.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-ppc
(mac99) with BPF_JIT_ALWAYS_ON=n, over three boots each: 105 test cases
gave a different result than the interpreter before, and none after.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f83787234474..3acef5dac17c 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -735,14 +735,15 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			break;
 		case BPF_ALU64 | BPF_RSH | BPF_X: /* dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
+			/* dst_reg may be src_reg: write it last */
 			EMIT(PPC_RAW_SUBFIC(_R0, src_reg, 32));
-			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
 			EMIT(PPC_RAW_ADDI(tmp_reg, src_reg, 32));
 			EMIT(PPC_RAW_SLW(_R0, src2_reg_h, _R0));
-			EMIT(PPC_RAW_SRW(tmp_reg, dst_reg_h, tmp_reg));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
+			EMIT(PPC_RAW_SRW(tmp_reg, src2_reg_h, tmp_reg));
+			EMIT(PPC_RAW_OR(_R0, _R0, tmp_reg));
 			EMIT(PPC_RAW_SRW(dst_reg_h, src2_reg_h, src_reg));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, tmp_reg));
+			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
 			break;
 		case BPF_ALU | BPF_RSH | BPF_K: /* (u32) dst >>= (u32) imm */
 			if (imm)
@@ -774,16 +775,18 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			break;
 		case BPF_ALU64 | BPF_ARSH | BPF_X: /* (s64) dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
+			/* dst_reg may be src_reg: write it after the last use of src_reg */
 			EMIT(PPC_RAW_SUBFIC(_R0, src_reg, 32));
-			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_SRW(tmp_reg, src2_reg, src_reg));
 			EMIT(PPC_RAW_SLW(_R0, src2_reg_h, _R0));
+			EMIT(PPC_RAW_OR(_R0, _R0, tmp_reg));
 			EMIT(PPC_RAW_ADDI(tmp_reg, src_reg, 32));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
-			EMIT(PPC_RAW_RLWINM(_R0, tmp_reg, 0, 26, 26));
 			EMIT(PPC_RAW_SRAW(tmp_reg, src2_reg_h, tmp_reg));
 			EMIT(PPC_RAW_SRAW(dst_reg_h, src2_reg_h, src_reg));
-			EMIT(PPC_RAW_SLW(tmp_reg, tmp_reg, _R0));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, tmp_reg));
+			EMIT(PPC_RAW_ADDI(dst_reg, src_reg, 32));
+			EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 0, 26, 26));
+			EMIT(PPC_RAW_SLW(tmp_reg, tmp_reg, dst_reg));
+			EMIT(PPC_RAW_OR(dst_reg, _R0, tmp_reg));
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_K: /* (s32) dst >>= imm */
 			if (imm)
-- 
2.34.1


