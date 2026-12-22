Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF22606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 22:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=W8po5ctx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv8tm2yrDz3bjG;
	Wed, 23 Dec 2026 09:29:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797978560;
	cv=none; b=hhffZIoTx8U5il4ccI5Z7OnwWE2pjcnlsCmgCxAWNiFoxeboh3MfHlWgv4CPLr24mGqQNg2fmJkmEOExPu5NXu99Q5XgCs6SzoyZFjoQDnBEfxK2yG4WHGhLNpTT/pKLiYnRjoG63DQC2rqsyr/KZ0Fo+seXhB63cGTg1LMPFJt+2X3QVISZ7M7GLLMM9rklAWMo1WXzBCc2XZMWzytrbTz260ld2ZCyGmKzBEuEb0TQijjMzKWU/hNNe+/cE3Jzx1oPmj+q2wt0s2F6fRT6z45FNMd5s/0vxVe024akqL5stGwqAV+m1d24RLQVuJ5XvwQLDzHbfwDHUos7C9/vKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797978560; c=relaxed/relaxed;
	bh=IT1Wvw0kx7vY6hGsPFtfoGQ2IAhkVDyl44hdcZjWuMg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=GukAHYENRYVbiTkdhpfr6Mlvrtr9GfVHq/Y8XnfDv/fzmM58s5Rpru30XLBCs8tLpyy4vQnh99dcWT3h4qdZkg28JYNs2Y6JAI5004k78+SQPXBM/6XU+3bKWCpP3WP1omMdtvv4ktoXIfEkLN2dYpD7npxAe2MIITxqiKkGM/cZEi5846sKRBhyFo013gVYXu9u3hhk9FREl8Wup2SDMk2tf6A0IPmnteuW/f1Wah/rGTGs/kVYFUvIbVQhXv8LtNrWR4SiK2Ts3u08pRF4WslX36W77LyydyI/g35lFq9CRdVzbMe2mbFGXIBSFq4SFEu8ajATbKd+XiBFqxgtzw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=W8po5ctx; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=W8po5ctx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102c.google.com (mail-pj1-x102c.google.com [IPv6:2607:f8b0:4864:20::102c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv8tl1TQdz2yMl
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 09:29:18 +1100 (AEDT)
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso667528a91.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 14:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797978556; x=1798583356; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IT1Wvw0kx7vY6hGsPFtfoGQ2IAhkVDyl44hdcZjWuMg=;
        b=W8po5ctxHIxefhJpKpKftNzhMRSrqaaMz3d4wgiOeQIW5a1SqjUR5UPBdanXut2C1A
         Y36RzGb4e6blEi2UwiTdVfkheB2OGmJnO3tzu1aQgG8iSL07ZtlrtGWqqrEJmR7PwExx
         Yj+L4gn5Lh+aWqIdvUB2J12NovqtButaPwwEpRmUb2uGgePWQ1asO7fbINFcg/Nl8Smv
         7+YUk4HYSlqTE3ydoMl56kRchFxH9mwk/mZqEYDq1wt/bUgTCz6OTXZKacDfc1nuwhwt
         3id7tfvkkq0CyZ5YN9PdnfPDngeJFc5EejyttzRrLp8Kbv7jleeGkp2LIzbrcavvfV3n
         iSUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797978556; x=1798583356;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IT1Wvw0kx7vY6hGsPFtfoGQ2IAhkVDyl44hdcZjWuMg=;
        b=Udj8GFmA1sXQ72/51U7yZkOMxaXYGJV118hknRvW4AhzujmYt1XbtrBt297UWNRKvU
         QAPT5ME9VeO/+je7tIjJZK4wOCyuTGnlfYzAM3ksnWakWBakHhfRc+a8pfdgjOQ6QU6G
         Xh2+vq2laxHG6hOJe8pbLxDMBR/dTTiJ2usle5x53JmOkhYzYUSp2A3ALmickzFYl0NX
         TnLAMdLZNrHSCap8gBKJQBMJ0fZmlMSX0k9e89kPPCq854De+I5jxsq9mX1ChsPW+wUz
         H04VoOx2+2bZU1LfXoVWPABr9iNbMgybOSRk6S6Lh5syloNWMQOMaFuWC0nskfKOF0z8
         7NYg==
X-Gm-Message-State: AB4q+uFgx3wdt1cbm7spcwS8lq1Tu4Nj2nQscSg7EfMjIQEPeLFyVxp8
	2UtLMoRc9LpCRRHw+P1av8LsDO38Nb5aZc3n2fdR5shWEjW5Qv/goUkzqPE8ujsb7/fTRBKZCRI
	P2exlA88=
X-Gm-Gg: AZFdTZeDBokXOCRvNqQFcvsAafLTNB8ejjx0ze3zp8GemoIXT+ysJzN+dp+1hLip4DO
	dLFLTf3CN/z0PqBFuUrPgYL6yTswA9MExT/tKJkJRkQzRAltGmKGarPI9xXVYmNG5Msu6dkmDNq
	ZH8QfDNHDKWK3t0uoqWWdV2Zin8W07y6BbHKU6AL7XAsP8Vu883mo1aa91qtjNKR5Y4upFYFP6N
	0E3dWToDFPprUYAWxUkF7xznwuJ6100S32L1Mv2b9Jmm4Sf0FyuLsQWmXpdXxk6BSwU0zh+qFFN
	JomG14hFnZ9+QHHTFLdv5Au4QRYMFs7x94G2JQd0rZ9WqVWkbE/H7Lgdv/P3nojWtCmMFZiOumh
	+9vKnXe6abfog1vpvP0kuHHAXDM+EXuZTy1h7CTA42UkGo9nzhrmtiHY3/9xVqMMdIIN7bxa2OM
	aMU7OiEejkqX3KeN6Lxyx7aj0JJoQHbo7Gp5GC4yG491h67wYzYSae03KDcD3ZywGZzT6Gpd51J
	wLXY8y7FWh0a2ESu4eusWXH0e2wy13BVVFFYGMEjUu8dtXbI8KcWdwbz9wCU9mTLDY/3XvK59S7
	bfLMn8zJB15JIGoDf1O7kOnEIibSfTdMrpj5m0+4JN1IIlWNpjkhDdDQuKfkH/OC3dZqwS/1qIR
	eUlJiKJaw86nTT4RvZRcnBuuLojOkzuvFQXpv7ShkdjsiSlhX0c5f8Q2rJtCoDuFv2EnBfjanbq
	+XaUfyCiIfZdpAFcg0
X-Received: by 2002:a17:90a:d890:b0:3b9:7f98:ba1f with SMTP id 98e67ed59e1d1-3bbbb8dd4f5mr3204050a91.52.1797978556352;
        Tue, 22 Dec 2026 14:29:16 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db565easm11523537a91.3.2026.12.22.14.29.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 14:29:16 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH v2] powerpc/io: Use machine word accesses in the I/O block operations
Date: Wed, 23 Dec 2026 09:29:05 +1100
Message-ID: <20261222222905.35380-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

_memcpy_fromio(), _memcpy_toio() and _memset_io() access the device four
bytes at a time, also on 64-bit. The two copy functions fall back to
single bytes for the whole block when the device pointer and the memory
pointer are not both aligned to four bytes.

Access the device one machine word at a time where the block allows it,
and only require the device side to be aligned; the memory side goes
through get_unaligned()/put_unaligned(). On 64-bit, a block that starts
or ends half way through a word gets a four byte access there, so that
no part of a block is accessed in smaller pieces than before.

A copy to or from an unaligned buffer, which used single byte accesses
on the device, now uses the same accesses as an aligned one. That is the
only change on 32-bit.

The order of the accesses is unchanged: ascending addresses, an eieio
after each read in _memcpy_fromio(), and the mb() at each end of the
block. On 64-bit a pair of 4-byte accesses becomes one 8-byte access.

The cost of these functions is the number of device accesses, so this
halves it on 64-bit. amdgpu saves 32 MiB of VRAM with memcpy_fromio()
while probing a card that needs long memory training
(psp_v11_0_memory_training()). On a POWER9 (Blackbird, Radeon RX 6600)
that single call, measured with the function graph tracer during boot,
takes

  before   12.22 s
  after     6.11 s

and the display comes up that much earlier.

On 64-bit, callers that use these functions on a block of registers
rather than on memory therefore see 8-byte accesses. I found two, and
could test neither:

 - fman clears a register area with memset_io(). It gets 8-byte
   accesses already on arm64, through lib/iomem_copy.c.

 - The ocxl global MMIO sysfs file reads an AFU's registers with
   memcpy_fromio(). ocxl is powerpc only, so this is new for it. The
   driver has 64-bit accessors for the same area
   (ocxl_global_mmio_read64()).

fsl_lbc's suspend code and lite5200_pm save and restore registers this
way too, but are only built for 32-bit.

lib/iomem_copy.c is not used here because it has no barriers: it would
drop both the mb() around the block and the eieio between reads.

While here, _memset_io() now builds its fill pattern from the low byte
of the value, like the byte stores at the unaligned ends already do. The
pattern was wrong for a value above 0xff.
Signed-off-by: Trung Lê <8@tle.id.au>
---
v2:
 - Add a four byte access at each end of the block on 64-bit, so that
   nothing is accessed in smaller pieces than before. With v1 a 12 byte
   block at an aligned address went from 4+4+4 to 8+1+1+1+1.
 - Drop patch 2/2, which removed the eieio after each read.
 - Commit message: the EEH sentence was wrong (Arnd); say what does and
   does not change in the order of the accesses; correct the list of
   callers that pass registers.
 - The timings are from v1. For that block, 32 MiB at an aligned
   address, the loop is the same.

v1: https://lore.kernel.org/linuxppc-dev/20261221232105.3275-1-8@tle.id.au/

 arch/powerpc/kernel/io.c | 78 ++++++++++++++++++++++++++++++++--------
 1 file changed, 63 insertions(+), 15 deletions(-)

diff --git a/arch/powerpc/kernel/io.c b/arch/powerpc/kernel/io.c
index bcc201c01514..fa2f6badc768 100644
--- a/arch/powerpc/kernel/io.c
+++ b/arch/powerpc/kernel/io.c
@@ -16,6 +16,7 @@
 #include <linux/types.h>
 #include <linux/compiler.h>
 #include <linux/export.h>
+#include <linux/unaligned.h>
 
 #include <asm/io.h>
 #include <asm/firmware.h>
@@ -125,26 +126,45 @@ EXPORT_SYMBOL(_outsl);
 
 #define IO_CHECK_ALIGN(v,a) ((((unsigned long)(v)) & ((a) - 1)) == 0)
 
+/*
+ * The block operations below access the device in ascending address order:
+ * single bytes up to a four byte boundary, one four byte access if that is
+ * needed to reach a machine word boundary, machine words, one four byte
+ * access if at least four bytes are left, and single bytes for the rest.
+ * Only the device side has to be aligned; the memory side may be unaligned.
+ */
+#define IO_WORD	sizeof(unsigned long)
+
 notrace void
 _memset_io(volatile void __iomem *addr, int c, unsigned long n)
 {
 	void *p = (void __force *)addr;
-	u32 lc = c;
-	lc |= lc << 8;
-	lc |= lc << 16;
+	unsigned long lc = (u8)c;
+
+	lc *= ~0UL / 0xff;
 
 	mb();
-	while(n && !IO_CHECK_ALIGN(p, 4)) {
+	while (n && !IO_CHECK_ALIGN(p, 4)) {
 		*((volatile u8 *)p) = c;
 		p++;
 		n--;
 	}
-	while(n >= 4) {
+	if (n >= 4 && !IO_CHECK_ALIGN(p, IO_WORD)) {
 		*((volatile u32 *)p) = lc;
 		p += 4;
 		n -= 4;
 	}
-	while(n) {
+	while (n >= IO_WORD) {
+		*((volatile unsigned long *)p) = lc;
+		p += IO_WORD;
+		n -= IO_WORD;
+	}
+	if (n >= 4) {
+		*((volatile u32 *)p) = lc;
+		p += 4;
+		n -= 4;
+	}
+	while (n) {
 		*((volatile u8 *)p) = c;
 		p++;
 		n--;
@@ -159,21 +179,36 @@ void _memcpy_fromio(void *dest, const volatile void __iomem *src,
 	void *vsrc = (void __force *) src;
 
 	mb();
-	while(n && (!IO_CHECK_ALIGN(vsrc, 4) || !IO_CHECK_ALIGN(dest, 4))) {
+	while (n && !IO_CHECK_ALIGN(vsrc, 4)) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
 		eieio();
 		vsrc++;
 		dest++;
 		n--;
 	}
-	while(n >= 4) {
-		*((u32 *)dest) = *((volatile u32 *)vsrc);
+	if (n >= 4 && !IO_CHECK_ALIGN(vsrc, IO_WORD)) {
+		put_unaligned(*((volatile u32 *)vsrc), (u32 *)dest);
+		eieio();
+		vsrc += 4;
+		dest += 4;
+		n -= 4;
+	}
+	while (n >= IO_WORD) {
+		put_unaligned(*((volatile unsigned long *)vsrc),
+			      (unsigned long *)dest);
+		eieio();
+		vsrc += IO_WORD;
+		dest += IO_WORD;
+		n -= IO_WORD;
+	}
+	if (n >= 4) {
+		put_unaligned(*((volatile u32 *)vsrc), (u32 *)dest);
 		eieio();
 		vsrc += 4;
 		dest += 4;
 		n -= 4;
 	}
-	while(n) {
+	while (n) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
 		eieio();
 		vsrc++;
@@ -189,19 +224,32 @@ void _memcpy_toio(volatile void __iomem *dest, const void *src, unsigned long n)
 	void *vdest = (void __force *) dest;
 
 	mb();
-	while(n && (!IO_CHECK_ALIGN(vdest, 4) || !IO_CHECK_ALIGN(src, 4))) {
+	while (n && !IO_CHECK_ALIGN(vdest, 4)) {
 		*((volatile u8 *)vdest) = *((u8 *)src);
 		src++;
 		vdest++;
 		n--;
 	}
-	while(n >= 4) {
-		*((volatile u32 *)vdest) = *((volatile u32 *)src);
+	if (n >= 4 && !IO_CHECK_ALIGN(vdest, IO_WORD)) {
+		*((volatile u32 *)vdest) = get_unaligned((u32 *)src);
 		src += 4;
 		vdest += 4;
-		n-=4;
+		n -= 4;
+	}
+	while (n >= IO_WORD) {
+		*((volatile unsigned long *)vdest) =
+			get_unaligned((unsigned long *)src);
+		src += IO_WORD;
+		vdest += IO_WORD;
+		n -= IO_WORD;
+	}
+	if (n >= 4) {
+		*((volatile u32 *)vdest) = get_unaligned((u32 *)src);
+		src += 4;
+		vdest += 4;
+		n -= 4;
 	}
-	while(n) {
+	while (n) {
 		*((volatile u8 *)vdest) = *((u8 *)src);
 		src++;
 		vdest++;

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.56.1


