Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C449606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 16:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K8oMLjJK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgy3j0Gstz2yQn;
	Sat, 05 Dec 2026 03:43:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796402593;
	cv=none; b=UgIFkfkn5qYLgtauW9BCbx4usmSAQ2GJbmt6wLn+xTdD0boPf00+cVsjrUlKTUFK1ldcRqdq1JHJhg8nvUNDbKaKdzJLhCh9OJIu/UV4cxzPhTtBx6viTAVg2sMk9yz+nsLUhjBWHndxPOns44x3IOhgCiV61Wlecf17NPWXkqxEx2KRnHxeveMWqnWnHPFnCr6LbDRAulC3R70Ip4VOUOGEyIGl4MYQ8UjW/MBwk7crOcc+qPXRBmYYdSiKGzQKAUii/L4NKNCY4gZSAuEfwFsy3c8S8A3e2ECJPEMmZE3/Z9u+bwbL5tvFogV2lSG2zWCDW1wujklfEmaXGC4c7A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796402593; c=relaxed/relaxed;
	bh=ybVQAnIN8ueZwAFKUVdM6BA6tvY6xIw+yuE6Ff2hU8c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=oeQyXNKJLF0xB9BFqrVKM83dD3r5qTvJTJ0WgaNebF0ylPzN99jU0S0fyOFwFEpEEokZ5c4AQitikAlFP0nlhmHu72wQ4TN5iEIOV/9hFF0OPHlf7g+yQn8R4Yenr5PRFqDewve5r7NZDabsvFn4W68U+SQjV5eBcuNjU4uLuMsrSVuNRZ6s19LqFDv8MOcaGBLPp4btFoqxgju61cHzQdV0REWVLXu7BrcpnEOF6aR8+482Y80vP4gmZU6iQhgdzeXabFqt3xlbJEy2RyeSbyk/sIYSVM2RD0KZVsx4WznEc3DqlyXbVjumkDmWbxnmaY93GVsW6qKV4XqfnRUEjA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K8oMLjJK; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K8oMLjJK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgy3h1XJPz2xL4
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 03:43:12 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYo8f1103353;
	Fri, 4 Dec 2026 16:42:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ybVQAnIN8ueZwAFKU
	VdM6BA6tvY6xIw+yuE6Ff2hU8c=; b=K8oMLjJKffudIQqhOYDMN8l7riXhhETuw
	fo88lqT+6Cb2kNfVTckeMg2ZO5dAZbFJOe25kD5wnUZI9q5f1OUp6q9PGzQCFW03
	PVgH+rb8z+gYxofHX2tNIqADsFZ04Bw0epNEkADrazvfLDieu1kePs09V3bpiRVW
	1f15Bk0wxuTvKLF6prfTFNOl/4XxjnlKUKR1fnnHsfnzoL56/fqqUQDR27Gkf9Mg
	DjAuEvN2nVtMxGubS2yzeC1tyuC6ZbRfF6VCAluMQMW/F2hcoPeKveQei1ceXAfv
	F4n7nki4IUuvKNsIOttmVBGJ9XIaD/wF2VfUrZMfFN2NIc+8Hwj8w==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghtqfn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:42:51 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYVEC1530417;
	Fri, 4 Dec 2026 16:42:50 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajskspb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:42:50 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4Gfu1w31785670
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:41:56 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F043558056;
	Fri,  4 Dec 2026 16:42:48 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2D68158052;
	Fri,  4 Dec 2026 16:42:38 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.124.213.150])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:42:37 +0000 (GMT)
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
Subject: [PATCH 1/2] PCI/MSI: Allow opt-in teardown of per-device MSI domains
Date: Fri,  4 Dec 2026 22:11:43 +0530
Message-ID: <20261204164141.20530-5-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204164141.20530-4-nnmlinux@linux.ibm.com>
References: <20261204164141.20530-4-nnmlinux@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b12ed8b cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=iqytZYMmyq2P06UfQQAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfXzG+H0eEdFwCS
 EgBgP68bsekVy3KOaUxMlCkFyZmHq3GHF5a8Ds8g+d+CpcTladJH0CqX4O7axIOhqr1JQY3Cg23
 QS4EElqx2ru1b/Kh3v0icMeScDMBszs=
X-Proofpoint-ORIG-GUID: O-I4e-ZB5wUzpPhWTV79jtwc8VerfC94
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX8TVUA1r/PUtc
 Ph013Vdx9TzC+FsIzrThwmLniMKRNWOEfKhUWv3mi3Q6e2zkoIAzXH1l5QGbCfl8PlfmD89ETzn
 TF38g39Uo5po8140pdwBvn+0ODvaJHZdwwZuTE4gFhTsoVCUujjF8lXnZC2zs7fNSKsHCcGRZQZ
 bWc7Kv2aJzbNxJ9ZFhSWfPgNSThhMR/EDThWvAkt4CXrS6SV83HjBEZ2RkLqXXA/3tLKiYjAyCE
 JA0GI9mDAEIxBJasjTYbcEzAVx0Ibdm1UKLrUiRDS7zOoHYUclQn5/Q6fSC28eUxSUxc+KUB7aw
 xucrqq/UoSGBndTqN2c8fxjuFsCwYa7Bz3ysX+1gsJlxDuYAKHw7AzgoK6uJzyf8YoE6beqmi27
 nnSOtiqei8cmiaJ5davLdTnP0f4566ZDkYgj6pePXsQy264k7vWRRIrM/B3a5VFzqICqBpvh9hC
 u9IUZo6re1T3J5LBPHQ==
X-Proofpoint-GUID: 8Uk-8v2DeB1e1e7lZuqkjpfVr4Fpja2R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040066
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI per-device MSI domains normally remain in place after all MSI or
MSI-X vectors have been disabled. This is appropriate for providers
that can reuse the domain across subsequent allocations, but not for
providers whose msi_ops->msi_prepare() and msi_ops->msi_teardown()
callbacks manage firmware resources that must be refreshed across vector
lifecycles.

Add MSI_FLAG_PCI_MSI_TEARDOWN_DOMAIN to let an MSI parent provider
request removal of its PCI per-device MSI domain when the vectors
are disabled. Perform this teardown after pci_disable_msi() or
pci_disable_msix() has freed the IRQs. Also tear down the domain on
a terminal MSI/MSI-X enable failure after domain creation.

Do not remove the domain during internal allocation error cleanup: the
MSI and MSI-X enable paths may retry with fewer vectors and must retain
the domain until the allocation succeeds or fails terminally.

Provide locked variants for domain removal and flag inspection so these
operations can run under the existing msi_descs_lock without recursively
acquiring it. Providers that do not set the new flag retain their
current device-domain lifetime.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 drivers/pci/msi/api.c       |  2 ++
 drivers/pci/msi/irqdomain.c |  7 ++++++
 drivers/pci/msi/msi.c       | 36 ++++++++++++++++++++++---------
 drivers/pci/msi/msi.h       |  1 +
 include/linux/msi.h         |  4 ++++
 kernel/irq/msi.c            | 43 ++++++++++++++++++++++++++++++++++---
 6 files changed, 80 insertions(+), 13 deletions(-)

diff --git a/drivers/pci/msi/api.c b/drivers/pci/msi/api.c
index c18559b6272c..b042c92e1114 100644
--- a/drivers/pci/msi/api.c
+++ b/drivers/pci/msi/api.c
@@ -56,6 +56,7 @@ void pci_disable_msi(struct pci_dev *dev)
 	guard(msi_descs_lock)(&dev->dev);
 	pci_msi_shutdown(dev);
 	pci_free_msi_irqs(dev);
+	pci_msi_teardown_device_domain(dev);
 }
 EXPORT_SYMBOL(pci_disable_msi);
 
@@ -198,6 +199,7 @@ void pci_disable_msix(struct pci_dev *dev)
 	guard(msi_descs_lock)(&dev->dev);
 	pci_msix_shutdown(dev);
 	pci_free_msi_irqs(dev);
+	pci_msi_teardown_device_domain(dev);
 }
 EXPORT_SYMBOL(pci_disable_msix);
 
diff --git a/drivers/pci/msi/irqdomain.c b/drivers/pci/msi/irqdomain.c
index 6e65f0f44112..9cebee81f970 100644
--- a/drivers/pci/msi/irqdomain.c
+++ b/drivers/pci/msi/irqdomain.c
@@ -19,6 +19,13 @@ int pci_msi_setup_msi_irqs(struct pci_dev *dev, int nvec, int type)
 	return pci_msi_legacy_setup_msi_irqs(dev, nvec, type);
 }
 
+void pci_msi_teardown_device_domain(struct pci_dev *dev)
+{
+	if (msi_device_domain_has_flag_locked(&dev->dev, MSI_DEFAULT_DOMAIN,
+					      MSI_FLAG_PCI_MSI_TEARDOWN_DOMAIN))
+		msi_remove_device_irq_domain_locked(&dev->dev, MSI_DEFAULT_DOMAIN);
+}
+
 void pci_msi_teardown_msi_irqs(struct pci_dev *dev)
 {
 	struct irq_domain *domain;
diff --git a/drivers/pci/msi/msi.c b/drivers/pci/msi/msi.c
index 8a0133a6a286..0e0a977d0a20 100644
--- a/drivers/pci/msi/msi.c
+++ b/drivers/pci/msi/msi.c
@@ -465,8 +465,10 @@ int __pci_enable_msi_range(struct pci_dev *dev, int minvec, int maxvec,
 	for (;;) {
 		if (affd) {
 			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
-			if (nvec < minvec)
-				return -ENOSPC;
+			if (nvec < minvec) {
+				rc = -ENOSPC;
+				break;
+			}
 		}
 
 		rc = msi_capability_init(dev, nvec, affd);
@@ -474,12 +476,18 @@ int __pci_enable_msi_range(struct pci_dev *dev, int minvec, int maxvec,
 			return nvec;
 
 		if (rc < 0)
-			return rc;
-		if (rc < minvec)
-			return -ENOSPC;
+			break;
+		if (rc < minvec) {
+			rc = -ENOSPC;
+			break;
+		}
 
 		nvec = rc;
 	}
+
+	scoped_guard (msi_descs_lock, &dev->dev)
+		pci_msi_teardown_device_domain(dev);
+	return rc;
 }
 
 /**
@@ -851,8 +859,10 @@ int __pci_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries, int
 	for (;;) {
 		if (affd) {
 			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
-			if (nvec < minvec)
-				return -ENOSPC;
+			if (nvec < minvec) {
+				rc = -ENOSPC;
+				break;
+			}
 		}
 
 		rc = msix_capability_init(dev, entries, nvec, affd);
@@ -860,12 +870,18 @@ int __pci_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries, int
 			return nvec;
 
 		if (rc < 0)
-			return rc;
-		if (rc < minvec)
-			return -ENOSPC;
+			break;
+		if (rc < minvec) {
+			rc = -ENOSPC;
+			break;
+		}
 
 		nvec = rc;
 	}
+
+	scoped_guard (msi_descs_lock, &dev->dev)
+		pci_msi_teardown_device_domain(dev);
+	return rc;
 }
 
 void __pci_restore_msix_state(struct pci_dev *dev)
diff --git a/drivers/pci/msi/msi.h b/drivers/pci/msi/msi.h
index f987cf897264..e7bd49123eae 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -117,6 +117,7 @@ enum support_mode {
 bool pci_msi_domain_supports(struct pci_dev *dev, unsigned int feature_mask, enum support_mode mode);
 bool pci_setup_msi_device_domain(struct pci_dev *pdev, unsigned int hwsize);
 bool pci_setup_msix_device_domain(struct pci_dev *pdev, unsigned int hwsize);
+void pci_msi_teardown_device_domain(struct pci_dev *dev);
 
 /* Legacy (!IRQDOMAIN) fallbacks */
 
diff --git a/include/linux/msi.h b/include/linux/msi.h
index a4613de11960..74440df6dd0a 100644
--- a/include/linux/msi.h
+++ b/include/linux/msi.h
@@ -567,6 +567,8 @@ enum {
 	MSI_FLAG_PCI_MSI_MASK_PARENT	= (1 << 9),
 	/* Support for parent startup/shutdown */
 	MSI_FLAG_PCI_MSI_STARTUP_PARENT	= (1 << 10),
+	/* Remove the PCI device MSI domain on vector disable */
+	MSI_FLAG_PCI_MSI_TEARDOWN_DOMAIN	= (1 << 11),
 
 	/* Mask for the generic functionality */
 	MSI_GENERIC_FLAGS_MASK		= GENMASK(15, 0),
@@ -645,10 +647,12 @@ bool msi_create_device_irq_domain(struct device *dev, unsigned int domid,
 				  const struct msi_domain_template *template,
 				  unsigned int hwsize, void *domain_data,
 				  void *chip_data);
+void msi_remove_device_irq_domain_locked(struct device *dev, unsigned int domid);
 void msi_remove_device_irq_domain(struct device *dev, unsigned int domid);
 
 bool msi_match_device_irq_domain(struct device *dev, unsigned int domid,
 				 enum irq_domain_bus_token bus_token);
+bool msi_device_domain_has_flag_locked(struct device *dev, unsigned int domid, u32 flag);
 
 int msi_domain_alloc_irqs_range_locked(struct device *dev, unsigned int domid,
 				       unsigned int first, unsigned int last);
diff --git a/kernel/irq/msi.c b/kernel/irq/msi.c
index b22d74496af1..ad10f2195741 100644
--- a/kernel/irq/msi.c
+++ b/kernel/irq/msi.c
@@ -1106,17 +1106,19 @@ bool msi_create_device_irq_domain(struct device *dev, unsigned int domid,
 }
 
 /**
- * msi_remove_device_irq_domain - Free a device MSI interrupt domain
+ * msi_remove_device_irq_domain_locked - Free a device MSI interrupt domain
  * @dev:	Pointer to the device
  * @domid:	Domain id
+ *
+ * Must be invoked from within a msi_lock_descs() / msi_unlock_descs() pair.
  */
-void msi_remove_device_irq_domain(struct device *dev, unsigned int domid)
+void msi_remove_device_irq_domain_locked(struct device *dev, unsigned int domid)
 {
 	struct fwnode_handle *fwnode = NULL;
 	struct msi_domain_info *info;
 	struct irq_domain *domain;
 
-	guard(msi_descs_lock)(dev);
+	lockdep_assert_held(&dev->msi.data->mutex);
 	domain = msi_get_device_domain(dev, domid);
 	if (!domain || !irq_domain_is_msi_device(domain))
 		return;
@@ -1133,6 +1135,17 @@ void msi_remove_device_irq_domain(struct device *dev, unsigned int domid)
 	kfree(container_of(info, struct msi_domain_template, info));
 }
 
+/**
+ * msi_remove_device_irq_domain - Free a device MSI interrupt domain
+ * @dev:	Pointer to the device
+ * @domid:	Domain id
+ */
+void msi_remove_device_irq_domain(struct device *dev, unsigned int domid)
+{
+	guard(msi_descs_lock)(dev);
+	msi_remove_device_irq_domain_locked(dev, domid);
+}
+
 /**
  * msi_match_device_irq_domain - Match a device irq domain against a bus token
  * @dev:	Pointer to the device
@@ -1156,6 +1169,30 @@ bool msi_match_device_irq_domain(struct device *dev, unsigned int domid,
 	return false;
 }
 
+/**
+ * msi_device_domain_has_flag_locked - Check if a device MSI domain has a specific flag set
+ * @dev:	Pointer to the device
+ * @domid:	Domain id
+ * @flag:	Flag to check
+ *
+ * Must be invoked from within a msi_lock_descs() / msi_unlock_descs() pair.
+ *
+ * Return: True if device domain exists and flag is set.
+ */
+bool msi_device_domain_has_flag_locked(struct device *dev, unsigned int domid, u32 flag)
+{
+	struct msi_domain_info *info;
+	struct irq_domain *domain;
+
+	lockdep_assert_held(&dev->msi.data->mutex);
+	domain = msi_get_device_domain(dev, domid);
+	if (domain && irq_domain_is_msi_device(domain)) {
+		info = domain->host_data;
+		return !!(info->flags & flag);
+	}
+	return false;
+}
+
 static int msi_domain_prepare_irqs(struct irq_domain *domain, struct device *dev,
 				   int nvec, msi_alloc_info_t *arg)
 {
-- 
2.54.0


