Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD253606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bacYI+Zx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf6Qp3c1Wz3ddX;
	Wed, 02 Dec 2026 03:53:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796144002;
	cv=none; b=DQvfOS5/U0av7oGMbKu3cB5R08QtzIiuL26UlmDO6s0F/4lY7Iqfoa9cc626mgyrbwwlg5gYD+jslS+3m1ne/vDCYq+nmLDp4Q/Bp6BNbS+/1VUPNTgAvlsa8JgVvM3CJvpu9LK1g6BvSizbk69EeHhtVLHgr+bPLNuQQ28cCV5QgClZP0SFqYfCY6s0UqIpRY77KY082uLeiUTJx6f7eHZrQBehl80Yxg1lrCCITEa7Icud+EGQrjAx8hrr7cHfRKd0VIdlM/s59Bh9byo+U8GAqtApT6mXk5AQEQLlcRLpaStCPxv6PtvOlF5RJs6dr8mgCUwqU2M1/bcvhnamLA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796144002; c=relaxed/relaxed;
	bh=SacHS26F4wxER6qI4ojBTAAYYFLzdB/Bos5NQBqEPVo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VEe7K6pMU4AX/WCrQrWq4kTkD/T5nPCgfdzOhvs12T7rfN7EfBs5ISmKm4a5Zqr1H3BrhHVQYVcjNQ28V0xoYGq32WiNYiW1MvhHrcbPcbjRzAy53jlW8bIA60p255vdxCj5vuZu1qlIO1HZZnTsqlNZm6JXEawwudlSyvhJRVNx92UAMs0MmYKZBqJVnNfFXBJRFPrFKqh6RtnEtWAbxhZZNhE4Se5D2djB5yCHbXw6NXTDTcDN0JvEqjaXnDJNbB2FetylahMs1ZK0Wg0f0x6m/yzziOu6EQOJNVGDpE8/lfqF2cn/Sj9+724h5GR48IZI3Dkmi0nGxheLF0BaxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de; dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bacYI+Zx; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org) smtp.mailfrom=lukasstockner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bacYI+Zx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lukasstockner.de (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org)
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com [IPv6:2a00:1450:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf6Qm6qvZz3bdW
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:53:20 +1100 (AEDT)
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-48e47347279so7379036f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796143997; x=1796748797; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SacHS26F4wxER6qI4ojBTAAYYFLzdB/Bos5NQBqEPVo=;
        b=bacYI+ZxOJmVU3lLkg4bRpnzzrFjbYd1DuT0DtWjqzkVI+dNL8fOnXro9tDynq3BPU
         SVjSCIg7BhPTu8v1sSrHi7zr2AIYv0VJRaN3kku8A9RgLPOW0/EV66Lv69+qXxsCdbVH
         RaZLMkWx+JC6nyOXLlpgGF1WoUs2UQi+zej2VcWRKanh9y6N8C2ZdVcMy9GUNH2iwfb4
         pn2NaSdpcPkjei1GUF0N2RrHrEJruuukKPrGuFPCDnuYYoWdonMKYU4UFOgoqzVDU4jq
         ja52yqkprbqVqW1HuzCWMTF29kKvB66+ny9/pDEWn7DXJixw4jPeKlp7oSuvO9TlvsxJ
         SQ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143997; x=1796748797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SacHS26F4wxER6qI4ojBTAAYYFLzdB/Bos5NQBqEPVo=;
        b=jfwOFiuYxIcjXUw6CxLBwh7ijizSfIUt0yrIweIYfr0jIJKQodrZnuVoaJn3fq0egf
         9k4FA2P8TMxg7MrEnXXZogIUYJsKy6nPHUAbl1uSHPw8w0WZhRs3Zm0CjcwE/vJBM38X
         jt5H+UqbV0Aw06PQjdz5h6axhLslvL/fuKFWX71HemzgZEvmMO7R0eY1K6d5fiumkYaE
         akcdgHHeD450czVedxZS2sfb4CZ4hPnZyOf2qnE18ek4sVxtuaOeYCBWeFJiSjBY808Y
         651bP0pbsAqJIVIBiplHMYS9cue9Y5CVJLq4QsVhhZ5LD2+0hnj128wTZCZK3ICt+epR
         IEjA==
X-Forwarded-Encrypted: i=1; AL+hErHpERr/ssHXkIcKJiZwHL142l3HPfMDDbULPbWAsXnRG78SPkFDpXO9x6EWhFf34iOljZpzoUy6YDRe+dY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9SqA/8i4rSo2amla7SA4ArV+Z0u5Tl5wc2WfixpNXCIHrKVOx1
	yGp8OPY3VMXsjoANcPMUg15P/m2CNr+jeheIeLBIb8Azvyqoa0YzY+jlnuQZBk7Bp3E=
X-Gm-Gg: AZFdTZcExAAOmUVoD6lL70hiQBpIYkJUxD3/RmT8pV050SXQkqRFGdCQJO34+f3XBxr
	fHqmF6bUzIV6TSE0MAl6Sc/Ds9OW7fgPnk6qGn+JWl52If2CKqY3x81WhjKtvGOzMD+G5zSLCv+
	bgJXinlSOcrHR4xrBOmJVh4CZTpXlmPn0wZgszXwrvbQ4is0zOUBZHyiFalTy6m7QUU+BtoZSIs
	mEtzUf84J2qUUAiaG0dNXoRMn1IndbWvJLpWw4D3pp/ZSu5BJcFO2vRkqU8iEUEDRXmPAgk3bM6
	dxn92rDsV0eeRFZK+nysM518LVd2Aq9W4rOV/QIb4lWXGlV6FFTUitlyeEPv0AAYiUZg6pM9a1C
	isCg1oDdOCFBy51+zaLDgzC0IioTFbBMeE+6XbksVojpHlv0UQW9yaq6hnWuEbIM5zfXVY0h6iG
	oc1sMpFPORS+x1aEG/EpXbWLFJYpZdO/iyrvbn5F/knEoaZ9oSZql2exR06FliuccRCTu46FL5O
	zyZJj0nhLv9DcB+fba2oaC6aj+IwuqMCAbnIElc6cZR0nKIxj5VmU6iKq/CiwDpeFQbpCAfDlZ+
	+p7fm/tBCwPTbY7TgO0hfy2dcBuCcy3xyc9JAKdqCsBGh2EByrGXq/CTo3IUc3BxoP31vNjBGF3
	b97TbR8a4AbDuwKeIZvK6
X-Received: by 2002:a05:6000:4809:b0:4aa:842f:5f78 with SMTP id ffacd0b85a97d-4abb759e947mr69958249f8f.46.1796143997434;
        Tue, 01 Dec 2026 08:53:17 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.16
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
Subject: [PATCH v2 3/7] powerpc32/bpf: mark all argument registers seen in function calls
Date: Tue,  1 Dec 2026 17:53:09 +0100
Message-ID: <20261201165313.413960-4-lukas@lukasstockner.de>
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

The JIT code tracks which registers are used and remaps based on that,
but currently does not account for the fact that function calls implicitly
use registers because the called function will treat them as arguments.

Therefore, if a function merely passes through one of its arguments
to another function call, it will incorrectly be considered unused and may
be overwritten with another register's contents.

In practice, this is unlikely to affect main programs as they only get
one argument (the context, which they are very likely to touch somehow
in addition to passing it on), so they'll have to touch other registers
if they want to pass them as arguments. Subprograms, however, are much
likelier to hit this.

Similarly, tail calls pass R1 to the callee, so mark it used as well.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Fixes: a8936569a07b ("powerpc/bpf: Always reallocate BPF_REG_5, BPF_REG_AX and TMP_REG when possible")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 9f55dd4bdfd6..7414e350d2d4 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -339,7 +339,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 {
 	const struct bpf_insn *insn = fp->insnsi;
 	int flen = fp->len;
-	int i, ret;
+	int i, ret, max_arg;
 
 	/* Start of epilogue code - will only be valid 2nd pass onwards */
 	u32 exit_addr = addrs[flen];
@@ -1183,6 +1183,18 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			if (ret < 0)
 				return ret;
 
+			/*
+			 * We don't know which arguments the called function will use,
+			 * so if this is a subprogram, assume the worst case where it
+			 * uses all of them. Regular programs only get one argument,
+			 * so any others would have been explicitly set.
+			 */
+			max_arg = ctx->is_subprog ? BPF_REG_5 : BPF_REG_1;
+			for (int reg = BPF_REG_1; reg <= max_arg; ++reg) {
+				bpf_set_seen_register(ctx, bpf_to_ppc(reg) - 1);
+				bpf_set_seen_register(ctx, bpf_to_ppc(reg));
+			}
+
 			if (bpf_is_seen_register(ctx, bpf_to_ppc(BPF_REG_5))) {
 				EMIT(PPC_RAW_STW(bpf_to_ppc(BPF_REG_5) - 1, _R1, 8));
 				EMIT(PPC_RAW_STW(bpf_to_ppc(BPF_REG_5), _R1, 12));
@@ -1412,6 +1424,9 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		 * Tail call
 		 */
 		case BPF_JMP | BPF_TAIL_CALL:
+			bpf_set_seen_register(ctx, bpf_to_ppc(BPF_REG_1) - 1);
+			bpf_set_seen_register(ctx, bpf_to_ppc(BPF_REG_1));
+
 			ctx->seen |= SEEN_TAILCALL;
 			ret = bpf_jit_emit_tail_call(image, ctx, addrs[i + 1]);
 			if (ret < 0)
-- 
2.56.0


