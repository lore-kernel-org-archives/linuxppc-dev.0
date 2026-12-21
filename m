Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D65B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 10:35:05 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtF540bgJz3bSw;
	Mon, 21 Dec 2026 21:35:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797848029;
	cv=none; b=NuYfKIZexBiys2KHML0ClB4QugbMgPe4Lr+lvenf3vU3NuzOR6qAwsszEg0MwRA37wBbe1tUnD8EBwEPWFPCieCflbbkKfVikzUII4LFGKnLgnljoRVYsuiou36sW3cGRcbeqNKv6N7Bmx/PR97Wn3qMgbjvN7Rp3bNpRUkFqWlI1gha2J6HRjZah/iKzTvUbw7uWrGrkgiqhg2E3y2mfXi+38OzY/6DfAp6vS7x9XQLex1EMCC7V+XwijnRC4evuJe+J7knUVWKdGxdEozYkClDJDyl065tvx/1hVfHwIyxcduZyMNELS3Cx+UrkDpG85K3NDGMqMbdmjJeQcp/mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797848029; c=relaxed/relaxed;
	bh=qnXQYZehq/InkegJLZwqtViLRYt2TEzyqssqstmpvSI=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=b/4loOdKHv9uI8SALYXi2fotUbHHXGp4PN2StU2Vnryb6sPolzOZKxGjqkWxG207NGgCqyZ3PM/xCcXMnotA0Ig5vN/rkXALDOkOMEk97gINU73XJSOfTSGbuv8Y8ah+vPA24njwve00njhp6zSRT9gmU4ILpPHNAN7957omNXXuHQtTxLlJwNsOr014Wu1bRPM85+TOn6QCIEooiCNmLA3uf6FkHoVP1J5Y5OUK+ww7jwtBKQvQkv6OAIP8DyCDZw6i9p41CZ1epmiDrgAamqMHMWGCXm2Bo4Ddbha/8sle5iSKyaiILwGONBWuFSc97egrze/7Vh/SlS2CAIlqAA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn; spf=pass (client-ip=159.226.251.21; helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=lists.ozlabs.org) smtp.mailfrom=otcaix.iscas.ac.cn
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=otcaix.iscas.ac.cn (client-ip=159.226.251.21; helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=lists.ozlabs.org)
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtDcW3j4kz2ybK
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 21:13:47 +1100 (AEDT)
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S6;
	Mon, 21 Dec 2026 18:07:54 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/code-patching: add "memory" clobber to cache-sync asm
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542787.438758.5085458909128796548@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S6
X-Coremail-Antispam: 1UD129KBjvdXoW7Xw15Kr1UCF4DuryxGw17Jrb_yoWfuFg_Ga
	10ka4vkr9rKrWxZayDtF1UGrs2v3y7Zw4j9rn2q3W7Awn0qr1DZr4aqFnrZF1DtryxGFZ8
	AF95Xrs0y3W0kjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbB8YjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW8JVW5JwA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv
	7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x
	0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC
	6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWw
	C2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_
	JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJV
	WUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4U
	JbIYCTnIWIevJa73UjIFyTuYvjxUyTKuDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__patch_mem() emits "dcbst; sync; icbi; sync; isync" without a "memory"
clobber (unlike mb() on the error path right below it). Add "memory" and
explicit volatile so the compiler cannot reorder surrounding memory
operations across the instruction-cache synchronization sequence.

Not build- or runtime-tested on PowerPC hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/powerpc/lib/code-patching.c b/arch/powerpc/lib/code-patching.c
--- a/arch/powerpc/lib/code-patching.c
+++ b/arch/powerpc/lib/code-patching.c
@@ -31,8 +31,8 @@
 		__put_kernel_nofault(patch_addr, &val, u64, failed);
 	}
 
-	asm ("dcbst 0, %0; sync; icbi 0,%1; sync; isync" :: "r" (patch_addr),
-							    "r" (exec_addr));
+	asm volatile ("dcbst 0, %0; sync; icbi 0,%1; sync; isync"
+		      :: "r" (patch_addr), "r" (exec_addr) : "memory");
 
 	return 0;
 


