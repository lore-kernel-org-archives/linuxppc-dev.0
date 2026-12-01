Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF63606A337
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X6Tye5jT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf6Qn1SJZz3bf2;
	Wed, 02 Dec 2026 03:53:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::436"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796144001;
	cv=none; b=h/JVUZSk5g5dCdUEvgym4QvlhYRCsg/vbIR36hDbf8xKl9adtyoK1K9xP2krLSj3m2qyhT9lawL8KLr4wStLwNMuOhoB6b4kT+zklyXtBE39fWdRzXz1QYmVE8bCOvChCVk/2vG3oLw+k0t6NqcTJNUPPpbYsE2+smzN8rGe7Y+KlKW7Lgz6RtQ9WIhVvT14p/rzeN5jq62G5xBrUZC7t4XnvTd33jtKxhKe0bGMtyYHp1b2CMs6RL4IDmd9xEzvHuP3WbrpkCHWXREkl2kMvPNZMeGVwRGxBu+7nKjIYvXZhkajoJFRFuLG5HQ5VBRiae15j/ehCQt+JnXXjHCdkg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796144001; c=relaxed/relaxed;
	bh=3Rts9xMlV/I79tsAmx/LYiDpXcrHBQz49ckYW4v4Vs8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dCOQcWe6FaS4OnLlcwRGjp3YnOYfPD/RcMRigFQXUBqCdEXL9LNylqeEw5nGVViUolFwoR8Hnn2dp/KxzWSmBEN8xDe5dITWJ25IXuwmlHayCbq8hj9u4zKzbzXfUy6RYCUCS0gxHug0g0NRWT+usa+aphxPjo39n6E1uz4GpkqyMeOl53eTZcHNhUZZ1GtFcfXW6fTQZPJXbRuDNXD3z7DpUCV7Pc7l5PNU4+V1di57dtcqV3FXHWhTDjW6JMp5+ACspczU0tJ4ZmuwFZIFpZzmWReU0rdzcpUd9HS3/M/cjh+mhyOPCpEdt5zaXfXLYpDOr2oDGC3h0KSi8zeguA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de; dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X6Tye5jT; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org) smtp.mailfrom=lukasstockner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X6Tye5jT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lukasstockner.de (client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org)
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com [IPv6:2a00:1450:4864:20::436])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf6Ql3CVXz3bcf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:53:19 +1100 (AEDT)
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso5559525f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796143996; x=1796748796; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Rts9xMlV/I79tsAmx/LYiDpXcrHBQz49ckYW4v4Vs8=;
        b=X6Tye5jTInZEdSve2UHKfYTE4EVsG01+lToZALDc8yth4mrdq8NEsyaFKTQK3jSPmT
         Lgqapu710bgOjo0jZvUaoT7bIp/YCaTt0yO1xgSwlQAQP4IAoGYQdfyjZSAp/ZEv8WLH
         f5LkaWqTivW1NbHvzQ7qvZhgH9EMwkBB0XtWfYp+pH8I+59oIN9KzDRfoFDBbQxP3Slk
         YgJKV6u9kN+H3sEdrAww5QYLC+Q881kiOLBk6mKi3EjWL75odzGOIRsvYdJDPgfL9rQH
         Xy+wDdyX9TiFaS4OCt1qXQQcgOhR5s6FCQabS90Xojvttv9m8pphJQgkaeVEFlnzvXsV
         ICZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143996; x=1796748796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Rts9xMlV/I79tsAmx/LYiDpXcrHBQz49ckYW4v4Vs8=;
        b=jM9ZNdDsamQJ1PZZ5C3r6qMc7APn6/0GvyhdoqwcTfDTAKKPLgZWiqa8GkryqZKWXr
         /TZcA6Ur+oLIXj41NijxvWmY3nasDPsxLy0XVj6H5gTVgxs1iqYrB5/1DalmLXNUV9uK
         4pMIU91P4ORyBMJ24k6HSJ6h81O0P1nsEEp1UUyOzVdCi2f7ZQ1W9pEOegbsjpCxNjao
         Xp7n9Q0pDFj+XYb3sPOPGzXn9m5iVsQaHw6YoNs+AHZ0ETUEU9FmappUM8fv58842I1A
         P8+cakzWSbkvyfklhQLqvY2twa5RXd+G5O9TMFUEHr4iLO/u21n7BahJImdssoHt1a0m
         b+wg==
X-Forwarded-Encrypted: i=1; AL+hErHbHjYZsdS37WzjVBUMtE0Ozu9s0uIMJoT4gvvXU50nqDMqPsSEflBJrKz6/fdx+6X3C6XM5RoVdHpyz0U=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z89e8Xjk8RWz+A7Ea3ba4arWwmKRCr8DOjDRDb7BMrbaQkH9mZr
	4bD7D+o0KnTyI30xYNF/x50/8qN/AegPl76zw8AXdauilSwKdt1n6TdQ/GVVUDzzVzc=
X-Gm-Gg: AZFdTZf+2wBNY0QU4dZxyWIpiCXQrKbhi8/qy1h2lBxYUgQ4k1mMgvf7/rbVawuXN6+
	2wRXmfqgZ3w+qnAdaRy+DSrTaTSW3C2gmYsmal7pIhR/gRgticP7GOoKo4nD1KJ+m6VRxKmQLHY
	/XcazOX1sii085iVOKcSrUhGQMaCQ4XJiiWUHZ3T8fuluoFJGjdu8Q7KVfjvnVEth06QJ26G5o/
	YX+B2ggTo7Yi1RnGmdDJ7U2b79bE/wZydRCkuP780YyDXdy0eBlb7hoWkj6ZgRDvCxFn8nP4OqT
	MisOhY/1nKuP9vcjPhLMTWZM/bprqJpqB7gwMG3BipnHuvLrmlYDYtwhuJfO8kXavZVdTT33xVJ
	w2rcggzid8iShcVEO21uxJPazFQxQtEDtyAjYgWl69kuMrhzjf/68Z25pHRNjO2xIgAeIBHtqrP
	258o3kJyWPJkVhfkArI1uKs5FkSeN/HQlRPEMwCuP3QzPytZ23KaSlhGsEj35i89clBa9D0QpxJ
	SVTxUsl5tkj5LO+RcVYloOb04IdZOFVFDaEwG1L94aFGGutvY53bt5UbkCd9A/95xJe2tHJmvyp
	4241tRLpBjvV1LjooOc9dTVHhSlDpTi720wDOgdlL1r2DH3bu+PQ7HykAhcOQotqPLki4t7GK0H
	Bx4rgicPb3vijuDc2c1tT
X-Received: by 2002:a05:6000:230a:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4bf8359bdc9mr30213743f8f.32.1796143995791;
        Tue, 01 Dec 2026 08:53:15 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:15 -0800 (PST)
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
Subject: [PATCH v2 1/7] powerpc32/bpf: fix argument passing for subprograms
Date: Tue,  1 Dec 2026 17:53:07 +0100
Message-ID: <20261201165313.413960-2-lukas@lukasstockner.de>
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

Main programs receive a single 32-bit pointer as the first argument,
so the current prologue converts it to the 64-bit BPF_REG_1 by moving
R3 to R4 and zeroing R3.

However, subprograms are called like helper functions, so there the first
argument already is 64-bit - but the prologue still does its conversion,
so the argument ends up with its halves swapped and the upper one zeroed.
The same problem applies to the return value.

In particular, in the common case where the first argument is a context
pointer, the callee ends up with the upper (zeroed) 32 bits, which then
triggers a kernel panic as soon as it's used.

Therefore, make JIT emit the appropriate 64-bit prologue/epilogue for
subprograms.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..261ac0646b96 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -179,9 +179,11 @@ void bpf_jit_build_prologue(u32 *image, struct codegen_context *ctx)
 	if (ctx->seen & SEEN_TAILCALL)
 		EMIT(PPC_RAW_STW(_R4, _R1, bpf_jit_stack_offsetof(ctx, BPF_PPC_TC)));
 
-	/* First arg comes in as a 32 bits pointer. */
-	EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_1), _R3));
-	EMIT(PPC_RAW_LI(bpf_to_ppc(BPF_REG_1) - 1, 0));
+	/* Programs receive the first arg as a 32 bits pointer, subprograms don't. */
+	if (!ctx->is_subprog) {
+		EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_1), _R3));
+		EMIT(PPC_RAW_LI(bpf_to_ppc(BPF_REG_1) - 1, 0));
+	}
 
 	/*
 	 * We need a stack frame, but we don't necessarily need to
@@ -231,7 +233,13 @@ static void bpf_jit_emit_common_epilogue(u32 *image, struct codegen_context *ctx
 
 void bpf_jit_build_epilogue(u32 *image, u32 *fimage, struct codegen_context *ctx)
 {
-	EMIT(PPC_RAW_MR(_R3, bpf_to_ppc(BPF_REG_0)));
+	/* Programs return a 32-bit value, while subprograms return 64 bit. */
+	if (ctx->is_subprog) {
+		EMIT(PPC_RAW_MR(_R3, bpf_to_ppc(BPF_REG_0) - 1));
+		EMIT(PPC_RAW_MR(_R4, bpf_to_ppc(BPF_REG_0)));
+	} else {
+		EMIT(PPC_RAW_MR(_R3, bpf_to_ppc(BPF_REG_0)));
+	}
 
 	bpf_jit_emit_common_epilogue(image, ctx);
 
-- 
2.56.0


