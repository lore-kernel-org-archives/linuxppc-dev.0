Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51725606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qXeAP7UG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf6Qq1BT2z3dvs;
	Wed, 02 Dec 2026 03:53:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796144002;
	cv=none; b=Ny29vuGjFdngxE3sQUQfzKszcqBNXj1gXqTTnBY8ZFYzlQNL740aD5RA77WveU8gBO/ajpeACYsUy87yY2Ls6slVe6TOpZ9zUU2SltaqtQ55hHn54adVhNSShFiiZrIv4Xiozs/qF34zOLkQjAN8mLf4Ac+fHzdhywI/tfXFJEgqsHX/uLUph2maC32ROhEI9aIvnCge6Sk2Ag3eXDyO5NFSxD3wsNnEGh00oln3MPtgqQZ+Bv9QmNhQHH+RQkoHUP7fEcnKtncyi/Bgt67AQdoIMJgxvOdNXcqf698bYTGJ22x3Jk/4D/I7IzYWzhjCpCSExY0EwSXomadazXdBCw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796144002; c=relaxed/relaxed;
	bh=+fZ8FUIRmJO1IwUzmvMU1kMkyNrd6/7bJugdU6DYsoA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JmB9G9opRhjqAJ9/jvwFk7eeAgLqoozLGt4of+WCsifZYWHtUiGBl1VzN89xnDLDgQwFlqoxc0hCHC+k/ot1fJnEUQtlFeuYMCvMqlGDWzLGuXKhzHVLgfNDR36dY4Ey1fjlCb3VnKGZiGcdgdBzw0OooTihcja2r80e5cq2hTnJg5aQKzXAdqfLlgghbOmXPhh3oLpiISZyGSj8mCCBE9EvkFglXgiWZWXJP2u/yuHdNhSNq3DHbq0MZ0aLZZI3nHuZo76CApzMvKBKy2Ow3mDiNKWlu2MysV60M0vaf/cXSZYY3TcqIW+G9gces0NZJDanAGRtUzBy/yyj9StvYA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de; dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qXeAP7UG; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org) smtp.mailfrom=lukasstockner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qXeAP7UG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lukasstockner.de (client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org)
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com [IPv6:2a00:1450:4864:20::336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf6Qn6QRWz3dX5
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:53:21 +1100 (AEDT)
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4b467581b98so112472085e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796143998; x=1796748798; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fZ8FUIRmJO1IwUzmvMU1kMkyNrd6/7bJugdU6DYsoA=;
        b=qXeAP7UGqk1gTtAPwTQSCLM1MFJ4USf16EYOqsirdz4tOx5DbA9XeVf/CAEDTW6cdo
         oIny/mpR6I0TMHewmpprB3Le4xZb7IkyuNfRorJoezhLf70PdYvSER8Bw12FI8KdS0eU
         +6x6/8qLVx84/foaEWPnOgLflR/bdzctb3yrg9ITEV3e6JzPUIIk4RiptK/4c3eMOYmw
         1ouOMl+oJkafCniocYUyCLBLrXGrKYFjLW9lEspVnXNA2hZGyWNPhrRYVXu/x8dvOO1X
         hxmwp9QzYMxrnEwxXjkzlskuuu/z2r2YwN85Yx2Lv7kcaS2UkRxBL9B5v14OkYsbEWXc
         agng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143998; x=1796748798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+fZ8FUIRmJO1IwUzmvMU1kMkyNrd6/7bJugdU6DYsoA=;
        b=fJ+C24tZ4tOcPTIK5LbIn2/AcH3UqMsTkCvQqIvSNE22YEN+1pQVXc5VRXs+gOc8XC
         OABeOU8xBoMJqCErzw0mReCCq1qHXkOdxQZUOmewYi2Wjnkpag4p9b936Frp7LfJoayi
         OttvvLwTIADcyPgaETes1m6pdAtZC7e6Pss99Jt/azqSSsah4Hcy4kFOIUe0dG7pbUtH
         ReYxu0wVXbSRiCW/DvpfOT0FasBePWLbGwmKypNt9poer/G2oBe8JYw8z9v2d0lxA8vt
         2Su/flB+ar+wAfbnNbj3RxLGUTQDwNZrfrIFMRJFefCVR6JENExMCuBEqIGmXCO7iFnB
         I13A==
X-Forwarded-Encrypted: i=1; AL+hErEiBReXelNNNrJhRAeefdIaPu8+emK8aKV3AbJkOJaN+u+Ya7z4/ZTJ3PtSnUsd7h0VOQVRRKuWA92OkDw=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8FgVSCwfrFx3FtQKHqKsMds2YDkMyzryVBdyRk4Qdsgy2Drlbh
	NL7cszVQ6MOAOWuXG7DJCFkFO3EHTSzHY5vCiXjXlSdWeTI/PFgpx7cCmeGpgqxXd6M=
X-Gm-Gg: AZFdTZd1/c1ckGhYGEmJR6apJmkuo8QKcJpOM9CTjyX8aBwjYc62RLCjgCmnDif0brf
	lbvMo2/2N/5S4bPm41feJ3oGuRd0q0gPKwZ9td0Y1HyJGqzG04oLGV9h+BIktuqEz8+bCtcrjJr
	pdN5+GT9FqLvC7k3pKPsgP/2EFAK6ABXiLO69JMgCxeUj3+FyPyshZUTm50QpLuZm3k1q4HhAOF
	VCtrYWSoxj+nSujQO30/q8bXPlS+8giUziaGQKhfBOnRS6udYHZj4z+qSllYEeKNT//txy/CSN1
	UG3TFtFkRAK66yTdzps403zMvKuR2jXjNQFn9HiaRzM6S9WJYWiIFAYyV7BCLt9YSLaSlPIiHc5
	hZ7kO4/d/pdn92OnXz+K1eI1wnT3PB+8NSdlQJLvtfIRqnkZW516acGc+G7qtVxIREGZ4BoykCp
	bztNrHK8dttg2EnQfHCiHgHs+GD7Q0Z6eun622DB6qF00RHSGDOllevW1m7wJyoBo/Lw1e2anW7
	fHycpLRRh2mzVmFuN1DKRKjTtN1LKHk8iYZH7jb2uWjAbhoXJLXinu/XACsUJtfOAUHlPXzf0sS
	K25/kF3ltmzTOqtyuq2RqqMv10DUJxsUEc7TETOTbDrH1QCtViF6eC7GSE9elHOcOyANbEvxzyR
	WfFGui1xTtaBnwpWdhRxU+Q==
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id 5b1f17b1804b1-4bb88786ddemr686983605e9.0.1796143998285;
        Tue, 01 Dec 2026 08:53:18 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:17 -0800 (PST)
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
Subject: [PATCH v2 4/7] powerpc32/bpf: don't fold MOVSX into following instruction
Date: Tue,  1 Dec 2026 17:53:10 +0100
Message-ID: <20261201165313.413960-5-lukas@lukasstockner.de>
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

The PPC32 eBPF JIT folds MOVs followed by an ALU operation to the same
destination into 3-operand PPC instructions, but currently it doesn't
check whether the MOV is supposed to perform sign-extension, so MOVSX
effectively gets transformed into a plain MOV.

To fix this, just skip 3-op folding for MOVSX.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 7414e350d2d4..c6cc562cf88c 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -367,7 +367,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
 		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
 		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
-		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
+		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
+		    insn[i - 1].off == 0) {
 			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
 			src2_reg_h = src2_reg - 1;
 			ctx->idx = addrs[i - 1] / 4;
-- 
2.56.0


