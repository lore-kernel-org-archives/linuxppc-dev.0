Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF024606A321
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 02:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/txzLf5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjQNX19MTz2xlh;
	Mon, 07 Dec 2026 13:02:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796608972;
	cv=none; b=hNpDeTX4sN+UWivXtiYy9lR7glBfZ0aB7YiELxfHtxnx19upitxFtPE6Jnt83ZGbbM7wOIksoYIYJJSJ2nfUSoqEwMf2ihLWYlkPAE1WyL2RQH2Hg2GKjwDDdw0vi73k3CN+JaAIG3lzBm0pOuMq232Kq5+cqXdFxVcLp1K5HYUcYIi9LXMfu+zug9LrOhxr4veHujRK9vJpUEgHw6NN++a939Dzk1m4hloeLacuLEd1rGFU90p0rO34hqjY4V6cyQS5TzKTwPtStcyREqoGxgM8u09oJwa1h23PJP0U9VEnjE81bKrVhNtEgryPOr4cEbypHevJzBUFOV0KAtJSjA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796608972; c=relaxed/relaxed;
	bh=lYStxntrCEnrNYti3rgsze2XNMAaD6R0lw5C+XN2yLI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type; b=neZlI8yWG7/vWF3K7RfXID/RcSmoKR37mUaz684qM2egnEZBTPWS2shr0+9mKMPgt8HXvR1L7tsjCs2xUDhE6nYx5XvVPhNYkcJoBSdorZvvrmvPRuK2PVlfHIBbTxKs8u2VAJW42y33e2ER26L4ybwUKROFZd3/7Xiu/FwzH7fyYmZCOtZBgVnf3kSZASG5QAXd5CjzKrqAwEWNzJiez7B47kNCsc9a6OfaLMp5CnfTTf9h2AxWexDmP0QaTIOAtbz016pYjcWA+npKJaLRvLK2lkHZERvS6AOJgU+Q5m6b9qV+pXNL32HqG1xV2/C+sHFodpzTQPUULlNodDY7FQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/txzLf5; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=tglx@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/txzLf5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=tglx@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjQNV71ftz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 13:02:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD36B605F7;
	Mon,  7 Dec 2026 02:02:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62C61F00936;
	Mon,  7 Dec 2026 02:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608968;
	bh=lYStxntrCEnrNYti3rgsze2XNMAaD6R0lw5C+XN2yLI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=S/txzLf5eapT8E/qo95M+PAfnsCcfWRZW+uhiy0ODmDxfosSk2B6gMymie/NKRsfE
	 52E+oTwvENcCroP0IXpn1te3FB8Bch4pbT7lwkrALk/kPWId0jYzF0nu7IzZi8hlBN
	 RYeGYheFk/V4oVpWwq7zfUW4E/Qzg6B8TRb8kzxsmxwGU2XFDlipPtR3tIm5E87n+a
	 vu8TglOYh6EPsthNQYCAiBujusuHmLoNvNa4XylUePddbwbHesodNukq38hrrzRfpo
	 nEhxthSeqlBfz7mGlT3KyJRiP7wRL2IFZccAtvnzR3gbsFMktlJ5afzTxlpMwD5/6V
	 YKXoDWemqab9Q==
From: Thomas Gleixner <tglx@kernel.org>
To: Narayana Murty N <nnmlinux@linux.ibm.com>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin
 <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, Ritesh Harjani
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Radu
 Rendec <radu@rendec.net>, sbhat@linux.ibm.com, harshpb@linux.ibm.com,
 gautam@linux.ibm.com, Nam Cao <namcao@linutronix.de>, Nilay Shroff
 <nilay@linux.ibm.com>, Vivian Wang <wangruikang@iscas.ac.cn>, Shawn Lin
 <shawn.lin@rock-chips.com>, "Rafael J . Wysocki"
 <rafael.j.wysocki@intel.com>, Jonathan Cameron <jic23@kernel.org>, Lorenzo
 Pieralisi <lpieralisi@kernel.org>, Farhan Ali <alifm@linux.ibm.com>,
 Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>, Yuanhe Shu
 <xiangzao@linux.alibaba.com>, Vidya Sagar <vidyas@nvidia.com>, Hans Zhang
 <18255117159@163.com>, Miles Krause <mileskrause5200@gmail.com>, Randy
 Dunlap <rdunlap@infradead.org>, linuxppc-dev@lists.ozlabs.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] PCI/MSI: Allow opt-in teardown of per-device MSI
 domains
In-Reply-To: <20261204164141.20530-5-nnmlinux@linux.ibm.com>
References: <20261204164141.20530-4-nnmlinux@linux.ibm.com>
 <20261204164141.20530-5-nnmlinux@linux.ibm.com>
Date: Mon, 07 Dec 2026 03:02:45 +0100
Message-ID: <871p7tluey.ffs@fw13>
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
Content-Type: text/plain
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04 2026 at 22:11, Narayana Murty N. wrote:
> diff --git a/drivers/pci/msi/api.c b/drivers/pci/msi/api.c
> index c18559b6272c..b042c92e1114 100644
> --- a/drivers/pci/msi/api.c
> +++ b/drivers/pci/msi/api.c
> @@ -56,6 +56,7 @@ void pci_disable_msi(struct pci_dev *dev)
>  	guard(msi_descs_lock)(&dev->dev);
>  	pci_msi_shutdown(dev);
>  	pci_free_msi_irqs(dev);
> +	pci_msi_teardown_device_domain(dev);

I don't see a real reason for doing this locked. If there would be
concurrency vs. device teardown, domain setup or interrupt
allocation/free, then the domain teardown is the least of your worries.

The other two functions require the lock as they access or call stuff
which has lockdep checks inside.

The check for the condition can be done lockless if done right and the
domain removal itself takes the lock. So keeping it held around the
whole thing is pointless.

Also this function wants to have a _cond_ in the name for clarity.

>  void pci_msi_teardown_msi_irqs(struct pci_dev *dev)
>  {
>  	struct irq_domain *domain;
> diff --git a/drivers/pci/msi/msi.c b/drivers/pci/msi/msi.c
> index 8a0133a6a286..0e0a977d0a20 100644
> --- a/drivers/pci/msi/msi.c
> +++ b/drivers/pci/msi/msi.c
> @@ -465,8 +465,10 @@ int __pci_enable_msi_range(struct pci_dev *dev, int minvec, int maxvec,
>  	for (;;) {
>  		if (affd) {
>  			nvec = irq_calc_affinity_vectors(minvec, nvec, affd);
> -			if (nvec < minvec)
> -				return -ENOSPC;
> +			if (nvec < minvec) {
> +				rc = -ENOSPC;
> +				break;
> +			}
>  		}
>  
>  		rc = msi_capability_init(dev, nvec, affd);
> @@ -474,12 +476,18 @@ int __pci_enable_msi_range(struct pci_dev *dev, int minvec, int maxvec,
>  			return nvec;
>  
>  		if (rc < 0)
> -			return rc;
> -		if (rc < minvec)
> -			return -ENOSPC;
> +			break;
> +		if (rc < minvec) {
> +			rc = -ENOSPC;
> +			break;
> +		}
>  		nvec = rc;
>  	}
> +
> +	scoped_guard (msi_descs_lock, &dev->dev)
> +		pci_msi_teardown_device_domain(dev);
> +	return rc;

So why not leaving all of this readable, split the function into the
pre-checks and the loop. Call the loop function after the prechecks and
react on the return value.

> +	/* Remove the PCI device MSI domain on vector disable */
> +	MSI_FLAG_PCI_MSI_TEARDOWN_DOMAIN	= (1 << 11),

That flag is a misnomer and it has nothing to do with 'vector disable'
as the code tears it also down on allocation failures. Also there is
nothing PCI specific about this. The flag is generic and can be used as
a condition to signal this to device domain management code,
e.g. PCI/MSI.

As I said above there is no reason to retrieve this information from the
actual device domain. The same information is available via

       dev_get_msi_domain(&pdev->dev)->msi_parent_ops->required_flags

with a few sanity checks obviously. Similar to pci_msi_domain_supports().

> --- a/drivers/pci/msi/irqdomain.c
> +++ b/drivers/pci/msi/irqdomain.c
> @@ -19,6 +19,13 @@ int pci_msi_setup_msi_irqs(struct pci_dev *dev, int nvec, int type)
>	 return pci_msi_legacy_setup_msi_irqs(dev, nvec, type);
>  }
>
> +void pci_msi_teardown_device_domain(struct pci_dev *dev)
> +{
> +	if (msi_device_domain_has_flag_locked(&dev->dev, MSI_DEFAULT_DOMAIN,
> +					      MSI_FLAG_PCI_MSI_TEARDOWN_DOMAIN))
> +		msi_remove_device_irq_domain_locked(&dev->dev, MSI_DEFAULT_DOMAIN);
> +}

You couldn't have found a more random place to stick this in? What has
this to do with setup/teardown of the interrupts? The domain functions
are further down, no?

Something like the uncompiled below should just work.

Thanks,

        tglx
---
 drivers/pci/msi/api.c       |   16 +++++---
 drivers/pci/msi/irqdomain.c |   11 +++++
 drivers/pci/msi/msi.c       |   87 ++++++++++++++++++++++++--------------------
 drivers/pci/msi/msi.h       |    1 
 include/linux/msi.h         |    6 +++
 5 files changed, 77 insertions(+), 44 deletions(-)

--- a/drivers/pci/msi/api.c
+++ b/drivers/pci/msi/api.c
@@ -53,9 +53,11 @@ void pci_disable_msi(struct pci_dev *dev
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
 
@@ -195,9 +197,11 @@ void pci_disable_msix(struct pci_dev *de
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
 
--- a/drivers/pci/msi/irqdomain.c
+++ b/drivers/pci/msi/irqdomain.c
@@ -282,6 +282,17 @@ bool pci_setup_msix_device_domain(struct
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
--- a/drivers/pci/msi/msi.c
+++ b/drivers/pci/msi/msi.c
@@ -421,11 +421,30 @@ static int msi_capability_init(struct pc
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
@@ -462,24 +481,10 @@ int __pci_enable_msi_range(struct pci_de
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
@@ -799,6 +804,26 @@ static bool pci_msix_validate_entries(st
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
@@ -847,24 +872,10 @@ int __pci_enable_msix_range(struct pci_d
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
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -117,6 +117,7 @@ enum support_mode {
 bool pci_msi_domain_supports(struct pci_dev *dev, unsigned int feature_mask, enum support_mode mode);
 bool pci_setup_msi_device_domain(struct pci_dev *pdev, unsigned int hwsize);
 bool pci_setup_msix_device_domain(struct pci_dev *pdev, unsigned int hwsize);
+void pci_cond_remove_msi_device_domain(struct pci_dev *dev);
 
 /* Legacy (!IRQDOMAIN) fallbacks */
 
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

