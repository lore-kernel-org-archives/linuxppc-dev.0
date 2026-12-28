Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FB2606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 12:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1Y75Dcs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyZgP1Tl0z3090;
	Mon, 28 Dec 2026 23:01:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798459281;
	cv=none; b=Vxk2jdUHUg9e/p1Aq6c0DcJIsJaDmp3D/CCaK0BchhwoMT5FkGOQNudKSd+18kQJzvD60c/iVqUxi5vKXCDuephzP3wmAty+6Y7fppkdXzM3zYZvooqC1xqdOPdzlCZ/+mq6v8HMwYjsQseyX9i171MEt/idZsnATVA/Dva/B9iE9cHMS2Pf8koHReFdiNKAcjqS2LH4xrD6u1OpQtz3N8wKTv/5R9Itfyw5LTEg6zDbqgwDTcjJlopbqDM9CAhd4zKbEEl3LUWQSMk044SurXrYtSVDY9Y8E1oKjOqznS8oExm7/Hx9/858om2LZFB3o9+6QhHGY6iTH4Pg6C67Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798459281; c=relaxed/relaxed;
	bh=ecdT5opCgDqafxXeu2OwfTzkaXfJqf5QogN04ClZu10=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PbVJIEjF4IaaXMLUgQtTEXuwdeJEnoceyAoiW0Xif7hd0iTgYDS0Y+Fsjf+mnd29MIZOJSRePfXEwFBTR5YCJel5+VeNyPf98KM/i3o1+eXRMvhxDa9QT06pW9D68C1GPR8SYeyO7bDmnUiXATzA4AluH9aCZWbn43W6IQ7DUp6TPb9kPGKO9FA0aJr911xX0zBgvGt3Ox9eN0q8g2PBtejJsGNdUzf4zPxxmd5O5rqLHInAkWH5H/6b25Js7PuL9KSsVOicBTUfOX+AQ++R7569LFLGZjVd4mgbL69VS2E/1DDXYDHDkOmsOUtPTVTzpGw1hQjEQeltPTenYEeOsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1Y75Dcs; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1Y75Dcs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com [IPv6:2a00:1450:4864:20::336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyZgN0f08z2yhY
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 23:01:19 +1100 (AEDT)
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso34439545e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 04:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459276; x=1799064076; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecdT5opCgDqafxXeu2OwfTzkaXfJqf5QogN04ClZu10=;
        b=M1Y75DcsOEESGoEse3/oIVAWjOqc+SC5JhfXyV4fhCTcrY3dvborEed2t6uDkudPA5
         59yU6E3UqI4Uwc3rP67LSq82ZKhpxlnkLPAv/EFZuypFOW0QlHFf4jDnnSJY74kwWQN6
         BHrcV3Wf99yoKyrbSc0BqLMaVEGVGyQw853/BqudLwMYcLlyRN//hAza2cj6HQyKC7ws
         aPhS9RO0lHFHJm/S9dKffPmL+jLrN3urlrJvYE/9K6920s8j11GAZWWV46ZT/u/EUZZe
         W21vXncqTl/t7afZ0YZpXx2Jc4k1JwkIr0zvwumhET8VwXRd1w5oUgTutcRU413s/JBo
         FdUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459276; x=1799064076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecdT5opCgDqafxXeu2OwfTzkaXfJqf5QogN04ClZu10=;
        b=z17jZoQmRoAgLZR+Ku8lr19NXQ9+9g7M/6JCkzJ0ijaF5ksbgGjdRzOh0s7YOm9iBc
         zBtPowfoG65jX1hoo3XenVoJvFBjOhKRBZfkLe+XqQh4ZT8c9x1f5ZDKNs4VCutNXMYG
         kFc5N8y/RaP/UzIv6ozu49hEvMvF5Fx5b/hiJYfyoCjiIHr40ywZgCr/CVTcl3vJHTrb
         eh6J+/L2Hpq5p2w5a1jSpLWGmhJ0dfFihdzlp2ru6hXoFlGQg8/+MtLJ77bhJqeIUZha
         0CGjR/IAwmYbQePoe7rqP5J20O+eHzIgrj+AED6fye7WPq3d80sF+t8z8j/RQ2A9IO2Z
         Rtnw==
X-Forwarded-Encrypted: i=1; AL+hErEzOy52CXnsLmOnI1J6h3EiIPdboAjtE2jzLyec65ZB1TxjTn00q+imXgvs7c+Z8u2RNS1JIw6TY3hYxk4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGiDouWFnQSwIAs9sweQe/RxOsi5fHWC0mNGWvRm+NBbzkuvLs4
	G7QPubJTT5F/T18GsX6iAKXFMt/34DJsswex5Jm8Q5T9cPj2WrB9u8wg
X-Gm-Gg: AZFdTZfOg/YqEBiWagHpjVcywRLhJpi6IPhSh4w/6PsTWLxLtiqOgUKycLSuMYnT5C0
	zu004pNcatDQDl26WPf2PKNegDgSdoATl5Q5mnLmOtCvnar+4ml229SE16YMoSGJpf9hDQgyPqj
	wWfZA5aq02nxgasMqyAqNfNrRGBjEpQGHN+DHp9vmrEVaL3d+z6aN6xJjP9VkCrcJaD1VN49mP1
	iom7iOdQfTcz3vCG1/OT28Wb5KYKaBQkd7+4f2WjnS7JI0sga88+bF0qRguxonbbuCtROGNJ18u
	DSwdDhIoQ0EFhT8GqHNZGur3PVP3LV7yo2G3gtYBGQJp8EKjJMPtGPrF42mvdTx7kYeVz7HQV+j
	Ub3Y0N4y2Qlcbtf+yrF1fBzxxhki0CGNddR37gpsvnfOXSAFVYzcp2fkIU+4wr8UTOaoTOiTh1i
	qoW5ACI/EQYoQ0WZrDlF2AmpEQW8KyWrkRlNaXx2FdilnOYAm6hZvH7ee6ciQoSz/insqLgYmPu
	oryTop6FssVLuJMJkuEt/52M11Nbdmqn6DdSY8XmkdrrGfStBO1KHl/6PNs82VsgHRbq0jsBTov
	DjBxU4AE6laAKTohVqfQL21Xk7fzUMmqZcQjVYGGU58AY2wijrBOH5qxgC/iqTNyfVwPIwwQOAR
	z7Kpun1f7nWqJysrbk7FK7U2ht1EcohPZPfd+2Pdfmc5VwztU8ZTW5DS6jvBVuf7NOG7GGOHboO
	wrx9VxyQNPpg/IH05sCvkgwjSaxe3IKaC9I2IpVMYOasZxfH+jdfyitnbjDWnAl8S8L6jHoXzGp
	TgA
X-Received: by 2002:a05:600c:3b2a:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bdcf8bfc8amr305288355e9.17.1798459275822;
        Mon, 28 Dec 2026 04:01:15 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:15 -0800 (PST)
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
Subject: [PATCH 3/4] powerpc32/bpf: Clear the upper half in a skipped 64-bit BPF_PROBE_MEM load
Date: Mon, 28 Dec 2026 13:01:09 +0100
Message-ID: <20261228120110.57898-4-pepe.schlehofer@gmail.com>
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

When the address of a BPF_PROBE_MEM load is not a kernel address, the JIT
skips the load and sets the register to 0. But when the verifier inserts
zero extensions, it clears only the lower half. The verifier never
inserts anything for a 64-bit load, so the upper half keeps an old value.

Always clear both halves.

Fixes: e919c0b2323b ("bpf ppc32: Access only if addr is kernel address")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index bac2bf1d4303..df11a67027fc 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1056,14 +1056,15 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				PPC_BCC_SHORT(COND_GT, (ctx->idx + 4) * 4);
 				EMIT(PPC_RAW_LI(dst_reg, 0));
 				/*
-				 * For BPF_DW case, "li reg_h,0" would be needed when
-				 * !fp->aux->verifier_zext. Emit NOP otherwise.
+				 * For BPF_DW case, "li reg_h,0" is needed. The verifier
+				 * does not insert a zero extension after a 64-bit load.
+				 * Emit NOP otherwise.
 				 *
 				 * Note that "li reg_h,0" is emitted for BPF_B/H/W case,
 				 * if necessary. So, jump there instead of emitting an
 				 * additional "li reg_h,0" instruction.
 				 */
-				if (size == BPF_DW && !fp->aux->verifier_zext)
+				if (size == BPF_DW)
 					EMIT(PPC_RAW_LI(dst_reg_h, 0));
 				else
 					EMIT(PPC_RAW_NOP());
-- 
2.54.0 (Apple Git-157)


