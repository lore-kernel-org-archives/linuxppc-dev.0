Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CE3606A333
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 07:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oD9JCOoT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvPBz2Mx1z3bb6;
	Wed, 23 Dec 2026 18:44:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798011851;
	cv=none; b=EidSbriJiQSCf9N3olc3bhjzDv8RiJj5gJMd+I2fYxAqKTU0sIQgiIb8y8hnWdo11Q1YDsDJAw4EStldJQ6ELoDbtW4peyXfchnMZITTKQ3QCx4v2JrPF8VmMt7U5ZL6geZN9HY+sEZqGI31mur5X4SJlKzf8LfOWBQUr8+TcrhKxsvBsHZO/xeinRsThMYm0rArk5p97COJcP4EekYkeDWrUaBvWOlsPKLQrnV5rFGQDZoOf0tveTsPaMlXFCLZPKLSMzL28qhbvJO0JJwxQvupto1vuL9i4A8EUVC5hqsEYDXP/+0lkbUK2ZP1ksN1YGxRZQvgfqk3t2ZEtUu+xw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798011851; c=relaxed/relaxed;
	bh=SU2w2Jgbq9TQzZthqTi4kBTHCeh1isOC58ugFkM+wkE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fKTePPax4NaxeEVfsGlJdy/7FvaJpRpAfcE9vlD5iforcrgTkSfq3c1XwMAxvnIMttBEww8vwj+YVh07YkMqPND6f/vxOTl4Uw4WQLepUivwS0hqjdW6ve+nxxTpn9ybwouUAMcVtsQTAR/7v6YOefWDrabtzob5esXfB1yv8Nh90zyczxswVpRLghDDK+fqF1QSshvxmI1P7Ahdi/GTuiK/tRJ+o14GO0HXtfeu+E5ftzKbGAJtStjfzedIZsI893gipCZYK0y2esvjdcgiQRh/IAcOdaK+9BHwGAHrr8bYWl665iNLMPQFRRF8lq9R03fb+xEfgE9/CkEapannxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oD9JCOoT; dkim-atps=neutral; spf=pass (client-ip=115.124.30.100; helo=out30-100.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oD9JCOoT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.100; helo=out30-100.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPBy2DHXz3c2l
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 18:44:09 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011844; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=SU2w2Jgbq9TQzZthqTi4kBTHCeh1isOC58ugFkM+wkE=;
	b=oD9JCOoTZdJ7TfODdChKKSzOLFSn16wnSpbqCkcuXlRShxoXX88d4koFTGFdY+f2MtBVykjUBRrml2gjGrx2leXqhpTxrOKUhWYdN/6HBIb87hORRAt3nm/VOo2mWVwR8nwbodjVkZ3ua3VkrW8t78sr7i3h+uxtnmanihp6smU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0mq_1798011841;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0mq_1798011841 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:44:02 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
	"Oliver O'Halloran" <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>,
	Matt Evans <mattev@meta.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v3 6/9] PCI: Serialize public bridge resets with rescan/remove
Date: Wed, 23 Dec 2026 15:43:32 +0800
Message-ID: <20261223074336.1022834-7-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A bridge's subordinate pointer and bus slots are protected by the
rescan/remove topology lock. Require that lock in pci_reset_bridge()
and acquire it in the public error-reset and try-reset wrappers.

Host-common and PowerNV normal-event paths use the locked entry point
added earlier, while AER and sysfs retain the public wrappers.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/pci.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index ce385c9b0478..a1119444239d 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5905,6 +5905,8 @@ static int pci_try_reset_bus(struct pci_bus *bus)
  * This function will first try to reset the slots on this bus if the method is
  * available. If slot reset is not available, this will fall back to a
  * secondary bus reset.
+ *
+ * Context: The caller must hold pci_rescan_remove_lock.
  */
 static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 {
@@ -5914,6 +5916,7 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 	unsigned int nr_slots = 0, i;
 	int ret = 0;
 
+	lockdep_assert_held(&pci_rescan_remove_lock);
 	bus = pci_bus_get(bridge->subordinate);
 	if (!bus)
 		return -ENOTTY;
@@ -5983,7 +5986,12 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
  */
 int pci_bus_error_reset(struct pci_dev *bridge)
 {
-	return pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
+	int rc;
+
+	pci_lock_rescan_remove();
+	rc = pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
+	pci_unlock_rescan_remove();
+	return rc;
 }
 EXPORT_SYMBOL_GPL(pci_bus_error_reset);
 
@@ -5995,7 +6003,12 @@ int pci_bus_error_reset_locked(struct pci_dev *bridge)
 EXPORT_SYMBOL_GPL(pci_bus_error_reset_locked);
 int pci_try_reset_bridge(struct pci_dev *bridge)
 {
-	return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	int rc;
+
+	pci_lock_rescan_remove();
+	rc = pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	pci_unlock_rescan_remove();
+	return rc;
 }
 
 /**
-- 
2.47.3


