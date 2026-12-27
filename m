Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B4A606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 22:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ZXMMnzY5;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=q4/Sb4Wj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyD8d10lQz2ySV;
	Mon, 28 Dec 2026 09:06:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798382808;
	cv=none; b=LeHuaxhYmmV87WNaHp55zn6n7infNFYz4bghwUidHu6jRiOj2kz7qxT0Z93+X3EwajE//wTGig1UpSwtvIQCnuBMU0HNFUPXMa42gGexOOLJ785o/jwHE7RHBct25bAIawdvM+k7njaSa97RLSwv0fZt1eR0HJ6mUxDneNIqCtO5X1R17SyEOgaMDFpFx9g2s+NJB0qWQgeN8xvId2aaaVU/+y3kzvxLN6orL/JkpaP1T9g0980zqw8cG36s2Va4l+ODzUYex3PHjDkuxGqZWvNgnJT4jvFoaGrjE6p8pyivUFBOPAhcgJPia6XSICdf8Ni/62ARuz4+NF/WWTjJRg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798382808; c=relaxed/relaxed;
	bh=fYwHp2g5XsixI2hJU+YymN3RVy0LhjYWcB0yiS5IneE=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=oUYRZLn9vU0GEZAc98JOHi+a+9cOV+ip1ZMdhpnJBSPZRDsC5w1TBCcn3hwfDr+nS7nL7ymWIVPm0MWWW6t3PLIt8KCpL+/NupR5oHsqwcDu7U03SK2QXHqOBFyxMUpwNhaUfOhhF4EOX4IB028DVZvVjX5coxhBMg3eznK4ocQlQ0m5FRDLVlxAj8u30iId/NLte2soPbzNX1CHvuRBfYlkdoIr9VY5tbZ+KjrRjDmF7vxgfFpds4+jJFBSlA6PKAm6q64dDaJIh81+63oTUmctTs2qEUgV+Z122AxQDw9Ls8NsxdKq5fAxEtc7eZLYgFxQgGBLMmSgBqJ8vuMWZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org; dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ZXMMnzY5; dkim=pass (2048-bit key; unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=q4/Sb4Wj; dkim-atps=neutral; spf=pass (client-ip=5.75.144.95; helo=mail.mainlining.org; envelope-from=setotau@mainlining.org; receiver=lists.ozlabs.org) smtp.mailfrom=mainlining.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ZXMMnzY5;
	dkim=pass (2048-bit key; unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=q4/Sb4Wj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mainlining.org (client-ip=5.75.144.95; helo=mail.mainlining.org; envelope-from=setotau@mainlining.org; receiver=lists.ozlabs.org)
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy2Nk4btFz2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 01:46:46 +1100 (AEDT)
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798382578; bh=fYwHp2g5XsixI2hJU+YymN3
	RVy0LhjYWcB0yiS5IneE=; b=ZXMMnzY5EVWPLBrY5RHOaBmX6o+Noz3Z7IoJ7RH3n8GK5M5VqY
	kmfOy1oLfUObTUQqBqq1z4OreqX6VOvtnbBw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798382578; bh=fYwHp2g5XsixI2hJU+YymN3
	RVy0LhjYWcB0yiS5IneE=; b=q4/Sb4Wj76trRPknb9NpB/jxrRVobxIpDlazzfuqYGzpcxt8jo
	2MnbrP7v75luqOprM59PTKKvbmypzHH66gpnHHpUpgi/FnFky56dQCoEyson6JhXr+ipaAB68Gp
	xxi4QQBXTQO2MvwmhJU5Jc/n3oQw5pXgEoIeeHBMllTZLekwu/x3Y9LvDeItGn/T+jbETo8X4wN
	Oj2UlUnjp5bsV3RKiQi3MmebaBTCM29Qfa4LjeQbnRabBtz7kjxsWICH395HWLo2X4xfjGmDtdc
	uOD3KRrfd+1AWn23xAhrVK20qP/dTJF+GbyIghb6fCdjBMsaLyk7vbpN6xlTq9sACsQ==;
Message-Instance: m=1; h=sha256:BzgnvX7PZF0HXLRWHtE+fVFl1M/dURppxcTG1vGq
	viA=:WkyLtX7HcUWF6YbTYwk+PfzrX8sSwwUx3dRqmWBsMLs=;
DKIM2-Signature: i=1; m=1; t=1798382578; d=mainlining.org; mf=PHNldG90YXVA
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
	ed25519-sha256:PiavWT4a7NkQIv3qkX9R5b0qu658EtwQyfpDJV7yS0M8EjPDG6f7xtas0ORX
	rZz3Jft8eIEbTcJR1fzpiRcIAw==|v2-mldsa44-20261206:mldsa44:5ANA30n6cx7VW8Ky
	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|v2-rsa-20261206:rsa-sha256:
	TlDUPv0epS34EVaW3m1zqe01lsBmN/VJgDC+VYGVTX1AizIeZPrlcVlvt/+xvoHnRl2hlWXz
	/3W8W1YEGsUQobZrpaGc6VsSTLcdy98SqoNRRD1IvJO9vb/5DqIjPtaUkmkNeJzgNRjn8J38
	Y9cTUi2gV20MdlRCYBHBqCkgckB2Oajd3+uyzOX5lvEFNU7VgcH7XhnHUyIYGBbd0aUej4Xv
	4bcOwAikC+URL9PhJAxzT0tEGf7A2G9E4b0mKw6/mIG78FY2dktrbjgYFPfkb4S+PxXjQbRu
	pbfB3OcPDFrn1dR7zO+jOskLycpS066UTJk0vwZkSdG163l6d/QphA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 27 Dec 2026 17:42:52 +0300
Subject: [PATCH 3/3] iommu/qcom: Group devices that share context banks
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
Message-Id: <20261227-qcom-iommu-dma-for-ipa2-v1-3-43b3a124f7bd@mainlining.org>
References: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
In-Reply-To: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798382571; l=4236;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=WkyLtX7HcUWF6YbTYwk+PfzrX8sSwwUx3dRqmWBsMLs=;
 b=uhYM+VnfgY+fS77KzSE9KRSb83LihU7dwURcChWYXn7r2xrRLvJ6bSXdgn8WzLwyeqPCkQUrv
 H8WmybCnomnC9PwvPFfbTLJwhvMWpF9l/32nXQI+atNZ9L1ggokcbVq
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

generic_device_group() would give every device its own group, and
thus its own default domain.  That is wrong when two masters are
routed through the same context bank: the page-table base register
and ASID are per-context-bank, so the last domain attached would
overwrite the other's, and every DMA mapping made through the
overwritten domain would fault as a translation error.

This happens with IPA v2.x, where the IPA core and its BAM DMA
controller share a stream ID (e.g. 0x18 on msm8953): the BAM
controller fetches descriptors from memory allocated through the
IPA device's domain, and the IPA core walks buffers mapped through
the same domain.  They must therefore end up in one group and one
domain, exactly like devices sharing a stream ID under arm-smmu's
arm_smmu_device_group().

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 58 ++++++++++++++++++++++++++++++++-
 1 file changed, 57 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..ed4bdcb65c01 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -52,6 +52,8 @@ struct qcom_iommu_dev {
 	void __iomem		*local_base;
 	u32			 sec_id;
 	u8			 max_asid;
+	/* Protects the per-context-bank group assignments */
+	struct mutex		 group_mutex;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
 
@@ -62,6 +64,11 @@ struct qcom_iommu_ctx {
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	struct iommu_domain	*domain;
+	/*
+	 * Group of the device(s) claiming this context bank, set by
+	 * qcom_iommu_device_group(); see the comment there.
+	 */
+	struct iommu_group	*group;
 };
 
 struct qcom_iommu_domain {
@@ -613,13 +620,61 @@ static int qcom_iommu_of_xlate(struct device *dev,
 	return iommu_fwspec_add_ids(dev, &asid, 1);
 }
 
+/*
+ * The first device to claim a context bank creates the group and
+ * records it in ctx->group; later devices claiming the same ASID get
+ * that group back.  A device whose streams span two already-grouped
+ * context banks is rejected, as in arm-smmu.
+ */
+static struct iommu_group *qcom_iommu_device_group(struct device *dev)
+{
+	struct qcom_iommu_dev *qcom_iommu = dev_iommu_priv_get(dev);
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
+	struct iommu_group *group = NULL;
+	struct qcom_iommu_ctx *ctx;
+	unsigned int i;
+
+	if (!qcom_iommu || !fwspec)
+		return ERR_PTR(-ENODEV);
+
+	mutex_lock(&qcom_iommu->group_mutex);
+
+	for (i = 0; i < fwspec->num_ids; i++) {
+		ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (group && ctx->group && group != ctx->group) {
+			/* The device spans multiple existing groups */
+			mutex_unlock(&qcom_iommu->group_mutex);
+			return ERR_PTR(-EINVAL);
+		}
+
+		group = ctx->group;
+	}
+
+	if (group) {
+		mutex_unlock(&qcom_iommu->group_mutex);
+		return iommu_group_ref_get(group);
+	}
+
+	group = generic_device_group(dev);
+
+	/* Remember the group for devices claiming these context banks */
+	if (!IS_ERR(group)) {
+		for (i = 0; i < fwspec->num_ids; i++)
+			qcom_iommu->ctxs[fwspec->ids[i]]->group = group;
+	}
+
+	mutex_unlock(&qcom_iommu->group_mutex);
+	return group;
+}
+
 static const struct iommu_ops qcom_iommu_ops = {
 	.identity_domain = &qcom_iommu_identity_domain,
 	.capable	= qcom_iommu_capable,
 	.domain_alloc_paging = qcom_iommu_domain_alloc_paging,
 	.probe_device	= qcom_iommu_probe_device,
 	.def_domain_type = qcom_iommu_def_domain_type,
-	.device_group	= generic_device_group,
+	.device_group	= qcom_iommu_device_group,
 	.of_xlate	= qcom_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= qcom_iommu_attach_dev,
@@ -818,6 +873,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
 	qcom_iommu->dev = dev;
+	mutex_init(&qcom_iommu->group_mutex);
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {

-- 
2.98.0



