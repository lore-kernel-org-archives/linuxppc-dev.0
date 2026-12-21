Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F69F606A332
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 10:34:23 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtF4F0ck1z3bSK;
	Mon, 21 Dec 2026 21:34:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797848029;
	cv=none; b=e1EA9Tav/tbs/Mwf2qwryaDF2mCrVJ/kd15xklYctc8DQh4ueOhpnZswEOZaLs4b+a/9dgbD5MYp/cQ9zeqPI0t1PXuaZUuzecfEo4lnWxtmSY1PSfv+T3lUjC41mEUjIVULIR7FMFHRA792NMxOJSQXehQASms03jDCT71BsnawaRahcAzDvN8kle55aUSoCahP+yw8aTOJtz2i9PH9xyIjk3/s0qaic13VZSpap35gPHGndcScUxwp0j8zmhCxd7StK7g+yUUGB7JyxfRfYkEnKFvWCpoO1RxipYHBD4a5YUdONnsGLrBwXrJQsNLyPboaT2YJ1upkjsldb0SETg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797848029; c=relaxed/relaxed;
	bh=bYJgonK6icbsw9vpmpCSihuEBqlaKY9lHjgOgijIhE0=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=KAJLRFryE37qNBvXQ4IP/5IykWqU+rZNNZEFcfUKDd7MinICpgfkB8XvU+7tv8tw5VpjyCMXLcS4DrhpJIJML73AXyCGg9dtClZ2/qafomBM7+BVuFzcn5q4rRxpUtBsZoBB51FUhg/104AZQwwmwwMGeIgM+1rIFmnfLxyA7owSu9JSPjBbl2HQxyby77i+e84ul0fqgnF5CjWRV12OJAXpOHtKEUcKOww6SGszeZBtnwt6xphjvjBKsScKPeqph2kXRxVZbuF6aXFvMlJLPmrx8089Y7dggLH6OZHFEvifJ6sDCYVKZutQPOHENzMBZNF9EwPKudn88ICRkgHXMw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn; spf=pass (client-ip=159.226.251.21; helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=lists.ozlabs.org) smtp.mailfrom=otcaix.iscas.ac.cn
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=otcaix.iscas.ac.cn (client-ip=159.226.251.21; helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=lists.ozlabs.org)
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtDcX0Gd9z2ybQ
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 21:13:47 +1100 (AEDT)
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S4;
	Mon, 21 Dec 2026 18:07:48 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/boot: add "memory" clobber to MMIO helpers in io.h
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542786.438758.15642953234060751385@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S4
X-Coremail-Antispam: 1UD129KBjvJXoWxCF1DKFWkCr4kJFyfWryDJrb_yoW5Ar4kpr
	WxK397Ka1v9rnrXF9rtr45ZFyrK3W7JrykXFs3uw4kuF1UXr18ZryIyF4Ykrs8Jr1rZayq
	yFWfC34rAFsxXaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmvb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxV
	Aaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCj
	c4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1x
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF
	4lIxAIcVC2z280aVAFwI0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUv
	cSsGvfC2KfnxnUUI43ZEXa7IU5vNtDUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The in_*() and out_*() MMIO helpers in arch/powerpc/boot/io.h execute
hardware ordering instructions (twi/isync or sync), but omit "memory"
from their inline assembly clobber lists. Without "memory", the compiler
may reorder non-volatile memory accesses (such as DMA descriptor updates
or ring buffers) across MMIO reads and writes.

The kernel counterpart DEF_MMIO_IN_*/DEF_MMIO_OUT_* macros in
arch/powerpc/include/asm/io.h, as well as sync()/eieio()/barrier() at
the bottom of arch/powerpc/boot/io.h, already include "memory". Add it
to all ten helpers to match.

Not build- or runtime-tested on PowerPC hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/powerpc/boot/io.h b/arch/powerpc/boot/io.h
--- a/arch/powerpc/boot/io.h
+++ b/arch/powerpc/boot/io.h
@@ -14,14 +14,14 @@
 	int ret;
 
 	__asm__ __volatile__("lbz%U1%X1 %0,%1; twi 0,%0,0; isync"
-			     : "=r" (ret) : "m" (*addr));
+			     : "=r" (ret) : "m" (*addr) : "memory");
 	return ret;
 }
 
 static inline void out_8(volatile unsigned char *addr, int val)
 {
 	__asm__ __volatile__("stb%U0%X0 %1,%0; sync"
-			     : "=m" (*addr) : "r" (val));
+			     : "=m" (*addr) : "r" (val) : "memory");
 }
 
 static inline unsigned in_le16(const volatile u16 *addr)
@@ -29,7 +29,7 @@
 	unsigned ret;
 
 	__asm__ __volatile__("lhbrx %0,0,%1; twi 0,%0,0; isync"
-			     : "=r" (ret) : "r" (addr), "m" (*addr));
+			     : "=r" (ret) : "r" (addr), "m" (*addr) : "memory");
 
 	return ret;
 }
@@ -39,20 +39,20 @@
 	unsigned ret;
 
 	__asm__ __volatile__("lhz%U1%X1 %0,%1; twi 0,%0,0; isync"
-			     : "=r" (ret) : "m" (*addr));
+			     : "=r" (ret) : "m" (*addr) : "memory");
 	return ret;
 }
 
 static inline void out_le16(volatile u16 *addr, int val)
 {
 	__asm__ __volatile__("sthbrx %1,0,%2; sync" : "=m" (*addr)
-			     : "r" (val), "r" (addr));
+			     : "r" (val), "r" (addr) : "memory");
 }
 
 static inline void out_be16(volatile u16 *addr, int val)
 {
 	__asm__ __volatile__("sth%U0%X0 %1,%0; sync"
-			     : "=m" (*addr) : "r" (val));
+			     : "=m" (*addr) : "r" (val) : "memory");
 }
 
 static inline unsigned in_le32(const volatile unsigned *addr)
@@ -60,7 +60,7 @@
 	unsigned ret;
 
 	__asm__ __volatile__("lwbrx %0,0,%1; twi 0,%0,0; isync"
-			     : "=r" (ret) : "r" (addr), "m" (*addr));
+			     : "=r" (ret) : "r" (addr), "m" (*addr) : "memory");
 	return ret;
 }
 
@@ -69,20 +69,20 @@
 	unsigned ret;
 
 	__asm__ __volatile__("lwz%U1%X1 %0,%1; twi 0,%0,0; isync"
-			     : "=r" (ret) : "m" (*addr));
+			     : "=r" (ret) : "m" (*addr) : "memory");
 	return ret;
 }
 
 static inline void out_le32(volatile unsigned *addr, int val)
 {
 	__asm__ __volatile__("stwbrx %1,0,%2; sync" : "=m" (*addr)
-			     : "r" (val), "r" (addr));
+			     : "r" (val), "r" (addr) : "memory");
 }
 
 static inline void out_be32(volatile unsigned *addr, int val)
 {
 	__asm__ __volatile__("stw%U0%X0 %1,%0; sync"
-			     : "=m" (*addr) : "r" (val));
+			     : "=m" (*addr) : "r" (val) : "memory");
 }
 
 static inline void sync(void)


