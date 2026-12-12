Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D510606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lB6AjuGO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmjh42bzMz3c3v;
	Sat, 12 Dec 2026 21:42:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797072164;
	cv=none; b=CK1js3boi6/MU6VxC6k+4Zu4F8Exse3SGF0byTXChw4byinVnyX3R6lLvRXw590dgXaJRoSPxfjdS4IA1geHx8KIbHfI1I0DFBp23v809uxxJNNm/yDz41r2/2jHafscsciQWWU4cH6+wSDqGwXmr6c7cRkIjaebf/WT02LrBxdJbSEKc2hldZtBJaZCnCcUDjdNyw+A2sFxvbAyrz5xmJRZUg3RZo8lIpqDu7XFgzO1SzyimoRMBL/799cBhXXvtUIolV4Xj1kAGbUZG/7GTXaQqB9+pRAFXrL4bSo7v5c5O9WFGLRQCmEjHy5O2TTRRufJfguvqrodVwq3TajY5w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797072164; c=relaxed/relaxed;
	bh=9uWS3rku3bRQgoCORX5fjF+rKG3HZiDraxH2BCYP1b4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=SbP3y9M/rqOWaieTPrrfvPlc+dG46oPBqAGnFdFPRRVsHmSzAgp+jwzdXVmIfnwwVDpMNoGttDwVjoeXgp/w+pSvvrAu+pA5nNG5Zmn781dymNxy1ZmP9OgAt+WoqDKcNJtAN9aKHpsih+IM5n4UvRK1mXizZ5K3mtB4KLSAtuVJemaSDHCYQrvGDU/9YKTZF97kW/bxvzrIq7y+7UEwIq9FGoxnuSu0WrV19Tq3PJlhUifsaLH2ScnbHV7B8NP4uc/CC8n2sLBzQ+FqewesKjeq31UbDiAtue6fzd7roh6dYI0lhobd9ZX3JiTnH3XH9t00+48RjTDysksR52c3ZA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lB6AjuGO; dkim-atps=neutral; spf=pass (client-ip=117.135.210.5; helo=m16.mail.163.com; envelope-from=18255117159@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lB6AjuGO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.5; helo=m16.mail.163.com; envelope-from=18255117159@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmjgz6fvFz3c3l
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:42:35 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9u
	WS3rku3bRQgoCORX5fjF+rKG3HZiDraxH2BCYP1b4=; b=lB6AjuGO7oWuwUYn6t
	5abKItsq7MBoAeqn+5tbACnpjuP2EjU0vwaJj/e9cgw3g0aX3JzahUkePiBD30fV
	/jEeta4sJU/2IH0EI4R/4mM8eeaPhuLTqg2/h0vtFWk0h5fVu5/QbcZcmUFy/5yv
	vtdqCzynOv0+ILfng1yrStWdU=
Received: from Precision-7960.. (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHZJjbJB1rccmsLQ--.2060S2;
	Sat, 12 Dec 2026 18:41:33 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: bhelgaas@google.com,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	minghuan.Lian@nxp.com,
	mingkai.hu@nxp.com,
	roy.zang@nxp.com
Cc: robh@kernel.org,
	linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	imx@lists.linux.dev,
	Hans Zhang <18255117159@163.com>,
	Liwen Gan <1006811761@qq.com>
Subject: [PATCH] PCI: layerscape-ep: Use threaded IRQ for PME event handler
Date: Sat, 12 Dec 2026 18:41:30 +0800
Message-ID: <20261212104130.2574701-1-18255117159@163.com>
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
X-CM-TRANSID:PygvCgDHZJjbJB1rccmsLQ--.2060S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr1UGr13XF47Cry7CF1kGrg_yoW8XFW7pa
	yrJF4Yyr10vr4Svr4Yv3WDuF1akFsxC3yUt3yqgw1avr9rZ3y5t34rJry3tFySgrWkAr1j
	yFWYqa17uF4akF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRFzuJUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6x1iBmsdJN0c8gAA3z
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ls_pcie_ep_event_handler() is registered with devm_request_irq() as a
hard IRQ handler and calls dw_pcie_ep_linkup()/dw_pcie_ep_linkdown() on
Link Up/Down events. Those call pci_epc_linkup()/pci_epc_linkdown(), which
take the epc->list_lock mutex, so they must not run in atomic context.

Register the handler with devm_request_threaded_irq() so it runs in
process context.

Fixes: 061cbfab09fb35 ("PCI: layerscape: Add the endpoint linkup notifier support")
Co-developed-by: Liwen Gan <1006811761@qq.com>
Signed-off-by: Liwen Gan <1006811761@qq.com>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/pci/controller/dwc/pci-layerscape-ep.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-layerscape-ep.c b/drivers/pci/controller/dwc/pci-layerscape-ep.c
index b69621a6513e..74613cee7dae 100644
--- a/drivers/pci/controller/dwc/pci-layerscape-ep.c
+++ b/drivers/pci/controller/dwc/pci-layerscape-ep.c
@@ -122,8 +122,10 @@ static int ls_pcie_ep_interrupt_init(struct ls_pcie_ep *pcie,
 	if (pcie->irq < 0)
 		return pcie->irq;
 
-	ret = devm_request_irq(&pdev->dev, pcie->irq, ls_pcie_ep_event_handler,
-			       IRQF_SHARED, pdev->name, pcie);
+	ret = devm_request_threaded_irq(&pdev->dev, pcie->irq, NULL,
+					ls_pcie_ep_event_handler,
+					IRQF_SHARED | IRQF_ONESHOT,
+					pdev->name, pcie);
 	if (ret) {
 		dev_err(&pdev->dev, "Can't register PCIe IRQ\n");
 		return ret;
-- 
2.43.0


