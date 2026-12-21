Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7035D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 10:34:46 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtF4j1DMfz3bTj;
	Mon, 21 Dec 2026 21:34:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797848029;
	cv=none; b=EQQDUTaZRW7kvnRrSi6iXfr1VFVlUVJzXFlQPihwk/CGQGx6jP2nQtTNtKsK1Wm51BU2ZxPK9LR37OekBGCOzfqwq4gb6/t43gW2F6bZCTS/GIBjh95zY1YlPsHmttLTrH+GMGzibtnm5zRZE4omP5WHKu3RnmBPcPsB6FRhm3mC69pTVNfQVx5ezu+adpG2O+sdtChiXfH8ZkziwxYAy4g6fFP4cg3uV8ZsCHg00EzMB6z8HImSbesJu9SdXxiIzWuuLIuO++hxsDGQe/cjxo/pOMp8Lo1VPUrJB+dcoRrNzrOdHUsxjHZ55cyMDmfL/mGYc1swP0mI4yT0+1lrtA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797848029; c=relaxed/relaxed;
	bh=ypMwQpEsIK2qwXXCr/Vx6Wk4XtQoAHp4txdqb0lQtKE=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=IDTJxwj2181wZ8zpLrHu3h3ELtTGPii6m+BEm5SVHtTXfuobnTFmaViGVa/oDWDoaj01KsuPC46GvssvQlNx0cYKtnPonppDj50ey+dZ8kO2w5Ddxbdde0zZN1UKG8j8C+N2EyEsokWHRcuAL1v6lOVtxqBPX8/xGuPtqRei1mGNOP5rOlDCvrFvRCguwHGqh2LMaX7dCDCAZ5dZqftIVm9yl+8hAcGo5hHfYiOBhPctfvZrQo/KBi1AEBkfs329zZzc6XwsE3dxCE8l2MFVjTeQLSOizV1A8SWTtdoBrzKvyVOsl5wwAUhLNzzqnsmjIMHBOALzWBLkvEtVq487hw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn; spf=pass (client-ip=159.226.251.21; helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=lists.ozlabs.org) smtp.mailfrom=otcaix.iscas.ac.cn
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=otcaix.iscas.ac.cn (client-ip=159.226.251.21; helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=lists.ozlabs.org)
X-Greylist: delayed 346 seconds by postgrey-1.37 at boromir; Mon, 21 Dec 2026 21:13:47 AEDT
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtDcW3h7Kz2yY1
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 21:13:47 +1100 (AEDT)
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S5;
	Mon, 21 Dec 2026 18:07:51 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/dbell: add "memory" clobber to ppc_msgsync()
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542786.438758.13907689221729560639@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S5
X-Coremail-Antispam: 1UD129KBjvdXoWrtw45uw1rtrWDWr1DtF48Xrb_yoWDGrgEka
	1Iya1kCws7WF48ZrnrA3WfGFyj93yxJrZ8Kr4Iqw42yF9xZryxAa1xJ3WxZw1jkw1Ivrs3
	Ga4FqrWDCaySkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb9xYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r1rM28IrcIa0xkI8VCY1x0267AKxVW8JVW5JwA2ocxC64kIII0Yj41l84x0c7CE
	w4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6x
	kF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2
	z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIY
	CTnIWIevJa73UjIFyTuYvjxUyTanDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ppc_msgsync() emits PPC_MSGSYNC followed by lwsync after taking a
doorbell message interrupt, but omits a "memory" clobber. Unlike
__lwsync() in arch/powerpc/include/asm/barrier.h, the compiler is free
to reorder non-volatile loads and stores across ppc_msgsync().

Add "memory" to the clobber list.

Not build- or runtime-tested on PowerPC hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/powerpc/include/asm/dbell.h b/arch/powerpc/include/asm/dbell.h
--- a/arch/powerpc/include/asm/dbell.h
+++ b/arch/powerpc/include/asm/dbell.h
@@ -45,7 +45,8 @@
 {
 	/* sync is not required when taking messages from the same core */
 	__asm__ __volatile__ (ASM_FTR_IFSET(PPC_MSGSYNC " ; lwsync", "", %0)
-				: : "i" (CPU_FTR_HVMODE|CPU_FTR_ARCH_300));
+				: : "i" (CPU_FTR_HVMODE|CPU_FTR_ARCH_300)
+				: "memory");
 }
 
 static inline void _ppc_msgclr(u32 msg)


