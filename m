Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5FE606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U+KL9vfj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjf1x5zXMz2xNC;
	Mon, 07 Dec 2026 21:47:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796640453;
	cv=none; b=Z8AWUlurzW43BxKHOFdieDSLI6J1vHeCLr5DL8289oNNj9uQVbWWx4q0/e54mn2GOLB3dV725utSXfrOr+eNEkJbqOYFJxj+N1dLl63tKjfqEp34/8oh3mEqKnqc8A0E8pBS/EW1dk3k+gHfd0fClIurb/rzHRqlM9OzUExqcKk14s0QV7fFCjWN5g17CmoCo0rvlb0WRtQfH+pXtyPRGB7px/AJxSJmWXbTEfM6lLtMHBlHOFmUFhune1mlT30oiLkoRY5JYWkY/IxvUWw90z0HNg4UDr0vktlNrHc67XmG1FIWneJCaJ4rISEWE8SKjQPcAtVEJBp8V5KSw8yGhg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796640453; c=relaxed/relaxed;
	bh=G/gFhJFc5e144nauk1jTFRTvlHQVyTzvtKC2535qoU0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hLxXqREurvjjx0RR/fOi+ri9GCwA+sx3TuM1tkophlJ8E/kYdqKtl30ynFEmc+9MuZpT0iWGPTtSzN1ubau0dlIbp902iEJavgNJOl1Jifdn/2hRhvymuSBCAocyJKXJh2ZC4xdpkSkO8Etf73SP9JUhVbEjD0cfuJ/I8aKjIHJ5EPe0y6rDPTjAdXnTf/440T0vFPuCVGXkUpExe0I1F+t0sl84ulQs4Kp3vA69bnYKfDzH3SqKrFB4+ru5UYS6sjIuSsFZRx+UJ5CpuJuMHFBfOw4LOnUmCCBk5DVubPTdFWmbKe0g4WjSDtDu8IaePT4btRSGGTYkpYaFypGmlw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U+KL9vfj; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U+KL9vfj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjf1x0HrDz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 21:47:32 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUtk0633763;
	Mon, 7 Dec 2026 10:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=G/gFhJFc5e144nauk
	1jTFRTvlHQVyTzvtKC2535qoU0=; b=U+KL9vfjVjl3i8AASErU51QwIUMJptFj3
	H/+WGUoHxrgPp3wBjdWYb8YdOfVCbZKcV1JSvlbpY/j3G7IOsd6PYab/KoZtYsQX
	1WhDOjJktUNOvqR53tMr2UD3naGXfAIWJ3FSvLBaycJB8gq0rvUFwEcg9FCXhu59
	2Mu81MVdKaEM/n2+eUIYhvHVuOpeTibmL4YZis6+iCiNjLX8DePpwrdKl51HL7Tv
	lR+34znLXGyc6ESYD/u+/rGK/dTmJZm1/408nmtPZiUMa7D3keMNmmu2LlrShdWZ
	Rm1RTnNSmQ9lp2ZFplsVn7cL65RBWJMRSiel4I3AJxn4XKWAjbNYQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7df0b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:46:52 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYIB03798841;
	Mon, 7 Dec 2026 10:46:52 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk4qu0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:46:52 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7Akov761276464
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:46:50 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 777CC58061;
	Mon,  7 Dec 2026 10:46:50 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8B7EB5805A;
	Mon,  7 Dec 2026 10:46:40 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.bl1-in.ibm.com (unknown [9.123.0.66])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:46:40 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
        Bjorn Helgaas <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, Radu Rendec <radu@rendec.net>,
        sbhat@linux.ibm.com, harshpb@linux.ibm.com, gautam@linux.ibm.com,
        Nam Cao <namcao@linutronix.de>, Nilay Shroff <nilay@linux.ibm.com>,
        Vivian Wang <wangruikang@iscas.ac.cn>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        "Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
        Jonathan Cameron <jic23@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Farhan Ali <alifm@linux.ibm.com>,
        Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>,
        Yuanhe Shu <xiangzao@linux.alibaba.com>,
        Vidya Sagar <vidyas@nvidia.com>, Hans Zhang <18255117159@163.com>,
        Miles Krause <mileskrause5200@gmail.com>,
        Randy Dunlap <rdunlap@infradead.org>, linuxppc-dev@lists.ozlabs.org,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] PCI/MSI: Allow opt-in removal of unused device MSI domains
Date: Mon,  7 Dec 2026 16:15:20 +0530
Message-ID: <20261207104518.55726-5-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207104518.55726-4-nnmlinux@linux.ibm.com>
References: <20261207104518.55726-4-nnmlinux@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX2X2COYKFqGjm
 Te6pDiOG6wscQRLm1vxg+SOupMFuRr4lRQI/kOFhC2Sln+hTQowE+kCZMVQPggVYT2ICNhXsxGo
 hhIkAP+c0M82tM48zzNkLeIB2FqPDDlShINR4cYapTvFfcasn4kEbVUNcpELWl9t/LJhLowLWIJ
 W6NrVVVe4DekA6RXcKavEnyd9ZHemrbQ25XYgCq8SV4mivJLn9U6rbElhnysjSKqqrCdX1yNsrd
 YXRrjito344j18C+t852q6kEJgpH1jWllOeBqOox/7+3HcfoxN+LZ5Lj0GePAzxuPw+KJQpXTP6
 RmV5g6qbebcpjAvKj0evR/8nwP0ZezTdiXYCCJMpQOJ4y6U0GaKl7z1jh0OUFToSMX2ROWLIYgw
 uM7y/osZEZELj5Hbn5f3lato64jcD6iNqjIAdGM2nh75MnYg+AKLHgSM3Rp1yCpfZmaNxrpIQB1
 QUPLsrK20ov3su6K0LA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX6vGRgFQ2m72z
 C4Uwz0fNObeEgakZ+MLDLjocR60fyC4rZIk7p3qgS6/TJ3lAiYdz+BSTlMP5PNoRM6uci52Asxr
 Cemew/dQ71vXPFTrSUd0AlqHHN5tx6U=
X-Proofpoint-GUID: 0-jZUUBTt6Uk3ETBpxvHcmzwK87IZ9E9
X-Proofpoint-ORIG-GUID: AsBXvzm4_VDE-_w4bx7OB1aCF626VKCa
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b168e9d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=ydEcuxCfuqp2ZRR7Nc8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI per-device MSI domains normally remain instantiated after vector
release. This allows subsequent allocations to reuse the domain, but does
not suit parent MSI providers which must release and reprepare firmware
resources across full MSI/MSI-X vector lifecycles.

Introduce MSI_FLAG_REMOVE_UNUSED_DOMAIN as a provider requirement, rather
than a PCI-specific feature flag. PCI/MSI checks the parent's required
flags and removes unused per-device domains with the existing
msi_remove_device_irq_domain() API.

Perform removal after interrupt shutdown and vector cleanup, outside the
MSI descriptor lock, and after terminal allocation failures. Keep the
domain intact during intermediate allocation failures because the MSI and
MSI-X paths can retry with fewer vectors.

Separate the retry loops from the PCI MSI/MSI-X prechecks so the
successful and terminal-failure paths are explicit. No behavior changes
for MSI providers which do not request removal.

This follows Thomas Gleixner's review and suggested implementation.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 drivers/pci/msi/api.c       | 16 ++++---
 drivers/pci/msi/irqdomain.c | 13 ++++++
 drivers/pci/msi/msi.c       | 87 +++++++++++++++++++++----------------
 drivers/pci/msi/msi.h       |  1 +
 include/linux/msi.h         |  6 +++
 5 files changed, 79 insertions(+), 44 deletions(-)

diff --git a/drivers/pci/msi/api.c b/drivers/pci/msi/api.c
index c18559b6272c..2c4e4e1182df 100644
--- a/drivers/pci/msi/api.c
+++ b/drivers/pci/msi/api.c
@@ -53,9 +53,11 @@ void pci_disable_msi(struct pci_dev *dev)
 	if (!pci_msi_enabled() || !dev || !dev->msi_enabled)
 		return;
 
-	guard(msi_descs_lock)(&dev->dev);
-	pci_msi_shutdown(dev);
-	pci_free_msi_irqs(dev);
+	scoped_guard(msi_descs_lock, &dev->dev) {
+		pci_msi_shutdown(dev);
+		pci_free_msi_irqs(dev);
+	}
+	pci_cond_remove_msi_device_domain(dev);
 }
 EXPORT_SYMBOL(pci_disable_msi);
 
@@ -195,9 +197,11 @@ void pci_disable_msix(struct pci_dev *dev)
 	if (!pci_msi_enabled() || !dev || !dev->msix_enabled)
 		return;
 
-	guard(msi_descs_lock)(&dev->dev);
-	pci_msix_shutdown(dev);
-	pci_free_msi_irqs(dev);
+	scoped_guard(msi_descs_lock, &dev->dev) {
+		pci_msix_shutdown(dev);
+		pci_free_msi_irqs(dev);
+	}
+	pci_cond_remove_msi_device_domain(dev);
 }
 EXPORT_SYMBOL(pci_disable_msix);
 
diff --git a/drivers/pci/msi/irqdomain.c b/drivers/pci/msi/irqdomain.c
index 6e65f0f44112..f6e3d1be1f33 100644
--- a/drivers/pci/msi/irqdomain.c
+++ b/drivers/pci/msi/irqdomain.c
@@ -235,6 +235,7 @@ static bool pci_create_device_domain(struct pci_dev *pdev, const struct msi_doma
  * The created MSI domain is preserved until:
  *	- The device is removed
  *	- MSI is disabled and a MSI-X domain is created
+ *	- Vectors are disabled or allocation fails and the parent requires removal
  */
 bool pci_setup_msi_device_domain(struct pci_dev *pdev, unsigned int hwsize)
 {
@@ -268,6 +269,7 @@ bool pci_setup_msi_device_domain(struct pci_dev *pdev, unsigned int hwsize)
  * The created MSI-X domain is preserved until:
  *	- The device is removed
  *	- MSI-X is disabled and a MSI domain is created
+ *	- Vectors are disabled or allocation fails and the parent requires removal
  */
 bool pci_setup_msix_device_domain(struct pci_dev *pdev, unsigned int hwsize)
 {
@@ -282,6 +284,17 @@ bool pci_setup_msix_device_domain(struct pci_dev *pdev, unsigned int hwsize)
 	return pci_create_device_domain(pdev, &pci_msix_template, hwsize);
 }
 
+void pci_cond_remove_msi_device_domain(struct pci_dev *pdev)
+{
+	struct irq_domain *domain = dev_get_msi_domain(&pdev->dev);
+
+	if (!domain || !irq_domain_is_msi_parent(domain))
+		return;
+
+	if (domain->msi_parent_ops->required_flags & MSI_FLAG_REMOVE_UNUSED_DOMAIN)
+		msi_remove_device_irq_domain(&pdev->dev, MSI_DEFAULT_DOMAIN);
+}
+
 /**
  * pci_msi_domain_supports - Check for support of a particular feature flag
  * @pdev:		The PCI device to operate on
diff --git a/drivers/pci/msi/msi.c b/drivers/pci/msi/msi.c
index 8a0133a6a286..4cfee21b7b36 100644
--- a/drivers/pci/msi/msi.c
+++ b/drivers/pci/msi/msi.c
@@ -421,11 +421,30 @@ static int msi_capability_init(struct pci_dev *dev, int nvec,
 	return __msi_capability_init(dev, nvec, masks);
 }
 
+static int pci_do_enable_msi_range(struct pci_dev *dev, int minvec, int nvec,
+				   struct irq_affinity *affd)
+{
+	for (int rc; ; nvec = rc) {
+		if (affd) {
+			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
+			if (nvec < minvec)
+				return -ENOSPC;
+		}
+
+		rc = msi_capability_init(dev, nvec, affd);
+		if (rc == 0)
+			return nvec;
+		if (rc < 0)
+			return rc;
+		if (rc < minvec)
+			return -ENOSPC;
+	}
+}
+
 int __pci_enable_msi_range(struct pci_dev *dev, int minvec, int maxvec,
 			   struct irq_affinity *affd)
 {
-	int nvec;
-	int rc;
+	int nvec, rc;
 
 	if (!pci_msi_supported(dev, minvec) || dev->current_state != PCI_D0)
 		return -EINVAL;
@@ -462,24 +481,10 @@ int __pci_enable_msi_range(struct pci_dev *dev, int minvec, int maxvec,
 	if (nvec > maxvec)
 		nvec = maxvec;
 
-	for (;;) {
-		if (affd) {
-			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
-			if (nvec < minvec)
-				return -ENOSPC;
-		}
-
-		rc = msi_capability_init(dev, nvec, affd);
-		if (rc == 0)
-			return nvec;
-
-		if (rc < 0)
-			return rc;
-		if (rc < minvec)
-			return -ENOSPC;
-
-		nvec = rc;
-	}
+	rc = pci_do_enable_msi_range(dev, minvec, nvec, affd);
+	if (rc < 0)
+		pci_cond_remove_msi_device_domain(dev);
+	return rc;
 }
 
 /**
@@ -800,6 +805,26 @@ static bool pci_msix_validate_entries(struct pci_dev *dev, struct msix_entry *en
 	return true;
 }
 
+static int pci_do_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries, int minvec,
+				    int nvec, struct irq_affinity *affd)
+{
+	for (int rc; ; nvec = rc) {
+		if (affd) {
+			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
+			if (nvec < minvec)
+				return -ENOSPC;
+		}
+
+		rc = msix_capability_init(dev, entries, nvec, affd);
+		if (rc == 0)
+			return nvec;
+		if (rc < 0)
+			return rc;
+		if (rc < minvec)
+			return -ENOSPC;
+	}
+}
+
 int __pci_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries, int minvec,
 			    int maxvec, struct irq_affinity *affd, int flags)
 {
@@ -848,24 +873,10 @@ int __pci_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries, int
 	if (!pci_setup_msix_device_domain(dev, hwsize))
 		return -ENODEV;
 
-	for (;;) {
-		if (affd) {
-			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
-			if (nvec < minvec)
-				return -ENOSPC;
-		}
-
-		rc = msix_capability_init(dev, entries, nvec, affd);
-		if (rc == 0)
-			return nvec;
-
-		if (rc < 0)
-			return rc;
-		if (rc < minvec)
-			return -ENOSPC;
-
-		nvec = rc;
-	}
+	rc = pci_do_enable_msix_range(dev, entries, minvec, nvec, affd);
+	if (rc < 0)
+		pci_cond_remove_msi_device_domain(dev);
+	return rc;
 }
 
 void __pci_restore_msix_state(struct pci_dev *dev)
diff --git a/drivers/pci/msi/msi.h b/drivers/pci/msi/msi.h
index f987cf897264..db89ba64ec36 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -117,6 +117,7 @@ enum support_mode {
 bool pci_msi_domain_supports(struct pci_dev *dev, unsigned int feature_mask, enum support_mode mode);
 bool pci_setup_msi_device_domain(struct pci_dev *pdev, unsigned int hwsize);
 bool pci_setup_msix_device_domain(struct pci_dev *pdev, unsigned int hwsize);
+void pci_cond_remove_msi_device_domain(struct pci_dev *dev);
 
 /* Legacy (!IRQDOMAIN) fallbacks */
 
diff --git a/include/linux/msi.h b/include/linux/msi.h
index a4613de11960..d040d9b03439 100644
--- a/include/linux/msi.h
+++ b/include/linux/msi.h
@@ -567,6 +567,12 @@ enum {
 	MSI_FLAG_PCI_MSI_MASK_PARENT	= (1 << 9),
 	/* Support for parent startup/shutdown */
 	MSI_FLAG_PCI_MSI_STARTUP_PARENT	= (1 << 10),
+	/*
+	 * Flag to signal that unused device domains should be removed. Not used
+	 * in the core code. The flag is set for code which manages device
+	 * domains, e.g. the PCI/MSI core.
+	 */
+	MSI_FLAG_REMOVE_UNUSED_DOMAIN	= (1 << 11),
 
 	/* Mask for the generic functionality */
 	MSI_GENERIC_FLAGS_MASK		= GENMASK(15, 0),
-- 
2.54.0


