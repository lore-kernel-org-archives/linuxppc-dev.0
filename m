Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51245606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BMwSTJEk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf2j038wYz3dJb;
	Wed, 02 Dec 2026 01:05:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796130963;
	cv=none; b=njLkoDasg9Ilc7QoDvdFNyz4C60nfdxj0xufHKzUFGW/R7ob8/Dw7uPPoBFcQhlzoR6EBTk4sNdEpD8bTqCrqqdoScD7LkS9wiGozA3051m1koZVVmFuIvfMKAQWSdt2gC/qP0hokGAgvGEA71LcGGJtuhBIqk+y/ZvPkImnt18Qmv/CDghw5rydOIlQVSMPrm00hMCfAPbSqijNJAScowEsCd3xrzxHzMe/a0wbwk0OIbbXNDARxaOLt1zFtaSMyNkWcFyX/1ipwxIGAONgvmf1NouZ4CjkA4Ob+RnQtbDhSRCbg4y1+TiSZ2rk5cuTyMmQy4+w0p8q/m5MeSdgWw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796130963; c=relaxed/relaxed;
	bh=IAS6kWqOPghx70oR0+R5/5O3ZzyKdbTAzi7H1QXmvTU=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=IC7YlghD4M50q07Asz2cuGGkg2W+bc/WM/gPhQfQaZxy1uVNU46QE5nXPktsJfZd9URrm9dU7jLqdunBI6oWVVKOkmuWK7zZr716T39Rikrj38oBCcUkf/UPQdxdObaMe79qAWR7XsLssoiPLLzyZQW2ucOVX51IeUEDOFxlTGppfCq4Ms6JY12jUkOY+8HZFjEuTnZjFOSCy7qQ0I2fBGafnq2xUNCguw3wnCeU685s/eqxBljYVJAj6A63S+pHYRX9/KueoncEhbH7T7viFmPvph/2RBc5epkf0vaSFrsMAd+G7QaoB7yPMlR7J1HLwWxrjEPIVsIN2BZ6/2kv1w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BMwSTJEk; dkim-atps=neutral; spf=pass (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BMwSTJEk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf1by4pJHz3clw
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 00:15:56 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=IA
	S6kWqOPghx70oR0+R5/5O3ZzyKdbTAzi7H1QXmvTU=; b=BMwSTJEklA1dfRgomI
	2Xgew8k29ezmvjTPMss4UWAfZYdPq7boqdqccaDi6iZtqsGLGVP90eM5vKWZJfmp
	g3GUnwes83SJFvxDPpvgr2b9GFSDovjB7pWxHm7ZhjfHZjDCM/0rtGOWPf0xr0qN
	PtnfYmTivx6NBgFmRGyN1s5p4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z5ayA5rXTmJJQ--.10181S2;
	Tue, 01 Dec 2026 21:15:08 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	johan@kernel.org,
	u.kleine-koenig@baylibre.com,
	balbi@ti.com
Cc: linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 0/3] usb: gadget: fsl_udc: Fix resource management
Date: Tue,  1 Dec 2026 21:14:58 +0800
Message-Id: <20261201131501.3418743-1-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgC33z5ayA5rXTmJJQ--.10181S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZFWxJrykJw1Utw45JFyxXwb_yoWfKFg_ua
	yFgFy7Wr13Jasa9Fy2ka1fAFW8WF4UJ34DGF1DKrWSkFWxtF15XF1vkrWavr43Za1DArn5
	Cws7Aw4fuw1xAjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xREHq2JUUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RynR2sOyFyhsQAA3w
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series reworks resource cleanup during probe and removal in the
Freescale USB2 gadget driver.

The cleanup review also found that an error path in struct_udc_setup()
frees coherent DMA memory with kfree(). Patch 1 handles this separately.

Patch 1 fixes the DMA queue head cleanup in struct_udc_setup().
Patch 2 fixes the gadget lifetime and resource leaks on probe failure.
Patch 3 moves IRQ registration after resource allocation and before the
queue head address is written to the controller.

Compile-test passed.

Wanhui Fu (3):
  usb: gadget: fsl_udc: Fix incorrect freeing of DMA queue heads
  usb: gadget: fsl_udc: Fix gadget lifetime and probe resource leaks
  usb: gadget: fsl_udc: Register IRQ after allocating controller
    resources

 drivers/usb/gadget/udc/fsl_udc_core.c | 99 ++++++++++++++++-----------
 1 file changed, 58 insertions(+), 41 deletions(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.25.1


