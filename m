Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF1F606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 12:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IRk64+DL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmm9m6ZJYz3bp7;
	Sat, 12 Dec 2026 23:35:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797068113;
	cv=none; b=nvShVtHIZ9v9U0XgwsbeSclk3w+lklWA2R/MNyv1QqCW8DgH72H9YfoiqwU6xjOhtNaIDiFPwACMS1lWwidg4HADlNmMXcO0Ezbmbmk2p8oeZ3/sCq0izmlorsWIEdgBaGD1TX2otdO6yoNdEVx+S84A1Z55DkoaUmIfNtuSvXzpePS6ABFEnuR1ljq/wSg9iX5ypfsmabNKW2Lw18DxQ2/cw8g4E7tefdtELqZDD9D80zkoFmg4U9vTiUTBzljxugVcD6RVlJScdOkVmkB/U/lfUSVXTeVpHatSFv+Sgy7qYba4BMGEinIDvxSRZJAUWLMVEhfaer9KWsvcKUQTZg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797068113; c=relaxed/relaxed;
	bh=mKF719BiwwQkFcNnfGdMkn6Im6TDJDN0kVPY89Uok68=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=dXynxK2y+hwsz/0SyhNsnU/Gk1L47Eq/q8WPQ7/UMjVzkTEUiRW+c+aho7ZvxpZDi3CCh6hXfPXd4b2nxTzn87OWKamVJBuG/2bLuYW7eeePsRl5+y9X1sk+2w2fGAFmdGVmLHsdHSjrOJ9CFzWnUNpes4xXQ9EE3UQrV64KJ9RiUZLQITYWRwLPTktPd/gnp+4nI6Ks5r0iBB7wGJFQB0sXcsv0vdAI3a7wQbCM7hOWK+oi0e0/rYKYeZBnALw2YppYy0A5kLMN5zDo2wx6ewIi+Wu/HSzcdDegaO+PvKdsQlxqvdWhrU54pw+59Hm+Vc6nYrjGVUsko06tS0zQDw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IRk64+DL; dkim-atps=neutral; spf=pass (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=haojiang@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IRk64+DL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=haojiang@stu.pku.edu.cn; receiver=lists.ozlabs.org)
X-Greylist: delayed 306 seconds by postgrey-1.37 at boromir; Sat, 12 Dec 2026 20:35:10 AEDT
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhB63gtQz30CZ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 20:35:09 +1100 (AEDT)
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad94ab4;
	Sat, 12 Dec 2026 17:29:53 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: imx-pcm-rpmsg: fix workqueue use-after-free on unbind
Date: Sat, 12 Dec 2026 17:29:52 +0800
Message-Id: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2699664a703a1kunme1fa5d291111aa
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGU4aVkIeGB5OQxlIHUtDTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=IRk64+DLxYRZTbqEt8sCmMnCB9R8a8n57Y+ZLHTjO5pSzyIwCEZy58eA8kNAh0RIiyjBQda8sC9zxg75Vpsu40au8AzU5tzMgmLZ1frMHzr5n9k0H7MBehjszz3z2maw/VKfHPTSYA81aQsFkorxj+TtpVlz0XCJ6J4mj8i32vk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=mKF719BiwwQkFcNnfGdMkn6Im6TDJDN0kVPY89Uok68=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

imx_rpmsg_pcm_remove() destroys the workqueue that probe() allocated while
the ASoC component registered by devm_snd_soc_register_component() is still
registered.  The component is only unregistered by devres after remove()
returns, and that unregistration leads to snd_soc_unbind_card() and then
snd_card_disconnect_sync(), which waits until all open PCM file descriptors
are closed.  If userspace closes the PCM descriptor in that window,
imx_rpmsg_pcm_hw_free() calls flush_workqueue() on the workqueue that
remove() has already destroyed, so the freed workqueue structure is read
again; the flush then continues and dereferences it once more in
flush_workqueue_prep_pwqs().

The problem reproduces on 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y: the
report below was printed on 3 of 3 boots while the platform device was
unbound with a PCM descriptor held open.  The allocation stack shows
__alloc_workqueue() called from imx_rpmsg_pcm_probe(), and the object is
freed through the pool_workqueue release worker of destroy_workqueue(),
which is the only destruction path of that workqueue.

Unregister the component before destroying the workqueue.  With
snd_soc_unregister_component(&pdev->dev) the component is removed from the
card while rpmsg_wq is still alive, so any hw_free() that the card teardown
has to wait for flushes a live workqueue, and destroy_workqueue() runs
afterwards.  The devres action installed by
devm_snd_soc_register_component() still runs later, but the component is no
longer found then and the call becomes a no-op, so the component is not
unregistered twice.  The probe failure path needs no change because no
component has been registered there.

Fixes: 3c00eceb2a53 ("ASoC: imx-pcm-rpmsg: Add platform driver for audio base on rpmsg")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_OBJECTS_WORK=y, CONFIG_LOCKDEP=y).  Without this change the
KASAN report appears in 3/3 boots; with this change the same steps complete
with no KASAN report in 2/2 boots and the guest shuts down normally.
A reproducer is available privately on request.

[   14.930786] BUG: KASAN: slab-use-after-free in touch_wq_lockdep_map+0x1a/0xd0
[   14.930825] Read of size 8 at addr ffff88800c21e170 by task reproducer/91
[   14.930888] Call Trace:
[   14.931016]  touch_wq_lockdep_map+0x1a/0xd0
[   14.931032]  __flush_workqueue+0xdc/0x860
[   14.931158]  imx_rpmsg_pcm_hw_free+0x3a/0x50 [imx_pcm_rpmsg]
[   14.931179]  snd_soc_pcm_component_hw_free+0xd7/0x150
[   14.931217]  soc_pcm_hw_clean+0x186/0x2a0
[   14.931248]  snd_pcm_release_substream.part.0+0x15d/0x180
[   14.931288]  __fput+0x1f1/0x4b0
[   14.931351]  __x64_sys_close+0x50/0x90
[   14.931491] Allocated by task 82:
[   14.931545]  __alloc_workqueue+0x78/0xb40
[   14.931569]  imx_rpmsg_pcm_probe+0x86/0x2d0 [imx_pcm_rpmsg]
[   14.931817] Freed by task 0:
[   14.931868]  kfree+0x31f/0x500
[   14.931879]  rcu_core+0x3f8/0xdc0
[   14.931991]  pwq_release_workfn+0x444/0x610

 sound/soc/fsl/imx-pcm-rpmsg.c | 1 +
 1 file changed, 1 insertion(+)
diff --git a/sound/soc/fsl/imx-pcm-rpmsg.c b/sound/soc/fsl/imx-pcm-rpmsg.c
index 6852f49a1..a852d76ea 100644
--- a/sound/soc/fsl/imx-pcm-rpmsg.c
+++ b/sound/soc/fsl/imx-pcm-rpmsg.c
@@ -759,6 +759,7 @@ static void imx_rpmsg_pcm_remove(struct platform_device *pdev)
 {
 	struct rpmsg_info *info = platform_get_drvdata(pdev);
 
+	snd_soc_unregister_component(&pdev->dev);
 	if (info->rpmsg_wq)
 		destroy_workqueue(info->rpmsg_wq);
 }
-- 
2.34.1

