Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250C5606A334
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 16:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NZwhyh9n
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgy805jxRz2y32;
	Sat, 05 Dec 2026 03:46:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796402816;
	cv=none; b=ltDdgYhPIIdIBu++ZPGw5sfhS/ALHjHdkAx48l6EwGshKOFOl94zgnDQrlffAbWRNmyd5QDgfDPgTMR/P1yfnw0iH9kmK2PkyJj1wYv+dfmk22idJiXjRzHQmc+jT1GTS77189ew5nj98KRH0xJI5OXDyQfR7VnWsyWugL6kv5ehF8JLAKJYOwgiguYcOf/RERkbBE/JU5UujA7TwMgLYZ1DpMtvmkgk5rQl8R8mYz8k3lJiMdHkz/RZnAzvK0SjqogAohZ6TKGdj7FCZysRqYNd6hTvHArCjYedY5tDdxUM/I+ueXL4tQKiZ6CeTRb3mx7eFx1rJlqjyDIz3aAafw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796402816; c=relaxed/relaxed;
	bh=ykRcL2yyhCLMVFGxXvnMKJK5OMgPNkXkjENCHUgLhug=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=n4KH7Hk7RHAT+yzNTA95mC7R0zasVpNhCuyXqJzxCst4d9Iwpi5MMK0StQPT2Yiy7TwKoMyMEe/GoUTQ+wcL7jiDSmlQyD80o512SXdOV7S/3B2vWoNAD4yrIdEP40Axm50SWP6s5FEx7xDs02mT3jqMGrY5L5qfNGn4AJonsZgy6l1bJZu3SBvs1BlM80dC5XJlLXk1K6YZS6RabnI7QJSqVhUac+KSaXDWPYSs12F/WWUS/vAEdkjuCYp4ycP83lv+4LbTAiQLJQbmF6ETh3ELusi5H14SL48yudq+U5wTehuYMK83k4L7lSou8ZbxWs/bniFS8lIkliuPnhkNag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NZwhyh9n; dkim-atps=neutral; spf=pass (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NZwhyh9n;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgy7v1S4vz2y2J
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 03:46:47 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yk
	RcL2yyhCLMVFGxXvnMKJK5OMgPNkXkjENCHUgLhug=; b=NZwhyh9n1ZnyQGeU+1
	nlkBryPEgbTP/qMchb0GZb17bGExXf3S7TIQIJV+TQZw38WW6E2CGPrC7uYQxjMr
	8MYiDe2dj4hOz/OgS9fONXOJZf2N5I7hksNQwXYuzR8wuaqdZW1XIPLVUq/9ktAx
	88mjeU2OybEm8M14Isnyls6mo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDH8J8V7hJr_016Jw--.55687S2;
	Sat, 05 Dec 2026 00:45:11 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: geoff@infradead.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	mokuno@sm.sony.co.jp,
	dcbw@redhat.com,
	jeff@garzik.org,
	linville@tuxdriver.com
Cc: netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net] net: ps3: Unregister Ethernet when wireless probe fails
Date: Sat,  5 Dec 2026 00:45:08 +0800
Message-Id: <20261204164508.2083305-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:QCgvCgDH8J8V7hJr_016Jw--.55687S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruryxZw4fWr1xAr1rKFWxZwb_yoWkKFcEga
	4v9ry3ta15KFsYkw4qyrs7ZryjyFnxX3WxZrsFqa4rJ34xJr4v9rn5urnFyrnrWr1xArW5
	tr12qF4fu34qgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU15rc3UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hcgv2sS7hcppAAA3r
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gelic_net_setup_netdev() registers the Ethernet netdev before wireless
initialization. When wireless initialization fails, the probe error
path calls free_netdev() while the Ethernet netdev is still registered,
triggering the registration-state BUG_ON().

Unregister the Ethernet netdev before entering the probe cleanup.

Found it by self-developed static analysis tool and compile-test
passed.

Fixes: 09dde54c6a69 ("PS3: gelic: Add wireless support for PS3")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/ethernet/toshiba/ps3_gelic_net.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/toshiba/ps3_gelic_net.c b/drivers/net/ethernet/toshiba/ps3_gelic_net.c
index d35d1f3c10a1..dc660326bc12 100644
--- a/drivers/net/ethernet/toshiba/ps3_gelic_net.c
+++ b/drivers/net/ethernet/toshiba/ps3_gelic_net.c
@@ -1801,6 +1801,7 @@ static int ps3_gelic_driver_probe(struct ps3_system_bus_device *dev)
 	result = gelic_wl_driver_probe(card);
 	if (result) {
 		dev_dbg(&dev->core, "%s: WL init failed\n", __func__);
+		unregister_netdev(netdev);
 		goto fail_setup_netdev;
 	}
 #endif
-- 
2.25.1


