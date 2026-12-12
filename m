Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16921606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 04:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LrH+DSFN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmY8n3W2Fz30Vr;
	Sat, 12 Dec 2026 15:18:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797049113;
	cv=none; b=NexcnfPMbeXm/mMrSXk/Wc3SK3DKwjLlaB0SY3o6E5oTvP7/jzZx+G8rofSZFe6K4mafhaHk+MZZJ843+I6eoCXaIIKD4/Xpqx083cHHij2EeLr79lXIUYyGqqA8+Ge5/WgkN02pWoYLGBjj5MniyzwA2YDAlUCTCFwmygIeQsyfWcOM1ctk1lTRjCRbuHaCP6OL3NMe1vunlQuHQ+tLbG8qcvXJ+evmx4+/AmAk5ERKt5nCU+Z2Z2aWGE4maGwQhZhjCqKgVnXWh1O66+7dZeosSmm3INXRKdfuy+iJMUBo5cSKszaEiLQRh//Y6z/CFF9gqElhojMzcgzaQybu3A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797049113; c=relaxed/relaxed;
	bh=EY45hIrCio0nuX4GA/Sbm5+Ul+4vgaYf0Px7sfkuACk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Z/RQvBk9+7GvBGx7mT+vyrcrPohoYvVy+Fp5s9t2u2l41o79KWTFmVvYJCPwRe+DtynQi7+p5GabHGM8dSfmUPbzflP7B5ltZd1WyxHoo3TrhmU5wCMGu2S9xpMb91DMuOuSIw7Ywo8YLniWU9WTGGcTuQ5xomMmHNlmqrVA+fRcInn8iM8hkZybYizMp2l7rpuHHcRO+3GSmOmdsKbB+kxbLYWGszT7kyB/GlbbKOmGaJU0rU6dh6K9GOAhEl6v+DTHjUThlrblarCG94xPcpKhNMofI5CVe25Z10pGLj7s7x+3VPzvWKj1ISBWEZlZWd3UocrJkyPbx6W+nz2qxw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LrH+DSFN; dkim-atps=neutral; spf=pass (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LrH+DSFN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmY8k5v8zz30Tf
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 15:18:28 +1100 (AEDT)
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9db2e6;
	Sat, 12 Dec 2026 12:18:21 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: stable@vger.kernel.org,
	kees@kernel.org,
	rosenp@gmail.com,
	maxime.chevallier@bootlin.com,
	horms@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: ucc_geth: init priv fields before register_netdev
Date: Sat, 12 Dec 2026 12:18:17 +0800
Message-ID: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa268792d4303a1kunm75a896691022af
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTxhIVkxJQhoZSh4dHUkdTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=LrH+DSFNK1EgiisvhATlJKm33wxBF/xoIrFGLZglgr7krkhpizGk5eczjDduiIel0ZhYl6jCNmZEmKmAEU2rbXQGXGhQIh5UdUZBhdhrwSdWOkNOdyD2B2oIo5lcIrUgKeKhMz4oO9yyXvytFBAtc5i1CdvHqK3A2ND5SKkWtHo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=EY45hIrCio0nuX4GA/Sbm5+Ul+4vgaYf0Px7sfkuACk=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ucc_geth_probe() publishes the netdevice with devm_register_netdev(),
which releases RTNL before returning, and only afterwards assigns
ugeth->ug_info, ugeth->dev, ugeth->ndev and ugeth->node.  ugeth comes
from devm_alloc_etherdev(), whose private area is zero-initialized, so
between the registration and the assignments ugeth->ug_info is NULL
while the device is globally visible and usable by name.

During that window an ethtool rings read (ETHTOOL_GRINGPARAM over
SIOCETHTOOL, or ETHTOOL_MSG_RINGS_GET over netlink; neither requires
CAP_NET_ADMIN) reaches uec_get_ringparam(), which dereferences
ug_info->bdRingLenRx[0] with ug_info == NULL:

  BUG: KASAN: null-ptr-deref in uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
  Read of size 2 at addr 00000000000001a8 by task trigger/77
  CPU: 1 UID: 0 PID: 77 Comm: trigger
  Call Trace:
   <TASK>
   kasan_report+0x96/0xd0
   uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
   dev_ethtool_locked+0x735/0x3a30
   dev_ethtool+0x5c6/0x710
   dev_ioctl+0x1a5/0x7a0
   sock_do_ioctl+0x147/0x190
   sock_ioctl+0x2f6/0x410
   __x64_sys_ioctl+0xc6/0x110
   do_syscall_64+0x116/0x5f0
  </TASK>

The crash happens while the trigger holds RTNL, so networking
configuration also hangs afterwards.  The ndo_open path cannot reach
the uninitialized fields before the MAC is written, because
eth_validate_addr() rejects the all-zero address; after
of_get_ethdev_address() writes the MAC only a few instructions remain
before the assignments.

Fix this by moving the four assignments before devm_register_netdev().
All right-hand sides (ug_info, device, dev, np) are already available
at that point, and no failure or remove path depends on the fields
staying NULL until after registration.

Found by a static analysis of probe() ordering in network drivers.

Fixes: ce973b141dfa ("[PATCH] Freescale QE UCC gigabit ethernet driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on the shared x86 forensic kernel (Linux v7.3, KASAN + LOCKDEP).  The
window is only a few instructions wide, so a kprobe module (included with the
private reproducer) delays the return of register_netdev() by 1500 ms to
widen it, and the device is a synthetic platform_device whose OF node matches
the driver, built out-of-tree with a compat shim for the PPC big-endian
accessors; the driver sources were byte-identical copies of v7.3
(ucc_geth.c 4a56c99477e4..., ucc_geth_ethtool.c c69d4aa1aa83...,
ucc_geth.h 5fe120ab851d..., each identical to master b83b037f934e).  Before
the patch, 3 out of 3 runs hit "BUG: KASAN: null-ptr-deref in
uec_get_ringparam [ucc_geth_driver]"; after the patch, the same trigger
produced no crash over 10000 ETHTOOL_GRINGPARAM rounds in the same widened
window.  A further unpatched run in which the trigger dropped to uid/gid
65534 immediately before the ioctl hit the same report, with UID: 65534
in the KASAN header (the ioctl itself needs no CAP_NET_ADMIN).
Also builds clean on PPC32 (v7.3, four builds, no new warnings).
On current master the patch was verified with git am and checkpatch only.

A reproducer for this issue can be provided privately on request.
 drivers/net/ethernet/freescale/ucc_geth.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/ucc_geth.c b/drivers/net/ethernet/freescale/ucc_geth.c
index 7af4b5e3f38e..0e4427b30c95 100644
--- a/drivers/net/ethernet/freescale/ucc_geth.c
+++ b/drivers/net/ethernet/freescale/ucc_geth.c
@@ -3580,6 +3580,11 @@ static int ucc_geth_probe(struct platform_device* ofdev)
 
 	ugeth->phylink = phylink;
 
+	ugeth->ug_info = ug_info;
+	ugeth->dev = device;
+	ugeth->ndev = dev;
+	ugeth->node = np;
+
 	err = devm_register_netdev(&ofdev->dev, dev);
 	if (err) {
 		if (netif_msg_probe(ugeth))
@@ -3592,11 +3597,6 @@ static int ucc_geth_probe(struct platform_device* ofdev)
 	if (err == -EPROBE_DEFER)
 		goto err_destroy_phylink;
 
-	ugeth->ug_info = ug_info;
-	ugeth->dev = device;
-	ugeth->ndev = dev;
-	ugeth->node = np;
-
 	return 0;
 
 err_destroy_phylink:
-- 
2.43.0


