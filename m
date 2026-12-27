Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F155606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 13:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KmAtXdkE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jy03W6kVrz2ySg;
	Mon, 28 Dec 2026 00:01:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::431"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798376503;
	cv=none; b=GBKaPRKMneJ5kvocj4sBOwzzp2Xc2Aen3VpwvLEq0cRKQBqM3MsciGLkXzX3XtxRvPuTWAmaxrNKgcRPBXhgiLe6HkRgz7z4F6T+wuvnkE1E+lydvlDY+QG3pSWxi3ocXRJhR1f0FZssw1A1A4O3PRumLoBeRxStp7ETewXgUN20jBRyrGgdlz38rVFEc5g8IGqi4+s/4G7fdVl9cCN+l4gWEnlDJU6aDrz661djMp3MRZTCwHrayWinqcgDfoER/jsY0JWGcvTSo927v0Vhnvtm8K0THMzTUs+R8AlwC6Luo1D8zrYlY8xLJBz+8a4UV3nBUuMYOEnV/JdXwr+ufA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798376503; c=relaxed/relaxed;
	bh=h77LrqQUGIJZkQv1cx/M2hoH3r1QRNKd2zR3I9rxT4E=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=U3QznOG1vFYl1v9bBFQw3B6ojrfw0Pi+lgyFTZ2AYCwHtiPyx0eGFIIUy7QaodIaFawXlrCnDvlzR8z8ZosU/mBbhpX0DMnF76mTu0KqwGAKM5tH+5mKLeGMyMK5JPl8/A6knUJudpkRN5xiIhoEl24KJrTfZrdtSjgnljPpRMwp0N2OKn3l53v1Y0tS+3JffulGx/b7OJXyGUFnZ5UDQg0Uq7Rp72dKTGG7GBZingCVfBsxATWVL1Jdrc3MBIqzJs7sCxtjrFH1Cr3Om1VsJT22lVG1r6SlBfyf0Q07z3tqrcoQ8h8b7UBFFBEkmxbKi2y5yAsrozDP/1huI7rzeA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KmAtXdkE; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KmAtXdkE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com [IPv6:2a00:1450:4864:20::431])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy03W09BHz2xly
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 00:01:42 +1100 (AEDT)
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2856785f8f.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 27 Dec 2026 05:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376499; x=1798981299; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h77LrqQUGIJZkQv1cx/M2hoH3r1QRNKd2zR3I9rxT4E=;
        b=KmAtXdkEyYNx7LjB8KSKsmNSeH8iqnr/2O8b/c60bqOSnV/BFcB6AbniL1W7ijHG8f
         vutTZ+vAgeZurBjToE6Xp5FmhoWMYnb5RgBgwYWjUI+m6CRX8UOqSQuPSLMh3C4zvTI1
         CpEDjvOpm5IarprROgRJAwD5x1JWfkteb+b8nLKyBdgZxC21VhzUkYqMQONCREmpxuHj
         seNlgHUqGtRXoXoOhQsuxSjarkcJ9LoV38QwGGUXnrgvR+RCEuAASEgHoUycX//URPHw
         YSTkMy4VTsR+23RSEVjkwyHji9GWGJlU7y9OU6SMn1YMSM6VhWxO+GYB80iai8/uUsOp
         4kcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376499; x=1798981299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h77LrqQUGIJZkQv1cx/M2hoH3r1QRNKd2zR3I9rxT4E=;
        b=mbM2TzVp6fGbNSak6nOt29mxHYp0sVBGVJbJWdq1sKrAF9yu2LjOxOAKrGVmJUjTzP
         VNr3UMsbUn6kHh3f60WvLmxlmzhxfTVzVerttF69TCAjPSOaqW7Q97xAUA/V30CAMhgp
         mkABC+iRh5x+3obbPd9iNS1HZQZitwTYbxzJDP2Lou60kNx5n9+VbY6CPlIHiIxangnV
         ROD0wfw8rVaa2k5xpK3CLdhmrbC7sZlkoIK3IXMyR287DdLSV+bpsef8cPxY53/DnPYQ
         PuvLWkyW/PgdLrSOeD2m096P2p/JQtA9aGWuvJvohp6GWgF/2omvVOd4Wtaavw9PCgx8
         h7Ww==
X-Forwarded-Encrypted: i=1; AL+hErHTuDoc+ulTTSaLtMHc0WTVr3gb7BLDwiL0p2LhGt7R+W9H8OrzaX6Ll4LFGcxSoOm6/SVDnuQbiEmpvhg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHbZFal0ll1pwX+EHBY6Mq7v8um3tBB2U5ZZ7jpSjO0qpJWDDVb
	gbvMi82fPeZkkk8+Fm+P7TsPN48dFpV+8xvTVJzNlXCbS0bpODUbO9DOYmdEalHGqY8=
X-Gm-Gg: AZFdTZf3FwEnWY0jbRVC60jJxu9ShpGfSpXewBUrHqkY8EoJDYivJpSvONLS1FFohN3
	BeBwrEwCIZeKNffy28zIJP/cfhoCxXYMwVz2OZ/jIFxql5abBaVgrinSNh89nsyg9x77Q9lvlOE
	TK0RlRLINTLzwVXGL7VdAnVqYmiPnlKg3VPFSKUAcWimAy5RQyXYFXDzelN1TXXT9JclR6/DqYP
	2ZTTNJZkiz2rrNJnAOPhjei4T1CpVaakV3NjI881/c7i/rHfm+osaqwPLeosFzylPqAJsShHvyS
	M6Yx9oopfDT75FuHjIxOnnRF6Kz1B6DY1v6C12t79OehsbaaEjXxe3dYtSGJRCHEBJ9VSPDFnAi
	k08/zyZGGSSd5EBWzedgSNw4rxtevRryc/eJuyxZ6RQy5icPBF0onxj+J30xWb5O7X4MJCeBXSc
	c4q7dl7Q2HwSor65zrKQjoXNlkCVYFiX3Jt0yStlw1dcgd3XQoTPMc4Tyw5Wor1ls14lKULnqjC
	mtIc9G6fOZB3RIwHJCF/1I58sSqsh92xt/lnrl40QWRa5ogWfm4Xq92qq/Vs9TujI1kzTlCe/YO
	nc6QauvAWthhoYmWp2DeS9VtY3lF6T5NQ7XN2oLEorNzBbkJ/I00gvEE0OfdQp5qhVM16exOioC
	Eb2p2DQ1H0aUK8QykxR3yyr1fSoOWS5tlPb17XdSCVLmWd1mB6x0hcR22vTw4ODIMjKGccMBqRP
	Oj+Cza53dk05uFr+CbdpI3IDr1GQLGSMZcJOgbs8xBTyVdwd/LM6b9lQ9t918dgaMQa/NudwIIE
	tKROK7V2wCLI7ZNijqtRqU=
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr22419821f8f.23.1798376499385;
        Sun, 27 Dec 2026 05:01:39 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm55905933f8f.56.2026.12.27.05.01.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 05:01:39 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/64e: Update IVPR after moving the kernel
Date: Sun, 27 Dec 2026 14:01:38 +0100
Message-ID: <20261227130138.31242-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a 64-bit Book3E kernel copies itself to physical address zero, IVPR
of the boot CPU still points to the exception vectors in the original
image, and the handlers run from there as well. This code misses all
later patching and its memory can be reused, so the kernel can crash.

LOAD_REG_ADDR() used to read the final address of interrupt_base_book3e
from the GOT. It now computes the address relative to r2. When
init_core_book3e() runs right after relocate(), r2 still points to the
TOC of the original image.

Move the second call to init_core_book3e() to start_here_multiplatform,
where relative_toc() has updated r2 for the final kernel location. Do
this even with CONFIG_RELOCATABLE=n, since the kernel can still copy
itself to address zero.

Fixes: 754f611774e4 ("powerpc/64: switch asm helpers from GOT to TOC relative addressing")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Found in QEMU (ppce500 with an e5500) with kernels loaded at 64 MiB. A
relocatable 6.18.68 kernel (the OpenWrt config for QorIQ boards) crashes
at its first access to user memory, because the page fault handler in
the original image does not have its static branches patched. A 7.3.10
kernel (corenet64_smp_defconfig) boots, but with one CPU it crashes when
a program fills the memory. With this patch both work, also with two
CPUs.

I also built relocatable kernels from the commit in Fixes and from its
parent. The parent works, the commit does not boot, and it works again
with the same change. I did not test on real hardware.

 arch/powerpc/kernel/head_64.S | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/kernel/head_64.S b/arch/powerpc/kernel/head_64.S
index a54f6f979..af9c2c54e 100644
--- a/arch/powerpc/kernel/head_64.S
+++ b/arch/powerpc/kernel/head_64.S
@@ -633,10 +633,6 @@ __after_prom_start:
 	LOAD_REG_IMMEDIATE(r25, PAGE_OFFSET) /* else use static kernel base */
 1:	mr	r3,r25
 	bl	relocate
-#if defined(CONFIG_PPC_BOOK3E_64)
-	/* IVPR needs to be set after relocation. */
-	bl	init_core_book3e
-#endif
 #endif
 
 /*
@@ -957,6 +953,11 @@ start_here_multiplatform:
 	/* Adjust TOC for moved kernel. Could adjust when moving it instead. */
 	bl	relative_toc
 
+#ifdef CONFIG_PPC_BOOK3E_64
+	/* Set IVPR now that r2 points to the final TOC. */
+	bl	init_core_book3e
+#endif
+
 	/* Clear out the BSS. It may have been done in prom_init,
 	 * already but that's irrelevant since prom_init will soon
 	 * be detached from the kernel completely. Besides, we need

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)


