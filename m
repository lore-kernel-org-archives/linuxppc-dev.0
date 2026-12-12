Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB82606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 15:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h1oSSCRb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmqPs4sgJz2xjQ;
	Sun, 13 Dec 2026 02:00:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797087649;
	cv=none; b=i++Woc5YtxJArNCanPWBluftBDB3KItCoaVXccACA9U+vEjImO+VqXE2yIpY7hKhqWAlYzGN/mfSIxUWxd9z8+lBSSo5q3dKo+y9yBrJ2UCUdIqhimDJzQd/s/gsj5llTxdWaFiIbjLihm68m3WyKIIoQFtsht07wbTP7FJiRFoCBR3+ZUzLU9uvTDhGisCUgYYkNbmsNhW3tMC41LFBdyiAaa1wdhGurHs5gwfiN5xMWnb5R9VnoiGtKmRBxz4nNRc+a8hM67oG9rTe6/faUqu9hEWkcBqrwp+IXFeVCxxyvyLKw85vCdjO1FdqhlsuXJjjwa+n0SkTdXM8jQmTVw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797087649; c=relaxed/relaxed;
	bh=tmG1nOEoIPVRQwCEguini3ZG35nsTMqGXptTWSkWLVQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Y7C0L33r1hVh4GlSLAUcXc3qYYM5GyZUrdzEZxd4TMXjO0Ko4FnEN/9Ta+FttlurihmoU9tmDn965gnsggF5UydYbGgTAxdgUt03noyKI/c8ldENDkSSh5G2cGSjMFa0sbqJo9VsutFWkDL5L1pHcTBMY2iWWM7Gp+Mgh36JVoUKn6YW5bC1oRrm7fa5TpXC1tT8AiY4AcfksummJDYTyX7Pr4cgEq46LU9CSOJRyo9l6e6q3G3+faBaqSkJu7g1bypEz55i+OeOKQja558wlJCC6E4e3xliDJmvxyMa3z2fwNndgcLibEgdRN36iCok3TXauKnI9XXmDZn8M+O/Mw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h1oSSCRb; dkim-atps=neutral; spf=pass (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h1oSSCRb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmqPn6h9rz2xfX
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 02:00:43 +1100 (AEDT)
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b061899;
	Sat, 12 Dec 2026 23:00:35 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Kees Cook <kees@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] virt: fsl_hypervisor: initialize lists before misc_register()
Date: Sat, 12 Dec 2026 23:00:32 +0800
Message-ID: <20261212150033.3832595-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26ac5261b03a1kunm32ef0ca6120d4f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0tOVk1JT0MeSRkaS0xDGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=h1oSSCRby1dIwCFjlZTxeCdi53yjMuhSSklXDt5G7eaDKRIUk9FU66+qskxjwTKnUyaDnL1dZj94c3xZtKnFGh514SB0n5yM+iRUOZOuoh1SZLA7d8av+zqBoLenG1qzSDPZGy1pTTCUeZYrr70ZevBw8t3Ug+miwL2+1zo+sQ4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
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

