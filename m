Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA94B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 23:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SCXhTA7Z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtZ5K5pjdz3bjc;
	Tue, 22 Dec 2026 10:21:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797895285;
	cv=none; b=WSJ7e/EWyw1sAGiUeuj/ZOr7n10YMGYvHdKQ1qIAfPPjq4nWJiNfRRBM2KOQo21PiaqLD+h84Sp1JZ0nWSyShE+Wk4Fm8iiw1eT9xZh7+PEwx6+304oMV/wIwioFlKQVimLtH4OKXj98V9fpBLc4oQMo7m6BBUD91gsIP0TViYCgUsPy+/oxcGhNHBGX0WGph4A8wvi7aqgbyy4HxCSCr6UNJ7r2WDjrMlU8hLcjiqOifdyOtIP7LqyTs9wmQSNT68Of72an++YXXsPwxN01vTKRLnlJRZWrURNtAREHS/9L+SfB5jet0+TuHwegKU5RSlcaVjj+AyFY0U9OMA/G8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797895285; c=relaxed/relaxed;
	bh=0vzuHQsJESL614eZKJ67cW+2ZRWl10ntrwSGGl5fS5U=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=LA0bg09cnLHHnS4szzedgdrhWl7iHeQMdALixlssWR2EvDUaf6GvvIMa82Q69998oAXpfCnR9D34WEthcM5dp3bZHXq+rPMqwy8p+45hgzWk9cbgy+20AIej5ZaRm95CkA2YMwct0xB7WG/MPqsx4PmPPQ7lFC/NtQrnno8nz8uBPhv3gZknZ94rwdphUAUf64JFL5os3axN7914bzHgwIwxNYVce2uWEnjJKMF7ZEdV7V3GZbBun3ETmOp/v+CkpynzF1cEduLZ4fc9uDR2RBph3irI0Bj18T07Xwg01xT+hQQJIT6bnYMgGAGtvdpSp71iSf9Q0zRW1ts3sgmfag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SCXhTA7Z; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SCXhTA7Z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com [IPv6:2607:f8b0:4864:20::632])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtZ5K0nmQz2yfN
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 10:21:25 +1100 (AEDT)
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f715e64388so1474905ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 15:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797895283; x=1798500083; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0vzuHQsJESL614eZKJ67cW+2ZRWl10ntrwSGGl5fS5U=;
        b=SCXhTA7ZJpIH6oJ0Swbi4km4i/rRPtw85+I9W+9pOL+fU9S2BYpYoRRT0ZsvaLf1QM
         F/saSZQA4I8Psm7iChCg+zWrRbvvhioGUNnC/k3zlb1fa5tTK3YjkAxQ/W8JaY5lCiFo
         cfzNV8o+oLjKuSODmTFkrh4Qwfgb115GVzvZubbhxcdThXm7/WHg6CZGK8EJDCxr1NBb
         RukGmqe7yBK4e5Ib2wVyRW0+uX43zP5LDbZSWsEirWAP1rXJ08m1KLZoUja/ynEXDArn
         9A01jd2MJ+JMLrcYN9g9j1KfEj1TqlX+0Kder0yvT2/OXaxwkOVmqsqGdCmYk5ZD2GUQ
         sV/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895283; x=1798500083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0vzuHQsJESL614eZKJ67cW+2ZRWl10ntrwSGGl5fS5U=;
        b=b4nd7ShaYuwLG3/QF/NeuYAF02eYzVu5ke018WmL8zw6igq73Nrt5P4od25vgZsWkH
         udf/ckeuEyTHQPSd+r1qHbkZvcmDFyKufNeAVP95xanGuNsDbEZ6y8WWFcJ9itt7CUQw
         X00lJq5jeu25bvmghr5sTj28PSIzv3XC29gcbL0P3k8Mp3n9baXaqbt9HqgsHdkmXb4W
         gmiWhkB3h+FyzlDFCFlp0F1Wzjfbmxdb9Dl2A/PF0VOVn5VX4qoLBBt6RdkWspftWCSD
         nzRwv0PmJUsGSt6JadqCEFOAyG7kzvZf9WfKZ+RF218j2KZR8O8jXI1vwuM3uUnQkvcu
         6OWQ==
X-Gm-Message-State: AB4q+uGW5Jb2TmzGGrWeaKucN2nGX6qnaIPvH7oTjGLxy+6U2J8E4VN9
	mFp59RnFngYl1FZJOzQqOgTLads9kAOocBuhcB4f379gQMxCLcndrHM/lAm9il/ZA6Q=
X-Gm-Gg: AZFdTZfx61l2vIEscrz0Skbq2Fb67cP91CMf3Ww+hosX43dGoNN8zy7prRJ7vC8SbJ+
	QV72+AptzT6vRDYSgLwJnHzi1uHJ+5J2bwbPOliI+kGXFY+iwPhmIn/3mXrUBS0FHvgc/KJhDnY
	JtDAh1gtEqNpRutK8StgqeguFZ7GDX50d6ZDWnBbiGsTZnQ1eD2cJcP9Iri15klx48jNoNQwSdX
	AbDGONtZUjsxOk+WHNk9cwRPJ2epW4mCcsmISbVLbtyWBZ+jLpaTSocD4N1nHUV78/vbf/SuZVN
	YUUDuyMi38WXw7CDVtpgBKAobGuS5CBwdXEfttJNcHwTBURfScAl28oiY280X7CUo0g7XikGolY
	DXZ+IoXAn+wHM8ccNW5VXb5iJrBPegSyO/bxLCvhFibziMEIoFF3h/FHIiinThnj0IVngVxW/9g
	UGbyghyOJzG3kjzWJDN9AITby5atxmjdufe0MsMZPYCi0DQs7Y10Qydd1vJa/MqSCF7C1+QF8vN
	lVqMZZEhDIznsrqyK6VpE5+QroR1Zlbi1mrAL/Tv29JDXAE8YktqF4XRAcfS5NsnR7k4/wIuOPc
	HsWP9L/vHDKTR6NMAGR/WOLSrQ4sqhZFtZLf01FnjvmQyjZa6+uYxT9ILEDP7V8js9fWRfk0dH8
	U/W357e54ALkuObM7TKiUVxxJ6hARzgYksAdHl1KHL/js2G8giQwGe2qwl1UOGOOyWWA1G/KcNJ
	6lfTHE7aDyKd8QxR8L878sn82MOCbCZMraQK4Z
X-Received: by 2002:a17:903:230f:b0:2f7:2f2e:4288 with SMTP id d9443c01a7336-2f7722ca1femr798855ad.33.1797895282993;
        Mon, 21 Dec 2026 15:21:22 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au. [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm54448395ad.32.2026.12.21.15.21.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:21:22 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block operations
Date: Tue, 22 Dec 2026 10:21:04 +1100
Message-ID: <20261221232105.3275-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221232105.3275-1-8@tle.id.au>
References: <20261221232105.3275-1-8@tle.id.au>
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
bytes at a time, also on 64-bit, and fall back to single bytes for the
whole block when the device pointer and the memory pointer are not both
aligned to four bytes.

Access the device one machine word at a time, as lib/iomem_copy.c does,
and only require the device side to be aligned; the memory side goes
through get_unaligned()/put_unaligned(). Nothing changes on 32-bit apart
from the alignment handling.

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
rather than on memory now see 8-byte accesses. That is what such callers
already get on the architectures that use lib/iomem_copy.c. The ones I
found are fsl_lbc (save and restore of the local bus registers), fman
and the ocxl global MMIO sysfs file; I could not test those.

Moving powerpc to lib/iomem_copy.c instead would be a larger change:
these functions are called through the EEH wrappers and order the block
against the surrounding accesses with an mb() at each end. This keeps
that structure and changes the access width only.

While here, _memset_io() now builds its fill pattern from the low byte
of the value, like the byte stores at the unaligned ends already do. The
pattern was wrong for a value above 0xff.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/io.c | 50 ++++++++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/arch/powerpc/kernel/io.c b/arch/powerpc/kernel/io.c
index bcc201c01514..03b194e6421f 100644
--- a/arch/powerpc/kernel/io.c
+++ b/arch/powerpc/kernel/io.c
@@ -16,6 +16,7 @@
 #include <linux/types.h>
 #include <linux/compiler.h>
 #include <linux/export.h>
+#include <linux/unaligned.h>
 
 #include <asm/io.h>
 #include <asm/firmware.h>
@@ -125,24 +126,31 @@ EXPORT_SYMBOL(_outsl);
 
 #define IO_CHECK_ALIGN(v,a) ((((unsigned long)(v)) & ((a) - 1)) == 0)
 
+/*
+ * The block operations below access the device one machine word at a time,
+ * once the device side of the copy is aligned to it. The memory side may be
+ * unaligned.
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
+	while (n && !IO_CHECK_ALIGN(p, IO_WORD)) {
 		*((volatile u8 *)p) = c;
 		p++;
 		n--;
 	}
-	while(n >= 4) {
-		*((volatile u32 *)p) = lc;
-		p += 4;
-		n -= 4;
+	while (n >= IO_WORD) {
+		*((volatile unsigned long *)p) = lc;
+		p += IO_WORD;
+		n -= IO_WORD;
 	}
 	while(n) {
 		*((volatile u8 *)p) = c;
@@ -159,19 +167,20 @@ void _memcpy_fromio(void *dest, const volatile void __iomem *src,
 	void *vsrc = (void __force *) src;
 
 	mb();
-	while(n && (!IO_CHECK_ALIGN(vsrc, 4) || !IO_CHECK_ALIGN(dest, 4))) {
+	while (n && !IO_CHECK_ALIGN(vsrc, IO_WORD)) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
 		eieio();
 		vsrc++;
 		dest++;
 		n--;
 	}
-	while(n >= 4) {
-		*((u32 *)dest) = *((volatile u32 *)vsrc);
+	while (n >= IO_WORD) {
+		put_unaligned(*((volatile unsigned long *)vsrc),
+			      (unsigned long *)dest);
 		eieio();
-		vsrc += 4;
-		dest += 4;
-		n -= 4;
+		vsrc += IO_WORD;
+		dest += IO_WORD;
+		n -= IO_WORD;
 	}
 	while(n) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
@@ -189,17 +198,18 @@ void _memcpy_toio(volatile void __iomem *dest, const void *src, unsigned long n)
 	void *vdest = (void __force *) dest;
 
 	mb();
-	while(n && (!IO_CHECK_ALIGN(vdest, 4) || !IO_CHECK_ALIGN(src, 4))) {
+	while (n && !IO_CHECK_ALIGN(vdest, IO_WORD)) {
 		*((volatile u8 *)vdest) = *((u8 *)src);
 		src++;
 		vdest++;
 		n--;
 	}
-	while(n >= 4) {
-		*((volatile u32 *)vdest) = *((volatile u32 *)src);
-		src += 4;
-		vdest += 4;
-		n-=4;
+	while (n >= IO_WORD) {
+		*((volatile unsigned long *)vdest) =
+			get_unaligned((unsigned long *)src);
+		src += IO_WORD;
+		vdest += IO_WORD;
+		n -= IO_WORD;
 	}
 	while(n) {
 		*((volatile u8 *)vdest) = *((u8 *)src);
-- 
2.56.1


