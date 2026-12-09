Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB64606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 14:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cqF7w5Q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkyM56qmkz309w;
	Thu, 10 Dec 2026 01:06:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::335"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796825217;
	cv=none; b=U1g7ZjFTMYf3mEiIalP5JV16BGRPG92wCz5PZFvnfbwBYHK/9qGUYfvDQDu7Pu36tpvPi56Ef8tT6UsdBJRUoC4vvKRd61CxJ1l5Z2AbgXw/70urKNpYp4PNeb2TzxuN77M8YlNHYC1g+j5ST/96JwKwq6qUhNprM1CXJvv+jVvgSKFCFlzCJezDUIULdFGjiYW6vdQS1t+Qa8jg3WYP649VbBGJ6HBXWpZgBiU8Yw4PmO9Hn+/9KALCL706H/lggZ0tuGvcdI37ifM+MtT/46n7ius/Jp184CBbxrSCBRNj+y/gJ3hIBFs5OlMdmfCLA5SIeEFFS4JuMDZkBD65/w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796825217; c=relaxed/relaxed;
	bh=wmlWUEWwZL1RFhbFOSbFxyEBusPyvYTK0yq1n5dC6M0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=jse3Q4+y8h7aq4zjruGP+ToEY3ICZ/kB9GU6wa2KUTG7sK/xIfYy5/wm7IJE2tqDjQi+9SD5mxV1WTSoS31oCBxE8yTpUCEjeV6b/XAuSiFMBg8U+UbvpFy+QRlliEgomwd/vGUOvF7e5iw6eZFXDQqJ6tSUjtZgYVPyN/IIvf6dCAWdUU6yq/YHFkLP4yshYt7jyUIlCWiKU4dHq2ysdILHzEQVFR0cV8Irs2AMiT4A1YGPfPFpaS8fOx5uKwlr8oLrJ2biLhg8d6elHNI2/uDXjlTcvb1iskOfKiEcZAbGqnGao/ETaZsxc/I5603HNvfSP4p1sh4m90bh2GZOwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cqF7w5Q; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com; envelope-from=fourier.thomas@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cqF7w5Q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com; envelope-from=fourier.thomas@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com [IPv6:2a00:1450:4864:20::335])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkyM4231zz308j
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 01:06:55 +1100 (AEDT)
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so1080555e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 06:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825212; x=1797430012; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wmlWUEWwZL1RFhbFOSbFxyEBusPyvYTK0yq1n5dC6M0=;
        b=0cqF7w5Qq2tAuq66hOhS9gmZBit5nJ0BYYYHqC2zN0okGunIaIkw9BZz0E4KYBtl6a
         N5nu84U1rpn9qfU4IhhrLt8Saw74HMXIiVDi3Whjt5xTsERLU4aXUhQwx/wjHOmSBfnP
         Dfh6GnJd9bRCFE6pGnplBakagaB2E27FrGQvav+AaaS/JTxjqNJWCX5uYtNTaxTUHjUv
         lhr13niB77AKRrhQVHrKq/iuSQ3jc/3zFkz7RNQQm5tbOSjJQVek4R+n0Fd25+IuMbxq
         AAAit5/SFWctYZuYsPr97l1deniNI6Shkq46JUOdm9pryJ/9s0Gzwc+GBuZiEy4zTcw2
         sLkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825212; x=1797430012;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wmlWUEWwZL1RFhbFOSbFxyEBusPyvYTK0yq1n5dC6M0=;
        b=G2cdHKppivrBMfdzwlZ8AjvsbKZFgE8WZU/rmSXpWbnt3LOGJZa3C7lpzWy8uIJvsu
         wjTEKqBDX5C3jVNHLIte+0UA8FPa65TF9gAgiFzzKmwLO30BK94Cb8gZxsABE4camwyW
         0jCXY+nojgtKl6+qaHqeNpWoLmRaYuBu4HqfbF0I+BCd0GkIICCcrN9BS2y3BG2ftdPf
         LmhylFmmjjjIQcTARh/+FwjgrlS4wSe55PhrqKJV4G1A/Waw4Vb2DHeaVKcq1EPQ+cnW
         /3uPRcQT5yiADPu5mqC+8pNCDncQNSqgHX1jN2JMlFhc0unakius2A+FcLFqt8dCuGZr
         JBlA==
X-Forwarded-Encrypted: i=1; AL+hErHBuOTap5RdqZqNUEk29cEjmuatXV9As6CCPuhZyQPwp6iV1IeeyISvy2XeYjbGR9qJOvR9LkRJqdPeQdw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uELsWMmwrfosxjiGU0oXtcbwcPfkMzk+ElqWOa/9G8jEqYNALv9
	qifBoy3JLoKHxJje5sShYQ2S4M7ow70HWe+RTKM5Y3R79pAT1IRJXmVc
X-Gm-Gg: AZFdTZfjgTyWval0nh0zIb9WzNmYX1NFOptlRmOU8Jc5LVxE20Xws0BEEre8qER8OMK
	2PdgaAi9GoE0ukV5z31InY20Dbgljz8dvsb+5k1br2bFH0AkfrL1htdJQ3bzq45ot9XgPEpJlC3
	KZ0dVL45+HFPYHfpE3jfQtsG6CkTbCj9Vtbuw6TImkQR4oHHKIXCKh0gkkmxlf5hESWuhrxRXaN
	CmW6tdggHtJSQDA7itdHtYO0IxNEQs1Us26ZKR/P9Z2xEmLa3rcKv1QN8R5lJnVqaS5MHUyfH0b
	ZcYnFHgET4x9KnTSR2MpJFEzjDSSPOb8v6r5BqOvabV5A9cbMDMItqEUaQEkRyoDrjP3BncCEQt
	jB/M+ZkmsyDiubhTIKgOyU60lJ+dDsb+Qfw9Aywn4LsARc8PPuqAMKNfSLm1DIC7VOBWk7wNkDq
	vnNhb17bR5vYu4P/9E3G4/E45U3kO2fseFyOigBiqbq6NbPIsqUbjn1UzSJW0wsuLDy7QwBjpBb
	D2HQbn1o90yFvpjeZAO6qEvC7BEkV5HcEvJycygNOjfU0BF9srRTQrcV4ZLI7IgFSad5BBB8AW2
	g0q+8gOwijRx+XaZavO2quTaxynqA0EO0YZVX+Wk17sDsRW3lHYlbLJ6K8xSyCGDrVMK8UK2gMQ
	a4YrpTS4F248GW3+Qz5J/
X-Received: by 2002:a05:6000:2201:b0:4d1:fd7d:27fb with SMTP id ffacd0b85a97d-4e0f7d609cemr3152305f8f.5.1796825211688;
        Wed, 09 Dec 2026 06:06:51 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm6377160f8f.28.2026.12.09.06.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:06:51 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Olof Johansson <olof@lixom.net>,
	Jeff Garzik <jeff@garzik.org>,
	linuxppc-dev@lists.ozlabs.org (open list:LINUX FOR POWERPC (32-BIT AND 64-BIT))
Subject: [PATCH v3] powerpc/pasemi: Remove pasemi_dma_alloc_buf() and pasemi_dma_free_buf()
Date: Wed,  9 Dec 2026 15:05:47 +0100
Message-ID: <20261209140558.84970-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Remove pasemi_dma_alloc_buf() and pasemi_dma_free_buf() as these
functions are not used.

Fixes: 8ee9d8577935 ("pasemi: DMA engine management library")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
v2->v3:
  - shorten the commit message

v1->v2:
  - remove the functions instead of fixing them

 arch/powerpc/include/asm/pasemi_dma.h   |  5 ----
 arch/powerpc/platforms/pasemi/dma_lib.c | 31 -------------------------
 2 files changed, 36 deletions(-)

diff --git a/arch/powerpc/include/asm/pasemi_dma.h b/arch/powerpc/include/asm/pasemi_dma.h
index 712a0b32120f..bb2c347dfec2 100644
--- a/arch/powerpc/include/asm/pasemi_dma.h
+++ b/arch/powerpc/include/asm/pasemi_dma.h
@@ -505,11 +505,6 @@ extern int pasemi_dma_stop_chan(const struct pasemi_dmachan *chan);
 extern int pasemi_dma_alloc_ring(struct pasemi_dmachan *chan, int ring_size);
 extern void pasemi_dma_free_ring(struct pasemi_dmachan *chan);
 
-extern void *pasemi_dma_alloc_buf(struct pasemi_dmachan *chan, int size,
-				  dma_addr_t *handle);
-extern void pasemi_dma_free_buf(struct pasemi_dmachan *chan, int size,
-				dma_addr_t *handle);
-
 /* Routines to allocate flags (events) for channel synchronization */
 extern int  pasemi_dma_alloc_flag(void);
 extern void pasemi_dma_free_flag(int flag);
diff --git a/arch/powerpc/platforms/pasemi/dma_lib.c b/arch/powerpc/platforms/pasemi/dma_lib.c
index 1be1f18f6f09..d6ce553c53bf 100644
--- a/arch/powerpc/platforms/pasemi/dma_lib.c
+++ b/arch/powerpc/platforms/pasemi/dma_lib.c
@@ -336,37 +336,6 @@ int pasemi_dma_stop_chan(const struct pasemi_dmachan *chan)
 }
 EXPORT_SYMBOL(pasemi_dma_stop_chan);
 
-/* pasemi_dma_alloc_buf - Allocate a buffer to use for DMA
- * @chan: Channel to allocate for
- * @size: Size of buffer in bytes
- * @handle: DMA handle
- *
- * Allocate a buffer to be used by the DMA engine for read/write,
- * similar to dma_alloc_coherent().
- *
- * Returns the virtual address of the buffer, or NULL in case of failure.
- */
-void *pasemi_dma_alloc_buf(struct pasemi_dmachan *chan, int size,
-			   dma_addr_t *handle)
-{
-	return dma_alloc_coherent(&dma_pdev->dev, size, handle, GFP_KERNEL);
-}
-EXPORT_SYMBOL(pasemi_dma_alloc_buf);
-
-/* pasemi_dma_free_buf - Free a buffer used for DMA
- * @chan: Channel the buffer was allocated for
- * @size: Size of buffer in bytes
- * @handle: DMA handle
- *
- * Frees a previously allocated buffer.
- */
-void pasemi_dma_free_buf(struct pasemi_dmachan *chan, int size,
-			 dma_addr_t *handle)
-{
-	dma_free_coherent(&dma_pdev->dev, size, handle, GFP_KERNEL);
-}
-EXPORT_SYMBOL(pasemi_dma_free_buf);
-
 /* pasemi_dma_alloc_flag - Allocate a flag (event) for channel synchronization
  *
  * Allocates a flag for use with channel synchronization (event descriptors).
-- 
2.53.0


