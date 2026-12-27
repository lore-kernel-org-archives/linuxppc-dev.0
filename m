Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1EF5606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 22:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=623AV8p2;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=qz6Xmaix
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyD8M3fDkz2yST;
	Mon, 28 Dec 2026 09:06:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798382676;
	cv=none; b=IBEGoCxCy/XbXuUYzdtLTSjdkqrblmoA2LOvCfqNX4SnzYgoUnZcpuecB5Jc8Bj7XGuHtuytlwA8yL428Z9cq4sGi7U5Nl8Q8NmmiRg6WsWxVQdiDxtv2vXg0zuZ/tYseOmeDPpLzG3/qepl0AEMiU02TvcOROi9q9e/BC0Xg4PpKVkQdGUDh7xYOK3/PhephbgMSBjSLQ6Tj4kAMQPZ1viQTDDjSFpAvkfQMcB0/HdEDDL5csXX/yoKfMAoGSdYQag0PQYq+HwYzfyr27OQ7HYnm2ENjQ4ELvgoPQgQEj6216K3K3NZcXqFbrKhQxNqIl7t+tT6OGF1vexpX2QNpg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798382676; c=relaxed/relaxed;
	bh=JMj1Ucb/B94XXfTvkB/1QHK8HzXivR/xNp76+Wz8dAM=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=my/31+fGI4WqyEHQiaiCmu/cvEQLTeDylF/2Dy+QUFxP3Ls4zU3f79ILdVqmnKTRheBisbVbYTIp5txn+UE26UoLtAAWArY3Yca2JkDx6Xuk9/n2s+S2Xi4JV63Zo7nBgSKG0z65uPnuA8QruCYmn4J1xQ+eoQyUHpw9kcJi9vvoENKNO1mVaCQAY88vSMo8+fx5o9UrTACqY21VI0nmVeHRF9jqa0im71sBQg8Bixgi7QmtV8K8Yb90TZt7/hGV5UG+Hr+ASzHrjnnN6Mtksh/ZzK48BL2Xmu1BVI9bcAG/qAyTzBwuSor7Esxw6/R4Iu7lxn3hXwczSeO/u7ptVw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org; dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=623AV8p2; dkim=pass (2048-bit key; unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=qz6Xmaix; dkim-atps=neutral; spf=pass (client-ip=5.75.144.95; helo=mail.mainlining.org; envelope-from=setotau@mainlining.org; receiver=lists.ozlabs.org) smtp.mailfrom=mainlining.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=623AV8p2;
	dkim=pass (2048-bit key; unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=qz6Xmaix;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mainlining.org (client-ip=5.75.144.95; helo=mail.mainlining.org; envelope-from=setotau@mainlining.org; receiver=lists.ozlabs.org)
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy2LC14bdz2xKv
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 01:44:35 +1100 (AEDT)
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798382573; bh=JMj1Ucb/B94XXfTvkB/1QHK
	8HzXivR/xNp76+Wz8dAM=; b=623AV8p2XWRWImAYSgMRQ+07MMDg8H0cYQO/bn2e+Zr9TpzlTi
	KBA9aMn44UsNMYWeOD5CWxPuTeLaJu+kpxDg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798382573; bh=JMj1Ucb/B94XXfTvkB/1QHK
	8HzXivR/xNp76+Wz8dAM=; b=qz6XmaixHDI588HOpNzo10rfYzy/Ovq/XbwKgnYa8dPODoD3ig
	Bew93IR/O1R7SM5M/21eccoH28Cci/fsIzhccztkIzkSvjahshWMhCpzb5xQgxX1TEgl/ANNIEQ
	PrqXuQo+mqh/AlGTN1i2qWekbl2RTjFHqPSin3V501TJ3gXqzi8rwilvSDXmjC2i3/CmV0w0mqj
	yXGJ8EI7Ahu9S8IG/5BYyg0+gCan5oh1eBKJ91NBsVJDY3HmGhujHmydWy0EUATgdkrJ1m85LZc
	cA7SI/Jg70kAxUzrJegNeTRbrzMerxKWBq5Yeg5ALiw1ceoIXs/150TVD3Fbcveon3g==;
Message-Instance: m=1; h=sha256:0UJNAH3AUim95xFQsCvgVpyw4BVH8dZahEmpjqxL
	C/I=:PHMxg7VkTtqyufC7fZo78+TfQfYHVn6WQht51f4yCPQ=;
DKIM2-Signature: i=1; m=1; t=1798382573; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGpvcm9AOGJ5dGVzLm9yZz4=,PHRzYm9nZW5kQGFscGhhLmZy
	YW5rZW4uZGU+,PGNhdGFsaW4ubWFyaW5hc0Bhcm0uY29tPg==,PG1hcmsucnV0bGFuZEBhcm0u
	Y29tPg==,PHJvYmluLm11cnBoeUBhcm0uY29tPg==,PHBhbG1lckBkYWJiZWx0LmNvbT4=,PGFv
	dUBlZWNzLmJlcmtlbGV5LmVkdT4=,PG1wZUBlbGxlcm1hbi5pZC5hdT4=,PGFsZXhAZ2hpdGku
	ZnI+,PG5waWdnaW5AZ21haWwuY29tPg==,PHJpdGVzaC5saXN0QGdtYWlsLmNvbT4=,PGNobGVy
	b3lAa2VybmVsLm9yZz4=,PGRpbmd1eWVuQGtlcm5lbC5vcmc+,PGd1b3JlbkBrZXJuZWwub3Jn
	Pg==,PHBqd0BrZXJuZWwub3JnPg==,PHZndXB0YUBrZXJuZWwub3JnPg==,PHdpbGxAa2VybmVs
	Lm9yZz4=,PG1hZGR5QGxpbnV4LmlibS5jb20+,PHNzaGVnZGVAbGludXguaWJtLmNvbT4=,PGxp
	bnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=,PGxpbnV4LXJpc2N2QGxpc3Rz
	LmluZnJhZGVhZC5vcmc+,PGxpbnV4LXNucHMtYXJjQGxpc3RzLmluZnJhZGVhZC5vcmc+,PGlv
	bW11QGxpc3RzLmxpbnV4LmRldj4=,PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==,
	PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PG1vbnN0ckBtb25zdHIuZXU+,PHJvYmluLmNsYXJr
	QG9zcy5xdWFsY29tbS5jb20+,PHNjaHVzdGVyLnNpbW9uQHNpZW1lbnMtZW5lcmd5LmNvbT4=,
	PGpyb2VkZWxAc3VzZS5kZT4=,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxp
	bnV4LWNza3lAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+,PGxpbnV4LW1pcHNAdmdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:
	ed25519-sha256:md6/HWDIwR5CvxP2LE4IAsnxOaIj0r+ndtnQGdzOwT0HA5J5vTPE7StCSLrj
	nKRF+Wn9/OwssNbfxVQ+aoByAQ==|v2-mldsa44-20261206:mldsa44:0NVNq8/H/BrXWdJi
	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|v2-rsa-20261206:rsa-sha256:
	oSTEb3zVY1+grq1h9O2ZdfiTYjBk1SCgG/1jwwSflBh6lxYfELJzZHLLk4EIuzuD9RkByr2h
	1Lu7Av5JtlvbKN200mqgAzuKtZ52cHgEVLyu8RfVgVzTx6VRNQfAWFYSEPXxVFRwr+89HqHW
	pNb1CEv5tE53fAgJgDN3c4Byl76Dt8izG+HxJS+qoRKKN63/o0SwXkkdrtudCXnrPnRziRol
	zlHVNZ0+sufttXHPf3AFj9tHtXqz9epgc8BwBgxpiBzWNJcyhEhcCJpdxgKNN6WkDjfgpKjy
	F86LkJ7R/r9wCJaEYxsQ1SFGMsqWAP9Jozv2Ku3FmlwJGVb/GuJVwQ==;
From: Nickolay Goppen <setotau@mainlining.org>
Subject: [PATCH 0/3] iommu: preparations for ipa2 support
Date: Sun, 27 Dec 2026 17:42:49 +0300
Message-Id: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDtgxmLEq0gXaZzoCDGa1FIQ7
 96oy7f4f4fEUThBW+wQ+StJwpyhHgXY0cwDo/TZQCXVikjjaoNHCd5v2HuDLkSUxRBqx8o8ta5
 sU0Gul8hOfte5e91O23ti+zl3cBx/meNb6HsAAAA=
X-Change-ID: 20261227-qcom-iommu-dma-for-ipa2-7fe1a4773c83
To: Vineet Gupta <vgupta@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Guo Ren <guoren@kernel.org>, 
 Michal Simek <monstr@monstr.eu>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Dinh Nguyen <dinguyen@kernel.org>, 
 Simon Schuster <schuster.simon@siemens-energy.com>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Joerg Roedel <jroedel@suse.de>
Cc: linux-snps-arc@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
 iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 Nickolay Goppen <setotau@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798382571; l=1307;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=PHMxg7VkTtqyufC7fZo78+TfQfYHVn6WQht51f4yCPQ=;
 b=xpCi3qpFIB4L83CfjFB57LJWliyZdh7Rf2+4gScnqCGWW5BqZSZ2NbJqUMgNhkVuohrFSlly2
 /44++dRCjacCVu9xJKJBHJj93a+3a2XJQ6hROPsXjSHt8U6AK8BOxib
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for device grouping in qcom_iommu driver to
support ipa2 on systems such as msm8953 and fixes probe-order bug 
where ipa driver should be probed first, and then ipa_bam on arm-smmu 
systems, such as sdm660. This is a prerequisite for upcoming ipa2-series
respin.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
Nickolay Goppen (3):
      arch: export arch_dma_prep_coherent
      iommu/arm-smmu: do not clobber group with ungrouped SID
      iommu/qcom: Group devices that share context banks

 arch/arc/mm/dma.c                       |  1 +
 arch/arm64/mm/dma-mapping.c             |  1 +
 arch/csky/mm/dma-mapping.c              |  1 +
 arch/microblaze/mm/consistent.c         |  1 +
 arch/mips/mm/dma-noncoherent.c          |  1 +
 arch/nios2/mm/dma-mapping.c             |  1 +
 arch/powerpc/mm/dma-noncoherent.c       |  1 +
 arch/riscv/mm/dma-noncoherent.c         |  1 +
 drivers/iommu/arm/arm-smmu/arm-smmu.c   |  9 ++++-
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 58 ++++++++++++++++++++++++++++++++-
 10 files changed, 73 insertions(+), 2 deletions(-)
---
base-commit: e79dd793b0596318e0edde5d622e8d6d07c58566
change-id: 20261227-qcom-iommu-dma-for-ipa2-7fe1a4773c83

Best regards,
--  
Nickolay Goppen <setotau@mainlining.org>



