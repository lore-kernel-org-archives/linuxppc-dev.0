Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0A5606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jEkktHYp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf6Qp0Svmz3dXP;
	Wed, 02 Dec 2026 03:53:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::333"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796144001;
	cv=none; b=V1gWsMW3K8Ww6Bk1DS3BQZzpRoFCquFoUjiJN7ail2EGqBWkfmY11liCgnxBEK9k73MmSfiI/329R0bllaZQMt9kg8xUVIKsrl+ClxkjMSHa/42gC+t4CNo+usz35hyNq7gqfma897UZgIbg6tnLiy3dnKydPcMN9PgtunPv0B8fdbg8Z+L11Mt0DEnLR4ZOmec8IQIsyqD0TTdp1UkVSQPFrecG+UbNV3HmKtjPnBpYi2IzBAsA6pXAZNZE4jGxT+lgIxbsEERUN0k8IPFggppRHXhkyJGn6zr5Yy27ofk1W6LPn5LTJZKU/c18VDUYCO1t1DGuodPKgSFlM8Uh8g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796144001; c=relaxed/relaxed;
	bh=G+WV6WweTrvYpw8ZO0v54L+LwjPDZMRYJnrkI0b2uK4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IF0TT+XrNhN4nj5U8z12++FAL5rHjhPW1KH2WEiQv2iO7tFxl/H7ErIosCr8uqvvzjx3o0Icya/+DVMOVYyLGBeyGIWotkQAGJ+g0BEPHkH74BJHxI5amOc6I0iiSFDTAiAB0C0jWL3lSsLwRSMU69OiA3J2GFAZaq26WKMqdvjKqtEsw5SwDQPsAEb6VJIT0fZizgPUg/cjC7PLbCPUUIac73eclnH2l9H1jjXss2JYNwo33Ao8AiUkx57U1lbL9CNTAZ0vZ9GgS1nvD9+GBvMRjTxo/X6t0XH+OHApY1AS26KqD1n3CwOW2kGkFw/MOo/heDYNXUg1jKMmslS6qA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de; dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jEkktHYp; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org) smtp.mailfrom=lukasstockner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jEkktHYp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lukasstockner.de (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org)
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com [IPv6:2a00:1450:4864:20::333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf6Ql6wL6z3bd0
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:53:19 +1100 (AEDT)
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso60271375e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796143997; x=1796748797; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+WV6WweTrvYpw8ZO0v54L+LwjPDZMRYJnrkI0b2uK4=;
        b=jEkktHYpkbhXh3rMeLzU218vRMNhBewth0XsUumW2fx4muh+Y+tC4cddRlUOICj6P+
         lj33WQiRfWugDfkYK9VDRfBlsJckSW+SnVhdy+6x3zp/fFnjYXjuMoBkWWS9E4Nl6Qq7
         avHfFTj3Plso8Bm4s1TAMN7nPErbvfZSmYIA/y+Mnjk7CHp4MeljJNxnex8YlNHb/wG1
         3xt0CjcJfwxWgpFuwoFauvYXO4RCwgRVteFJf1tl+osWFFRSpNTT5iu1pDiIqi4J2AnG
         0BNN//8Ad4kMjt0eDwO77dy6bWjtNPZIdhak94E1p/T9SY1ZDJoAz3NWVq0QWLi9u4kk
         t+Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143997; x=1796748797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+WV6WweTrvYpw8ZO0v54L+LwjPDZMRYJnrkI0b2uK4=;
        b=ARXgYn5tcPWoQl9cR7kHLWvAG2Cl3pZig2L+pBSdhQ7qFRhdIUlfzMMs72CVSC6rao
         ul78cs1r4ptDko0HGm3/rIhLAdl7eLko625SvsMOV+Hwowvb9RqoG4uIcCdyD7gWGQm2
         t6vs3aBn2Zw5pYHYAvkFUchD59QxJQwQ5ysM1UnaxMC6bu6SCiyO020v3Q3oP9yGMhR7
         JtOZyxihLYkBJ5UAM/eh2Ht/sZr4N/I8WX+mIN1ZkZLJhvthwV30vaO8ZdwfL+wUuclH
         jsc8qCkoJrTE/BUQLdYAYC1XpKI/wN/daxf2D7mqJW8DpnxeaPIgPp2e1KTEzCNCLKKM
         EuHQ==
X-Forwarded-Encrypted: i=1; AL+hErEttlLVBGNKQyixqA4yx6L6MJLrYsBphD+8r4LLI83OJYBcCW6ngBn5230NN3Vnc61snCDtoKW6ZvhNL3Q=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8fuPKJyeEvOwKxUTLFXRL1s+p5Cbi7EW+dhQN/yjEd/RsdmWqy
	x7mMRGjgw3hiNYw6SKXlwFl0qlVTwP32I5yvnG+UdDVp5sg/lyuNG34yye0mXtDXhWQ=
X-Gm-Gg: AZFdTZci8PCOyNIJlf6dKCZSkB3egHHvjaFssSHlj4+MtwyeHDwioxfEq99WIVSStGR
	XoTwvEBcDtulgE5ZpmKIp9jKhrzR5Fcw44+w+qfT/8Y9LhEOOR1S3q+F4C+U3EnFwAa4ueWO6Z6
	8yeoXlpTokaQ9ymBND4Eupus+qSfSTyapVjpGNs3Fe7od1RPJgjraR1Nj5MNXX3BSWkKgc7Ly5g
	udipU74x7SbqznZHhUfepjmTwcmIue/Hhr3q6JVc89Clrq3RxtSBWidoeKQlgwpSjIHgnfZ/L7K
	P61lV16e9qn50207tM4vBReBv8mwUURlLO4ceUE7galv4z9n6ApZXH6sBvSREJq6W8gpasTVY+I
	nHiqlS49olpiAN/o31Vc43mNoXufb7UwuM4ufqqQXX4MepdgFyS6VZVq1WkjxH7MS7T3cYh9Qvg
	2hjAEn0qFKyWvznqOoqI/vwhw8ZfZomOFqYwCoBlAZlszJySwTORvTUFByFqRk9BQZDx9eFahlD
	rJWH251b7NDIi5mQI2SQCULF7q0of9mc3jSJB80J8/qYvdo9xUvmQiuzpMZNJhpKQLAESdgvwd6
	S4s85SA6krfezVHEDOe8qldYGIg37bgPRQ71Yv6fUEV38F6ZmVSchLCjynNyk9uJw3ziRXDtdYA
	O+HhHK0vGQsycwbuVYqSF
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr794313195e9.22.1796143996660;
        Tue, 01 Dec 2026 08:53:16 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:16 -0800 (PST)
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
Subject: [PATCH v2 2/7] powerpc32/bpf: fetch fifth argument in BPF subprograms
Date: Tue,  1 Dec 2026 17:53:08 +0100
Message-ID: <20261201165313.413960-3-lukas@lukasstockner.de>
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

Commit 7dd0e2848764 ("powerpc/bpf/32: BPF prog is never called with more
than one arg") removed the BPF_REG_5 load since it's not used for program
arguments, but that is only true for regular programs - subprograms may
get up to five arguments, so the load is required there.

Fixes: 7dd0e2848764 ("powerpc/bpf/32: BPF prog is never called with more than one arg")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 261ac0646b96..9f55dd4bdfd6 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -199,6 +199,13 @@ void bpf_jit_build_prologue(u32 *image, struct codegen_context *ctx)
 		if (bpf_is_seen_register(ctx, i))
 			EMIT(PPC_RAW_STW(i, _R1, bpf_jit_stack_offsetof(ctx, i)));
 
+	/* If this is a subprogram, load fifth argument from the stack */
+	if (ctx->is_subprog && bpf_is_seen_register(ctx, bpf_to_ppc(BPF_REG_5))) {
+		int offset = bpf_has_stack_frame(ctx) ? BPF_PPC_STACKFRAME(ctx) : 0;
+		EMIT(PPC_RAW_LWZ(bpf_to_ppc(BPF_REG_5) - 1, _R1, offset + 8));
+		EMIT(PPC_RAW_LWZ(bpf_to_ppc(BPF_REG_5), _R1, offset + 12));
+	}
+
 	/* Setup frame pointer to point to the bpf stack area */
 	if (bpf_is_seen_register(ctx, bpf_to_ppc(BPF_REG_FP))) {
 		EMIT(PPC_RAW_LI(bpf_to_ppc(BPF_REG_FP) - 1, 0));
-- 
2.56.0


