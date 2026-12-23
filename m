Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD845606A33B
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 07:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wXYLPr6J
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvPBq2206z2y2b;
	Wed, 23 Dec 2026 18:44:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798011843;
	cv=none; b=SsYBjXkq40ACYJhXmQmlSXc68ix6N3hsgNuCpBHzwxx+Ty1Fyp/M0yEYkL6CQxrskm440fc881oyGEh8c7J7wie6JG5fL7bYCh7irCLaI0CFt6wDMHDyzROhBlAxx7QABKtx70yvlReEooL5qplmeooeen7ro+SNmXbSkNICFU5Q+EsmjhCbMwgv8i0/JR+sGu7aCinS4//HBgjaXy200v2B5yyN1NqJbfrpdW6RMyWae5dz8tkSO8NtuHos/t2J32cdpWWbDK0ceiyKG0+zwLmggIxVyIJeA6Ai0u8CFO4DBOSKHtK0mYRxGxwgKe4n0MpiBPy4p6474QMRAyDf2w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798011843; c=relaxed/relaxed;
	bh=zaBXjHfs/VJBgnXtniQK4rJdfrHHaa5dQJjmRf4P/EE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=D7UAwIMOk5ZaWd11iD+lE6G5DBX27nHKtkNzslO9YCfFMHqViGiWxbHf3rk14zWtIj35nqRrGxT4OyIMvOWwkB48TycnOn6VPgiVoy/YTIEUxPysnbu919iR9y3YR4D8wZLeU4lIgdzjhRVnRTwPrKWaRfLdUpRLR1UeS3aG81fUZSMUhqEB8ExPIlRRJhocgFoQGpDxYOIPbBatXbrePjcbTi4BRu8sI9jBJuV4Bmpg4rRvmFKIePUYDUS6+Z0aQrQkfGo09A1FPHUw7yZJsAv6fhCAxkwvZm/UCjj/EVVst3SZbXAomB61MQTtakqcMyZjO9NRXuj3iArzzjLghA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wXYLPr6J; dkim-atps=neutral; spf=pass (client-ip=115.124.30.119; helo=out30-119.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wXYLPr6J;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.119; helo=out30-119.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPBm5P3mz2y06
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 18:43:58 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011831; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=zaBXjHfs/VJBgnXtniQK4rJdfrHHaa5dQJjmRf4P/EE=;
	b=wXYLPr6Jv0LePQ3eT8lOMIIbM3yhWfmeIGBDvJ0kCz5m4b85nT09NwHvQ0sxInXMbS96dl76df2j91fmsWLuocVkOpA9drvgDgJ5w6fmdnzdTmnLoNlVKcKiLSiv4Rpv65h4hWdViPrfZXf1Nc6aNW6PpA0IK5FE07R5MlGdxIA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0eV_1798011818;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0eV_1798011818 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:43:48 +0800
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
Subject: [PATCH v3 0/9] PCI: Block IOMMU activity during slot and bus resets
Date: Wed, 23 Dec 2026 15:43:26 +0800
Message-ID: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Slot and bus resets can reset several functions and downstream devices.
This series blocks IOMMU activity before the physical reset and restores it
before driver reset_done callbacks.

The reset path uses referenced scopes and rechecks the topology. It
restores IOMMU state before PCI config space for each device, then invokes
driver callbacks only after the entire reset scope has recovered.

It also fixes reset object lifetime and lock context handling for IOMMU
groups, hotplug slots and subordinate buses, and propagates the rescan lock
context through PowerPC EEH.

Ordinary function reset behavior is unchanged. AER PCI_RESET_NO_RESTORE is
outside the new IOMMU blocking coverage.

Changes in v3:
- Restore IOMMU state before config space and add a scope-wide callback
  barrier.
- Fix slot, hotplug, group and subordinate-bus lock and lifetime handling.
- Preserve non-ATS and non-IOMMU SR-IOV resets, reject unsafe DMA aliases,
  handle placeholder slots and keep native probe error priority.
- Fix the KUnit worker lifetime and add real-group, queued-writer,
  placeholder and multislot coverage.
- Split prerequisite changes from the main reset rework.

Testing:
- ARM64 non-RT and RT lockdep Image builds and KUnit 15/15 in QEMU.
- Affected objects built at each commit.
- PowerPC EEH and PowerNV hotplug objects built with Clang 17.
- s390 hotplug object built with Kbuild's compile command; s390 VDSO and
  full Image linking were not tested.
- no-ATS configuration excludes the tests and builds pci.o cleanly.
- checkpatch reports no errors.

AI-assisted code analysis and KUnit development were used during this
rework. The submitter signed all changes.

v2: https://lore.kernel.org/linux-pci/cover.1797906038.git.jiangtianfeng@linux.alibaba.com/

Jiangtian Feng (9):
  IOMMU: Add safe group handling for PCI resets
  PCI: Retain slot and bus references during resets
  PCI: Serialize hotplug resets and add locked bus wait
  PCI: host-common: Use locked reset during root-port recovery
  powerpc/EEH: Propagate rescan lock state through PE resets
  PCI: Serialize public bridge resets with rescan/remove
  PCI: Block IOMMU activity during slot and bus resets
  VFIO: PCI: Retain reset slot references
  PCI: KUnit: Test IOMMU-aware slot and bus resets

 arch/powerpc/include/asm/eeh.h               |   2 +-
 arch/powerpc/include/asm/ppc-pci.h           |   1 +
 arch/powerpc/kernel/eeh.c                    |  46 +-
 arch/powerpc/kernel/eeh_driver.c             |   2 +-
 arch/powerpc/platforms/powernv/eeh-powernv.c |  13 +-
 arch/powerpc/platforms/pseries/eeh_pseries.c |   3 +-
 drivers/iommu/iommu-priv.h                   |   5 +
 drivers/iommu/iommu.c                        | 164 +++-
 drivers/pci/Kconfig                          |  10 +
 drivers/pci/controller/pci-host-common.c     |   2 +-
 drivers/pci/hotplug/pci_hotplug_core.c       |   8 +-
 drivers/pci/hotplug/pciehp.h                 |   3 +-
 drivers/pci/hotplug/pciehp_hpc.c             |   8 +-
 drivers/pci/hotplug/pnv_php.c                |  10 +-
 drivers/pci/hotplug/s390_pci_hpc.c           |   3 +-
 drivers/pci/pci.c                            | 841 +++++++++++++++---
 drivers/pci/pci.h                            |   2 +
 drivers/pci/pci_kunit_group_test.c           | 323 +++++++
 drivers/pci/pci_kunit_test.c                 | 847 +++++++++++++++++++
 drivers/vfio/pci/vfio_pci_core.c             |  41 +-
 include/linux/iommu.h                        |  12 +
 include/linux/pci.h                          |   3 +
 include/linux/pci_hotplug.h                  |   5 +-
 include/linux/vfio_pci_core.h                |   1 +
 24 files changed, 2207 insertions(+), 148 deletions(-)
 create mode 100644 drivers/pci/pci_kunit_group_test.c
 create mode 100644 drivers/pci/pci_kunit_test.c


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.47.3


