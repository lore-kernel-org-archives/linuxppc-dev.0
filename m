Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3209D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 22:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFBhoruu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jxckT48XBz2ygh;
	Sun, 27 Dec 2026 09:30:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=172.105.4.254 arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798310312;
	cv=pass; b=NAQsyy/VAyPYdIO7ewYvWs7gDoHogcxGJbho1SEPIyf7JGEjJxmktYH4PsD9XanL0etC83859zznlJkB0d8Htj0blZ4Gw6zcjYv3sjVU5VZ5E3Ik0ieuZ8OdnS+5nxt4roA+72LvmQzYMlX3c/F4n49Md7rxct4hYjdCpb486bWNz+VbWxbZ4eWD6fOjCLTM3bBK7td/AfgWGxQgYD2XehZz3Duink7o6sQW0J1zXVj2z1aTiMd5Rhb9EQFPFohaYxHYDe1fmy8DqcKaulZYjCGkI/Symc0MzjTXIO4Hv35GkQtZcg+Y6lSsPs8DwSPRQ2Oilg77rQqNN3CsM8dyBw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798310312; c=relaxed/relaxed;
	bh=n0JPHS9kndnNrzsMcBeb00LuNBQ9gROErxWdUp9qWjQ=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc; b=T54Vo5kENm6o8+9HsC7mlghwCJrflgiDZB53zUzm5PlPs73jffqVW1jnwX/yLfrj+QWlBqBBGq5TCNsakF8C9tyCY2WvmzXl7lJtRHYVXaOlEj2F/cwzvlMX8UDsVPf7C+bFPWvgG2/riupCCOTVezR1z5/yS/gViSdnH7MhwPqw4RkaP91dhFsd1bH2nvIGVr3E0evvCqgLJZm8AYAkNwTRJJHOtFb1VOmRpj78nK0v/Cz5HoIRw3vRjiHvslSdxVgRrI9RSURQVQwqmsHjNNv1LH5gUwZNGx/QfJHfzJvrbqSvLjq9SYVkp1i0JFpmn/ZJfWUUN4Jouxu5yXgl8A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFBhoruu; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=devnull+scott.elyanlabs.ai@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFBhoruu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=devnull+scott.elyanlabs.ai@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jxWZZ5nFSz2y70
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 27 Dec 2026 05:38:30 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D081460221;
	Sat, 26 Dec 2026 18:38:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310306;
	b=D51QF/8hExJ7YYcHiaYlMDNTBhHw9ddo5nAV8I+p+YpTZ2FdLGDC9LUKNjDwe/uSIEVM
	 sdHz8jjig671omwFtNMk+Ed1BWceL68iKInn+5TAvBVzt4FAKCRm8eDfNAqbRJ2eCPqWD
	 kUdzEdiOJpUs5QFLf0LpY5kW9Prp3NWKqAChnfQACXT+pwczdkx45CqgaPN6VixMxSODX
	 dTwuJ6hqBRg9F6DLHjTDAEsfiK9mIiQ3C8dpphlSwEzlmMAdEtqnZztpR0LeGmyIN/+Vp
	 2XksDgdsNXJ5EKma/42D9K0VU4FrVB727ZTvmQ1RKLnyJNlnoiK+yxIGmi2jyWULRNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310306;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n0JPHS9kndnNrzsMcBeb00LuNBQ9gROErxWdUp9qWjQ=;
	b=xqNTFUuLD3+WZoPPtBlJDcH6a3dh3LOuPUANDQPrOhRjpOdMkkkNsSHgTgO4kqbJbcIG
	 EHpfenK57aYDLccsEfS0RUegTd1OaSxPIhZ/bTCM/E28rTbbwnbYM3Uf/DKwbUXhMTPYe
	 eyHH3j8+BSUCpwRfFXnOa5waeldLPw+OnR37pBh4oQJGqP22gRH9KKR4nXR/cnO6rHQ2A
	 RaKiXgZ9HgokodWnHKCr/UrLKJSGX4WL9or4dNdOAwACf20/USMUOUcAhgtxkioo7J8rN
	 ws9NIWUG3gRz8irsIepVsimdRlFWn5Cb2Cdxi0v/XwgHI0gkrP37g2ALH52Hh2tG5yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0162A1F000D9;
	Sat, 26 Dec 2026 18:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310306;
	bh=n0JPHS9kndnNrzsMcBeb00LuNBQ9gROErxWdUp9qWjQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cFBhoruu2Um6zZRfbdEg4xpE+hMzdRiuPWha1Mbu/penAKKT4nNnoAxiCrUjTVUb0
	 EUTxwweBp2gOxep3PC62C9oaT6ED79zshpQoGx1+6WJ8FLjDtfVejD16BdCOXR8gwV
	 yJYf0f7mMoXsdHRexv9WGjOqhbxIAzCZwkdqRCoBT70nfP5QWpXm2Tyhj2xXekLiKr
	 yWqs9yJ/pOy1SIjhFwP0Im+DlonvWCDx1YDlC8QDmmSnDmjts7i3ss6pH/BoGjH3XG
	 EYhXpkAdUZubKurhQR192MF+ST4uCkz3ep5NI3BJr58pRaWnWyogP5pAtOhN0yORQR
	 yj399wZbCl/Jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8825657DEA;
	Sat, 26 Dec 2026 18:38:25 +0000 (UTC)
From: Scott Boudreaux via B4 Relay <devnull+scott.elyanlabs.ai@kernel.org>
Date: Sat, 26 Dec 2026 12:38:25 -0600
Subject: [PATCH] powerpc/iommu: Fix 32-bit overflow in SG merge size check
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
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-powerpc-iommu-sg-overflow-v1-1-bec6290809e2@elyanlabs.ai>
X-B4-Tracking: v=1; b=H4sIAKAJMGsC/yXMQQ6CQAxA0auQrm0CNTMxXsW4kKFgjdBJK2BCu
 LujLt/i/w2cTdjhXG1gvIiLTgXNoYJ0v00Do3TFQDXFhogw68qWE4qO44w+oC5s/VNXjOF0DNS
 Grg4RSp+Ne3n/3pfr3z63D06v7xD2/QOegPmjfQAAAA==
X-Change-ID: 20261222-powerpc-iommu-sg-overflow-658352b5d056
To: Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, stable@vger.kernel.org, 
 Scott Boudreaux <scott@elyanlabs.ai>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310304; l=3357;
 i=scott@elyanlabs.ai; s=victus; h=from:subject:message-id;
 bh=oLPJvso3WADRZFa3sryaZv2qB5AekEPTsy0dSbgpnfE=;
 b=dWbyIoj4OhsEjwcUFVAlW9/SGO5dQ8VmSMrWI/01TsKo9oUUx61MuqNxuSjpa4rZSn7KbD1nE
 SHkFt9Wxb2oCdj8+wqW253z1wE05SUnVDPk/QIroUMu2gFHSsTwudZ3
X-Developer-Key: i=scott@elyanlabs.ai; a=ed25519;
 pk=+/CfLlDemT0geBb/hcioJqI3RBGms8hI+Sm7vA06zcE=
X-Endpoint-Received: by B4 Relay for scott@elyanlabs.ai/victus with
 auth_id=1973
X-Original-From: Scott Boudreaux <scott@elyanlabs.ai>
Reply-To: scott@elyanlabs.ai
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Scott Boudreaux <scott@elyanlabs.ai>

ppc_iommu_map_sg() merges DMA-contiguous scatterlist entries as long as
the merged length stays within dma_get_max_seg_size(). Both dma_length
and length are unsigned int, so their sum is computed in 32 bits. When a
driver sets the maximum segment size to UINT_MAX, as amdgpu does, the
check can never be true, and dma_length wraps once a merged run reaches
4 GiB.

The caller then sees a DMA segment that is 4 GiB too short. A caller
that walks the DMA segments, as amdgpu does, covers 4 GiB less than it
mapped, so pages get wrong or no DMA addresses. ppc_iommu_unmap_sg()
later frees 4 GiB too few TCEs. Those entries stay valid and their DMA
address range stays allocated, although the pages behind them are
released.

On a POWER9 Talos II with a Radeon AI PRO R9700, one mapping of
5531959296 bytes came back with segment lengths that add up to
1236992000, exactly 4 GiB short.

The same machine had repeated EEH freezes of the GPU under ROCm tests,
with a TCE page fault as the first PHB error. A test set that froze the
card within 10 rounds in each of three attempts ran 80 rounds without
a freeze with this fix. The same kernel build with only this change
reverted froze in the first round.

Do the addition in 64 bits, so that the run is split before it can
overflow.

The overflow was found with the help of AI tools (OpenAI GPT-6.3 and
Anthropic Claude), which also drafted this fix and changelog. I confirmed
it by tracing the segment lengths on the hardware above and ran the tests
described here.

Fixes: 740c3ce66700 ("iommu sg merging: ppc: make iommu respect the segment size limits")
Cc: stable@vger.kernel.org
Signed-off-by: Scott Boudreaux <scott@elyanlabs.ai>
---
Tested on Debian's 7.3.4 kernel source with 64K pages, built with gcc 14.
arch/powerpc/kernel/iommu.c there is identical to mainline at the base
commit below. Mainline a79543c10b20 with this fix also builds and boots
on the same machine. I did not repeat the 80-round test there.

With the fix, six out of six mappings of the same size had the right
total length, and two of them were split at 4278190080 bytes.

The build with the change reverted used the same tree, config, compiler
and modules. Debian's stock 7.3.4 kernel also froze with this test set,
and ran 80 rounds without a freeze when booted with iommu=novmerge.

I did not capture the bad mapping at the moment of a freeze.

A reproducer is available to maintainers on request.
---
 arch/powerpc/kernel/iommu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/kernel/iommu.c b/arch/powerpc/kernel/iommu.c
index 1ae838463..af80bdde8 100644
--- a/arch/powerpc/kernel/iommu.c
+++ b/arch/powerpc/kernel/iommu.c
@@ -551,7 +551,7 @@ int ppc_iommu_map_sg(struct device *dev, struct iommu_table *tbl,
 			 * - allocated dma_addr isn't contiguous to previous allocation
 			 */
 			if (novmerge || (dma_addr != dma_next) ||
-			    (outs->dma_length + s->length > max_seg_size)) {
+			    ((unsigned long)outs->dma_length + s->length > max_seg_size)) {
 				/* Can't merge: create a new segment */
 				segstart = s;
 				outcount++;

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261222-powerpc-iommu-sg-overflow-658352b5d056

Best regards,
--  
Scott Boudreaux <scott@elyanlabs.ai>



