Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4729606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 14:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CF89ZMWn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkzM93gM2z308j;
	Thu, 10 Dec 2026 01:52:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796806824;
	cv=none; b=XbJUmrN0aN3etYxpfoJJIlQmq62iPu9AhZAD3smbRUH73PVG18mvgzh58amf32x3ZdL9yy/zmjYsJ/Ktsdw1AUKyxMzIdH9gYkAkpctZa1yZOrKBk9s3opCmClnTI4gXkxc6fF2Mf8FzlwdKgx4RgWmpjkcb2fHefAZN1v6wQ47xox0xgYi9pzCk/oCJxfF5WN80XvwrupYCCLMxfQ41if12Z+0w9H8gN7UgWk/qKTzUlKwnXOnjzOhv44yp3ZqZ4nX0eSbEwg+uAMCIE+nIHPmE+Rh9G0yE4Wg+Zvycn3mv2lY/WcStgdV4lJH+/2lP1Tz4gJsPWEgfbY5Zgw3K5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796806824; c=relaxed/relaxed;
	bh=3S+VGxALPfLsxkCCy4p2G7NTQguKAuD4nZebW8ldw/4=;
	h=From:Content-Type:Mime-Version:Subject:Message-Id:Date:Cc:To; b=SlIBKpwQ8SnQEcZJ2iRrfr3RZZWIvZWiJD2fzQdgUhTzisBeyDvod8qRK3uqfRcjsoJ33nKuT7b9aLtsyzIv+i0tt1+NdJVrhcMfKmxjpKLymVkE4X6hKO4G8MDwQ2PnGWNPPkztwjL4ZsdeVKXOXj70w8Ih40+C3nkAhjzMRBcVo9adLuSU1vMbD17aU408KFHLlyvHQxOoFitrxiIuFwd8d9FrKGMMc3ityvUo7eiwpPnCP1gTTzhplYKJfSBermlM7VsbGDqQzXl4rhYDgZSWoI9HDA64q+7JzUjRGJVgi6SimSVqzHG4OT8AQBMkr3NvUHngVL6895FK5d9rhQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CF89ZMWn; dkim-atps=neutral; spf=pass (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CF89ZMWn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
X-Greylist: delayed 305 seconds by postgrey-1.37 at boromir; Wed, 09 Dec 2026 20:00:20 AEDT
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkqYJ2jr3z2xyh
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 20:00:19 +1100 (AEDT)
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7049aaad3;
	Wed, 9 Dec 2026 16:55:05 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] usb: gadget: fsl_udc: release the IRQ before dropping the
 gadget reference
Message-Id: <2A01D6B8-CC32-440D-92D9-478B73705373@stu.pku.edu.cn>
Date: Wed, 9 Dec 2026 16:54:55 +0800
Cc: linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org,
 Alan Stern <stern@rowland.harvard.edu>,
 Felipe Balbi <balbi@kernel.org>,
 Peter Chen <peter.chen@nxp.com>
To: Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>,
 linux-usb@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25a0374aa03a1kunma0935c713b10a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHkMfVhpPSh8YSE9OSB1JSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=CF89ZMWnjelK532UBGUyCLe6AS8jzt369HalJuaitz95IhOWxiHai4B53OSBCf3Tdk6bhdbn32vJN2BBn8//Lq7uEUc+OsWlBSJGEyggg1i4oc14qObkh80Du3h8n3deS5miyRSIf3QOC14CUU2VjiO4SRFcBefyiFGd8n8i97E=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=3S+VGxALPfLsxkCCy4p2G7NTQguKAuD4nZebW8ldw/4=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fsl_udc_remove() calls usb_del_gadget_udc() as its first action.  Since
commit 3301c215a2bb ("USB: UDC: Expand device model API interface") that
helper calls usb_del_gadget() followed by usb_put_gadget(), and the =
latter
drops the last reference on gadget->dev, so the gadget release callback
fsl_udc_release() runs immediately and frees udc_controller.  remove() =
then
keeps using that memory: it frees status_req and eps, destroys the DMA
pool, passes udc_controller to free_irq() and unregisters the memory
region.  The request_irq() handler is still installed at that point and
reads udc->stopped, so an interrupt can reach the freed object as well.

KASAN reports a slab-use-after-free read in fsl_udc_remove() when the
driver is unbound.  An excerpt is included below the --- line.  It was
reproduced by unbinding the driver in a QEMU VM running 7.4-rc6 with
CONFIG_KASAN=3Dy; the object is freed by fsl_udc_remove() itself, =
through
kobject_put() -> device_release().

Split the teardown: call usb_del_gadget() to unpublish the gadget, stop
the interrupt and release it with free_irq(), release the remaining
resources, and only then drop the gadget reference with usb_put_gadget()
and wait for fsl_udc_release() to run.  This keeps udc_controller alive
for the whole of remove() and makes the IRQ go away before the object it
uses is freed.

Fixes: 3301c215a2bb ("USB: UDC: Expand device model API interface")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=3Dy) with the fsl_usb2_udc =
module
built out-of-tree from the 7.4-rc6 source and a stub platform device
providing the register page and one private interrupt line.  Unbinding
the driver gives the report below in 3 of 3 boots of the unmodified
driver; with this patch applied, the same unbind produces no warning or
KASAN report (1 boot).

A reproducer is available privately on request.

[    6.178337] =
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[    6.178340] BUG: KASAN: slab-use-after-free in =
fsl_udc_remove+0xf2/0x260 [fsl_usb2_udc]
[    6.178345] Read of size 8 at addr ffff888008f96658 by task =
init.sh/75
[    6.178348]=20
[    6.178350] CPU: 0 UID: 0 PID: 75 Comm: init.sh Tainted: G           =
O        7.4.0-rc6 #2 PREEMPT(lazy)=20
[    6.178354] Tainted: [O]=3DOOT_MODULE
[    6.178355] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, =
arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[    6.178357] Call Trace:
[    6.178358]  <TASK>
[    6.178359]  dump_stack_lvl+0x68/0xa0
[    6.178373]  print_report+0xcb/0x5f0
[    6.178377]  ? __virt_addr_valid+0x19b/0x300
[    6.178382]  ? fsl_udc_remove+0xf2/0x260 [fsl_usb2_udc]
[    6.178385]  kasan_report+0x96/0xd0
[    6.178389]  ? fsl_udc_remove+0xf2/0x260 [fsl_usb2_udc]
[    6.178394]  fsl_udc_remove+0xf2/0x260 [fsl_usb2_udc]
[    6.178398]  ? __pfx_fsl_udc_remove+0x10/0x10 [fsl_usb2_udc]
[    6.178404]  ? kernfs_remove_by_name_ns+0xbd/0xe0
[    6.178409]  device_release_driver_internal+0x220/0x2f0
	...
[    6.178481] Allocated by task 78:
[    6.178482]  kasan_save_stack+0x24/0x50
[    6.178484]  kasan_save_track+0x14/0x40
[    6.178486]  __kasan_kmalloc+0x7f/0x90
[    6.178488]  __kmalloc_cache_noprof+0x23a/0x5f0
[    6.178491]  fsl_udc_probe+0x96/0xaa0 [fsl_usb2_udc]
[    6.178494]  platform_probe+0x84/0xe0
[    6.178496]  really_probe+0x13f/0x3d0
[    6.178499]  __driver_probe_device+0xf0/0x1f0
[    6.178501]  driver_probe_device+0x49/0xd0
[    6.178503]  __driver_attach+0xe1/0x220
[    6.178505]  bus_for_each_dev+0xd6/0x140
	...
[    6.178535] Freed by task 75:
[    6.178536]  kasan_save_stack+0x24/0x50
[    6.178538]  kasan_save_track+0x14/0x40
[    6.178540]  kasan_save_free_info+0x3b/0x60
[    6.178542]  __kasan_slab_free+0x57/0x80
[    6.178544]  kfree+0x324/0x510
[    6.178546]  device_release+0x75/0x100
[    6.178549]  kobject_put+0xad/0x120
[    6.178552]  fsl_udc_remove+0xde/0x260 [fsl_usb2_udc]
[    6.178555]  device_release_driver_internal+0x220/0x2f0
[    6.178557]  unbind_store+0xb1/0xc0
	...
[    6.178635] The buggy address belongs to the object at =
ffff888008f96000
[    6.178635]  which belongs to the cache kmalloc-2k of size 2048
[    6.178637] The buggy address is located 1624 bytes inside of
[    6.178637]  freed 2048-byte region [ffff888008f96000, =
ffff888008f96800)
---
 drivers/usb/gadget/udc/fsl_udc_core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c =
b/drivers/usb/gadget/udc/fsl_udc_core.c
index 878d70b55530..af84ad5e10c1 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -2537,7 +2537,10 @@ static void fsl_udc_remove(struct platform_device =
*pdev)
 	DECLARE_COMPLETION_ONSTACK(done);
=20
 	udc_controller->done =3D &done;
-	usb_del_gadget_udc(&udc_controller->gadget);
+	usb_del_gadget(&udc_controller->gadget);
+
+	udc_controller->stopped =3D 1;
+	free_irq(udc_controller->irq, udc_controller);
=20
 	/* DR has been stopped in usb_gadget_unregister_driver() */
 	remove_proc_file();
@@ -2548,12 +2551,12 @@ static void fsl_udc_remove(struct =
platform_device *pdev)
 	kfree(udc_controller->eps);
=20
 	dma_pool_destroy(udc_controller->td_pool);
-	free_irq(udc_controller->irq, udc_controller);
 	iounmap(dr_regs);
 	if (res && (pdata->operating_mode =3D=3D FSL_USB2_DR_DEVICE))
 		release_mem_region(res->start, resource_size(res));
=20
 	/* free udc --wait for the release() finished */
+	usb_put_gadget(&udc_controller->gadget);
 	wait_for_completion(&done);
=20
 	/*
--=20
2.43.0


