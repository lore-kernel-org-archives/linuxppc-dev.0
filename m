Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A3A606A325
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 15:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=EE2eSwLf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmqWg5Kdzz2ygm;
	Sun, 13 Dec 2026 02:05:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797087951;
	cv=none; b=kK55wkM3jjo8iU+gdFYSxc3Reuj+TfXGJxKdjq0VKctogF14f02rnopxFR2h/0IJSDaTZADl7xBhR6JDBc5J9yhEpEex1gsxudgGPXXJTel+eE4bs55ueZ7/Y7V9kmYbiaJdQxgbax56dA4crpv9kXushCr4z1D+UOPSczGdRl2/G3eTkFck7LfiPK86VbxNCITanezLPRoxAcPVS3UcJerTYM51CJXaKsiU5V4IH8/sUkGGdSjVRPt+sTD63AaPE3optaicOucBlqW9WU3FesLw5z0iIjlaQKTzejMyBJhiqzX+Ezm7qMTG7zy9E3VnakKCBP9unhwP0vq1Cqfmhg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797087951; c=relaxed/relaxed;
	bh=tmG1nOEoIPVRQwCEguini3ZG35nsTMqGXptTWSkWLVQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=ZtPMk4olphy8jycTlXT+Bcleu1L/wlE3bbHhZi+Ty9OZjrsOKgzRTwJzOJmEvLaEODn1rzOQqo3nPXK79BvbP9f9scBsbraCZYStrjGRKcpHx11uU9H0YGMjak4TrTOtpzewrDkMevh3uPU0OceTvwCHTVws8A1/VNpTohPX+H2AOBhzbcMHBdcDDvjKE+KsXD0Mv1L1LTPU6RLUiVrpm55aK+f5Ih4YLrqnkqda0Txe3ir93J1osOQ6UXieti9aRsxunLYuXhcjD2gObrfx4bYd9kT9PIY/s+xR5c+DrYx+jo6zHhZ6RHTg7Rf+Zb4TA82Ce/mpc1iBF+1LPf1Zmw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=EE2eSwLf; dkim-atps=neutral; spf=pass (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=EE2eSwLf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmqWc3TPqz2yf5
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 02:05:47 +1100 (AEDT)
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b06d024;
	Sat, 12 Dec 2026 23:05:40 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Kees Cook <kees@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] virt: fsl_hypervisor: initialize lists before misc_register()
Date: Sat, 12 Dec 2026 23:05:40 +0800
Message-ID: <20261212150540.3853554-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26ac9cfe403a1kunm0310827512109e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTR4YVhgZGR9NT0gaT09KTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=EE2eSwLfIZyRBgdjXlTpbH9jKn8cF4+4x+wcbFYHCZ0ljpqg6rp1yxLCkuyXb85qSWe1j3sdeGBSWPCXvuFEZ3/0WQ3IegdnOulgEpeuw3KaCsf6TpGXxoL+4dAggx9Uck5BU1UTBqycobE7aKSjl/lPfeocNsbiZWE/k8Kb+p4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=tmG1nOEoIPVRQwCEguini3ZG35nsTMqGXptTWSkWLVQ=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fsl_hypervisor_init() calls misc_register() before INIT_LIST_HEAD() on
db_list and isr_list.  misc_register() creates /dev/fsl-hv, so the
device can be opened while both lists are still zeroed .bss.  The
first open runs fsl_hv_open(), whose list_add() on db_list trips the
NULL next pointer:

 list_add corruption. next is NULL.
 kernel BUG at lib/list_debug.c:27!
 Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
 Call Trace:
  <TASK>
  fsl_hv_open+0x9b/0x110 [fsl_hypervisor]
  misc_open+0x1a0/0x1f0
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  do_syscall_64+0x116/0x5f0
  </TASK>

Without CONFIG_DEBUG_LIST the same list_add() writes through the NULL
list head and faults as well.  Move both INIT_LIST_HEAD() calls before
misc_register(); they have no failure path and no other initialization
depends on their position.

Fixes: 6db7199407ca56f55bc0832fb124e1ad216ea57b ("drivers/virt: introduce Freescale hypervisor management driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/virt/fsl_hypervisor.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

Tested with a QEMU guest on a v7.3 kernel with KASAN and lockdep.  The
driver was built out of tree from the unmodified v7.3 source, with
asm/fsl_hcalls.h supplied as a stub and a test module installing a
/hypervisor device tree into of_root; a kretprobe on misc_register()
held the load for 1.5 s, and a process on the second CPU opened
/dev/fsl-hv in that window:

- unmodified driver: list_add corruption and the BUG above, 3/3 runs
- with this patch applied: open succeeded, no report, 1/1 run

The source builds with no warnings before and after the patch (powerpc
cross build with W=1 V=1, mpc85xx_smp_defconfig, gcc 13.3).
checkpatch --strict is clean.  On master b3b75d4f18c4 the order is
unchanged and the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/virt/fsl_hypervisor.c b/drivers/virt/fsl_hypervisor.c
index f472c94806da..fd47b55ab1de 100644
--- a/drivers/virt/fsl_hypervisor.c
+++ b/drivers/virt/fsl_hypervisor.c
@@ -824,15 +824,15 @@ static int __init fsl_hypervisor_init(void)
 		return -ENODEV;
 	}
 
+	INIT_LIST_HEAD(&db_list);
+	INIT_LIST_HEAD(&isr_list);
+
 	ret = misc_register(&fsl_hv_misc_dev);
 	if (ret) {
 		pr_err("fsl-hv: cannot register device\n");
 		return ret;
 	}
 
-	INIT_LIST_HEAD(&db_list);
-	INIT_LIST_HEAD(&isr_list);
-
 	for_each_compatible_node(np, NULL, "epapr,hv-receive-doorbell") {
 		unsigned int irq;
 		const uint32_t *handle;

