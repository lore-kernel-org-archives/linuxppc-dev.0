Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CF5606A325
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwFRz9g/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfGFM4W4Hz3fHy;
	Wed, 02 Dec 2026 09:45:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796165143;
	cv=none; b=HI4bv8Upe/dTSnsUPiQ2IQpiEQ+npqMvfzOw9lTRymAvwIJWCT/20PeBefnFDX+d/LoteGjkhcGcwyOnQJOGhpScoBebqQ0hcRe0nD/26xcTXSzpEx4OzosCPA2tZGSJ9sGSBorRXdRO9KGdyxD9nfUDo2JCsQa8T+d78jShXpepclw0GfCetNCthJ5DIgW+LdyDON5fP4sTez8zASRhdzVl0nGxZqhDp8sm2pWue1iLZkfh+3ldytb4ZZ6wkc+26x822SpTalvCXD7XvN05Sly5MmW30oTIbMRDd4EnYL+D5MLA9/wvlt5w4m2I5h1CUVTU2Z66Pj5Abn/4jPkcqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796165143; c=relaxed/relaxed;
	bh=A19lfRG/SCZ9U0AELlgPs0I5XpI/wM2LxZrOksW4slY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=ULXJtVPSw5nOPshP9Ygz0nKjM6ikTU7DlS5CkwYlseQAo1NXlop7L7x8SORRNoakBrcq5u98uEBWbWiByGT7sK6TVwc2dWkHaW4+ZpA/PxPTCI4GVY9a953Lq9StmZlVXHsKHkiSZs3FdWst7mr+swSOF6eZ4EOCjX3PpuoXYBHcOpFTy2Lwa7n9hc3jL6TGkioT/BsG5qZoN9itrr5UtEsaR7XhjyUoEueua0yClcrE7j8QSPyNWAWU8z+VWg6prOMvFRVz0QbVqySpeCV53vpMzMuS7+gnIOwZYIoWtncKeF7FbrtpfBKuS5whCMaBo2viuuX8qXEiBi3T1vP8pA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwFRz9g/; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=julianbraha@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwFRz9g/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=julianbraha@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com [IPv6:2a00:1450:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfGFL1gPFz3fFY
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 09:45:41 +1100 (AEDT)
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5496434f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 14:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165138; x=1796769938; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A19lfRG/SCZ9U0AELlgPs0I5XpI/wM2LxZrOksW4slY=;
        b=HwFRz9g/Qrl16HDK1GlSdXkk8j3qGnnSzdo3bTMCH9aHpy1PfgV10MYfqT2sKwCZGk
         WN3rMlUMG03BjwRF9VsG5ytq98kqWujlRu533I5aUIbT4OnNOv4DT42OOH+JftxuGy09
         tQvkD9poAmUgKpLkCXF+gYveDD/b4x5KyVsfXcXdk1+QHriI4toIk8XmklXjjxSQofvJ
         Prh23c3Qv03dLCTCgqBfTZaw7FHb87ekrZ1vJ/7WXWq5mXn7c5BCvHhx8SIrprySPqjE
         An4cT5MyYiw0AdI0W3usbVTQyqYRTdhZBC4uSjnicR1linepQ0HTJXKs8ZGEzbrb5TPI
         rElQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165138; x=1796769938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A19lfRG/SCZ9U0AELlgPs0I5XpI/wM2LxZrOksW4slY=;
        b=f3QgKX9E0mZPmpIdF725bvAmqOjNtJD2/CJ52KdFbFTMOq+zBtGJKox/sVWDaMR4Oh
         9FWUhQaP1eruZ+x4n7weiUMw8TulYnAudBBQ19tA9yuXCZy4o+AFUaTospXDeoio5sUj
         OU14ZvIj70z2HNGeSbjvegG627H4AiqQJK1otFXyVayq0YJLHCp3o4Zi7NmIqNmoHRze
         Qeikb+bkLR81h+kpKVA1cjmsv1Df6DT8cRefXs1Xg0mXI8wtf8pd/d4YXHHnvUmZnoYl
         Ob93QlC64q0Iu2CThWPaijarkXhraVa5tixYGjSiwO8vRkJMAVz/kT0PV64G8K4EamA1
         fx7g==
X-Forwarded-Encrypted: i=1; AL+hErGAyp2ix88nugu51hUVZEH3poy4hhNrYIwJkWmBnG9kSGwl70nYJpH37MdmedyD4WjROYcF+aJM4GicDP8=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z++xo+LtkgnDrQTdWDd5WSZg4pHYdCzZT9QGbhhz0Ckro5r/tXQ
	JHamSRN4aTF0DGUwUdNSdEHOa8yVDdq1NyObEeD1yh9MQKOYWZyYwgww
X-Gm-Gg: AZFdTZdz9RCiFLGjCJ4+9L/QjbuCvGMlp2lST7ZSdORZd3PsayZGqh1yzVx55Z9c8rY
	vtV6OqsvTHfRvrKWJR+ocx//zN4azHoVm7025CgKeNpW25qLd7XSvkWj1zSNk3n06qo7+BDKcX9
	eLzLWJ5+7j/2W4bZ8THe6sWNye1R43SWgRJlQAM/o4itggpgrkcaXhP593ygvFgZrUnVBTJNJ1R
	YcvM0UMOX9oX6x8QUxikldXm8Eg0yph/vjC9+YBZsaBr/CBQUeCEYbj5A0MQCwrd2sifOzbKUuy
	qUJjXbLVDyUB1uSgGalZPoCGxSUEqrc+3spX1pc2bv2SLGQbp5ZMbBWqCYLg7ZSNeWnt03fCy24
	QQ2Zs9luQuYAA5+pncu2ZZ96T2aMYSze+5WF8TMa03M3tl7JAMxFm/7I6up6CjKiCsNpaFPDoM8
	U+TKD3hDE6mIZUbLUepEumpD7g0e1uysHcMm0dktjHx7mnjAZURzVHybSq41hTlg/2A48fHVfT6
	oAAf9LCjgBvTjlPg1X0UvQDCsPWjn+sJaJ7+sLxgTi1a5FmKstVXRHfToRAWLPAXve1Vcvz5Cn4
	l2jO2/Fd6OdG5OQQHHA8UACjEtUAeN/6JWMbvn+vzAMrxdY2YuOoMTnvNCbDSZdlgoYNdcU3h3A
	VZ1apWbsJLq4nfIYA4Q==
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr55750105f8f.41.1796165137738;
        Tue, 01 Dec 2026 14:45:37 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf62f7sm72876406f8f.13.2026.12.01.14.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:45:37 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: maddy@linux.ibm.com
Cc: mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [RESEND PATCH] powerpc/Kconfig: limit the PPC_85xx DATA_SHIFT range to STRICT_KERNEL_RWX
Date: Tue,  1 Dec 2026 22:45:35 +0000
Message-ID: <20261201224535.1812143-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On PPC_85xx, enabling DEBUG_PAGEALLOC without STRICT_KERNEL_RWX activates
the DATA_SHIFT range of 20..24, but since the PAGE_SHIFT default is
outside the range (12), kconfig adjusts it to 20, causing 1mb alignment
instead of 4kb. However, the larger alignment is only needed for the
separate kernel permissions provided by STRICT_KERNEL_RWX.

Since PPC_85xx uses page poisoning for DEBUG_PAGEALLOC and does not
support KFENCE, let's restrict this range to STRICT_KERNEL_RWX.

This out-of-range default was found by kconfirm, a static analysis tool
for Kconfig.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/powerpc/Kconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index c3b6cd655606..09e6027389b2 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -896,7 +896,8 @@ config DATA_SHIFT
 	default 24 if STRICT_KERNEL_RWX && PPC64
 	range 17 28 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PPC_BOOK3S_32
 	range 14 23 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PPC_8xx
-	range 20 24 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PPC_85xx
+	range 20 24 if STRICT_KERNEL_RWX && PPC_85xx
+	range PAGE_SHIFT 24 if !STRICT_KERNEL_RWX && PPC_85xx
 	default 22 if STRICT_KERNEL_RWX && PPC_BOOK3S_32
 	default 18 if (DEBUG_PAGEALLOC || KFENCE) && PPC_BOOK3S_32
 	default 23 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PPC_8xx && \
-- 
2.56.0


