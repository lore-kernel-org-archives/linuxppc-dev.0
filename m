Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E05606A330
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 21:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lDjgNadM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh4Bg6Wc1z2xQD;
	Sat, 05 Dec 2026 08:19:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796388293;
	cv=none; b=MqglqSayRDWqbuo/yzh8iz+QnMZ3K7BnKhePOvoFE/gmYc53VmyUjyQaLSFb0iVGd2eKViIabaGclBAUNDlCNIvVe21S0xfqcemYkOXU+WiHZB4n1naSyVI10pqvSA89HRBxz6J1wkq3Td5JUA8C3zwHygqop1R+h1PxrUkFWAfNp+Lc8C8e4CgnvDAfehtXHN84oC3h4CQqe+JWTZ0tuA7mxCzhofZez1KbVO0nbrYkbetzHyLAev81HsVBXOabR+ZPQuFRGHjxxOKXXGwAtSYxLm1ekmaXHXTgJmLCUAHGD+iMyS25oydpebm3g3Zzn0SNKl6sy5K25pXDcFxe2A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796388293; c=relaxed/relaxed;
	bh=oP/Fuj5eLGC0maJrRaXs4ytIMuW98eHxojKJwyl2VME=;
	h=Message-ID:From:To:Cc:Subject:Date:MIME-Version; b=KlmdPapSaskX3R1QyZxrtNRXRgKJqq7vOhavCLh5VSWn1wyz4L/9EsgrQ5p+tgsE/MqK4TC2lwm/UOy25HAVLpPM/9c9KgcCeFy2scOGsOp3EKjmUAzEH0/AZpEhx9jDfK/mktElm1iYFHt74fglujopkVzpVwjdCA41k7abMTSLkcv4P15xbYvgNodZLTjC/DKAjrnA84u4QLJeh/dD3SrStHqrFg3cqcmGRHlJqF45EwDEIm9Fb4p9RR9MseL0Ndoa9W0sV3eM3gJwKzTOrKZjhKQtJzKajbmjwfMQE5Vr+RdpNyiLGPAZKBMEyOms2RTdmSJOx/xQveCXM9GdHg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com; dkim=pass (1024-bit key; unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lDjgNadM; dkim-atps=neutral; spf=pass (client-ip=162.62.57.252; helo=out162-62-57-252.mail.qq.com; envelope-from=2522445001@qq.com; receiver=lists.ozlabs.org) smtp.mailfrom=qq.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lDjgNadM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=qq.com (client-ip=162.62.57.252; helo=out162-62-57-252.mail.qq.com; envelope-from=2522445001@qq.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 255 seconds by postgrey-1.37 at boromir; Fri, 04 Dec 2026 23:44:49 AEDT
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgrmd5YKGz2y2J
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 23:44:48 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796388284; bh=oP/Fuj5eLGC0maJrRaXs4ytIMuW98eHxojKJwyl2VME=;
	h=From:To:Cc:Subject:Date;
	b=lDjgNadM9vXMwUJnBlLX/19aGHEVaaydvU9iDJ0rgLJxfez4i5alwCIQwFVGhWK+g
	 rVoSs90gnyxllfR5Kd/mjVbA6o+tr9w9YXPiRO0HWGR4I/a8Wdcpe+fnxXhdDj3tUi
	 u8Hd1TXKUHHqqfJtDk/CKBPeLOQcQEmWDnqb2Xzg=
Received: from LAPTOP-A8STVENV ([117.147.101.125])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 9320FE20; Fri, 04 Dec 2026 20:36:50 +0800
X-QQ-mid: xmsmtpt1796387810tzyqy64iu
Message-ID: <tencent_916651711436EA3FB7229259B356CA4A5D08@qq.com>
X-QQ-XMAILINFO: MhK4DKsBP06iCKEVt+JvROn6r2xyBRulJzixk/Gr99PGxhULshfzAhyvvRo/BO
	 RwUBqcNO2onlyPx0TlKRkWrPCVWoSgd2iBrA5WnTlFfYsCJCLFLSbWkALxq0u0HICS/AVwEt8JAq
	 R8U40SP9RI8g8pabn/oepiNyGyrcUn3oQv/CEmvu+eRC/qfc8hLgSzD5hBsK8NW6lp0p3RjHuB01
	 RxqG3X+l+ATKFn2aUFfHDnwO5sH+XoUnoS1QEnACVtvxixKCntcBpG91sW1bkoYV9/rPu4ofUh9t
	 9TxjtUJ15xmcLpkWa73MflizGthJKvoST6lGdjbak++Xm7nETjtP8UH/fryY3RQU7f2B5unyKeCs
	 n+yAQdrwx9icsaTXtHx8BcCbz75iLC4ipRELpobfVwlD2auAftlHXCQMMJwBwJvrDVjJY1rXkn4K
	 43jyY1TJB36MkQ1T92nYPkjYh2XqaOVdkcG4c21Gnhn/t2jSK1ZB7me1gGvr9OWjSFnBx4PTXnbF
	 hOGTNfU5dvAy4N42gyfyj6UWhzf7osKeklRdKAoGj4zd5uDthqvBYz2pkBoQzqqlmP2+kKZGFESE
	 OLnzUKMrlib+2S/eh+5UaWMoVcZhwisddXNZR/NfIDrHZVL3FDmhGvWfJ5UNqxFxPCeHo5kfzGNZ
	 gZ9Q2EgP/wWlJuDQ2jBEPvRzOzt1cj1sXqpljZuEtcfV3jyZPmblG6hR7AYUmtGI+/Djnnhb2ukR
	 tIbIPzgV3QPuCqYVCB8faASByM7ikzMkMPQyv3QcQsN3HV0JCk8Lps0F3eTevyRF1EYMqe7gr0ca
	 kwkNep7+bk2sIpc8QjBn4Xe8FbFvznKY5RFTlrHLfudZjpH1uZh+9/uFAVFmo7pFpk1mEiVG4r6u
	 3nzmChX0K8qug2PprJRdp5+O++KxSBEAILlGcijzTuqfIj5+hbhBpFBsjNCRCf4td3gZZaI9OllE
	 mwtI3dWfvOdTa8+OWyUQrh6aBA22fqmeiyc9q4RNe4D57OuIs8ctSVxMnhJa070QVQlQwYXsvcH/
	 wh9Zxe8g==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Yuwei Chen <2522445001@qq.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] powerpc: fix device node leak in proc_ppc64_create()
Date: Fri,  4 Dec 2026 20:36:49 +0800
X-OQ-MSGID: <20261204123649.383-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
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

proc_ppc64_create() calls of_find_node_by_path("/rtas") only to test
whether that node exists. The lookup returns a reference, and the
pointer is discarded on every path after the test.

That call replaced a machine_is() test and never dropped the
reference. It was later moved from proc_ppc64.c into this file.

Save the node and drop the reference once the existence check is done.

Fixes: 9dabbfbab312 ("[PATCH] powerpc: Create /proc/rtas, /proc/ppc64/rtas if RTAS exists.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 arch/powerpc/kernel/proc_powerpc.c | 4 +++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/kernel/proc_powerpc.c b/arch/powerpc/kernel/proc_powerpc.c
index d083b4517065..80e2e70e9ab2 100644
--- a/arch/powerpc/kernel/proc_powerpc.c
+++ b/arch/powerpc/kernel/proc_powerpc.c
@@ -93,6 +93,7 @@ __initcall(proc_ppc64_init);
 static int __init proc_ppc64_create(void)
 {
 	struct proc_dir_entry *root;
+	struct device_node *rtas;
 
 	root = proc_mkdir("powerpc", NULL);
 	if (!root)
@@ -103,8 +104,10 @@ static int __init proc_ppc64_create(void)
 		pr_err("Failed to create link /proc/ppc64 -> /proc/powerpc\n");
 #endif
 
-	if (!of_find_node_by_path("/rtas"))
+	rtas = of_find_node_by_path("/rtas");
+	if (!rtas)
 		return 0;
+	of_node_put(rtas);
 
 	if (!proc_mkdir("rtas", root))
 		return 1;
-- 
2.53.0.windows.2

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29


