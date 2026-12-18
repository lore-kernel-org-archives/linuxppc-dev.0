Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BCA606A31D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=liTiEfTb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCxd3nWrz3bnJ;
	Fri, 18 Dec 2026 14:36:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::647"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797564997;
	cv=none; b=Dx4AxtCJixHpNDiQqh4HgHZVekVP8qxkaJN3XXZyM5YzOqBlW9jUE8bAMiUCuS7HdkHH3THinAyMgC9692Omnme3zguDBQcmYzodFX6qm0AJNXNm8l7MwICZPpH82ZoCC7mm9NSrM1f2OtVJUIBHa8ERq7NtDngwzbUPBLX6RBWrXQt9AaBEJ8Iqy0zMB83PXDM0BrG4nqlJxV41yx23hhW3bqfpNpkslI+2T3Jd31oMLLJIM8BEBr/Tsode0aeYUhX/DQVgfjoON2s+azH5kwa4UooIH0DYTtrIrFH5r60QlJr9kaBmW93PAJCPYfl/xfUPOjtfMmcu5KKkptrj3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797564997; c=relaxed/relaxed;
	bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=Tph4tgBRfthI0jfH83uUSU9ACzvQb0qycOuIIKpwlwrDT+0ebjiLexmCqFXcS8o8pZojGAp4ozhnsA1bkCstHLgyp/D+5EwVnZEtn857Lfduloa9ol5JiwiwK+7ankziz33K5TCBFWvcY//FC2FNUMqF61y7ubjbM0qc92UxHmIxXPcC7mgN7v5v2YrT9ozoydS5JyF7exeIsLn1D6LJgoeUWuvn9T/ZV/7oBDfuqXJPy17hMh9xqc+9wYKauajPM//91lhrtifdhV+TLa6ZyVhefB2+lbMdHcHRw1mo5Yhrgtbmu2FHw9Ss1vo7dQhVXMz0uyoSIIR5fGbf2Eu9OQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=liTiEfTb; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::647; helo=mail-pl1-x647.google.com; envelope-from=3qaokaw0kdig3m5t0p13uamzws00sxq.o0yxuz6911o-pq7xu454.0bxmn4.03s@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=liTiEfTb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::647; helo=mail-pl1-x647.google.com; envelope-from=3qaokaw0kdig3m5t0p13uamzws00sxq.o0yxuz6911o-pq7xu454.0bxmn4.03s@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x647.google.com (mail-pl1-x647.google.com [IPv6:2607:f8b0:4864:20::647])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCxc1g1sz3bfV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:36:35 +1100 (AEDT)
Received: by mail-pl1-x647.google.com with SMTP id d9443c01a7336-2f3fd180b58so22583235ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564994; x=1798169794; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
        b=liTiEfTb/jmlNLjlIh6MQwI4aFDwPpteHTEdXg3l6d58qRd7Sr5rWTx1PlDFetpxFl
         A+ijsAt8YAta+83JwHDSfxheCrRe2RznPccXiLqyW1a1JVPWai/KcvDQyecvM3SAHzss
         D7NQsT86Ymjdc+2piksP5wuX1lSxqrla50gH9qtS5sWYLOjJS7quOeWEUFSjefIKGR5n
         h7AJttxnRUhJ2QDcrXV9XKgWK6uVmpsAwyhz+XtDx9XQ68lUPL9vu1inqEPfL2CoE8h6
         aM3P7JZx4LOs7nvmhS/OTQ8aN19oAaPnHozdgtyVDpY3u96QEcAUjrIz8VW+iZr6O3W6
         Qzew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564994; x=1798169794;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
        b=tZ8W4Gf0mcz9RWKyJDptk+avRzkaogUu9PNMhgkcvD6f7YrMJVmvL98869kR2OTSN9
         TkeE7bANkFl5OYcSjbTXlz2hDb+CqJTCsDX5TO/NvDi5/m7wEbTiylKyb5SUTvZGm/3E
         9uyqcF35t1U0EcvPYUjYk3HwEt/fsU/kWtoy2OqoJZL9jl1WjTYyhOsY4RPXBj1oC5Dx
         T4HOf6qwLaH9Kmxfp8+WR9RmqkAawBWUk4V1GPukbGBPeOozrjZl9H+K2xuzY9Y4T1Md
         ZA1//v3flB1Q4gO0LOFiGOJZLEznGLudJjNCzaAHv5g3+BdSMiFIYr+jAmi9I7j6uT5D
         uMCg==
X-Forwarded-Encrypted: i=1; AL+hErFbklNDm8/PUBWBKQi3C0tVGFnCPvljB5ZEVSQUYit4/AN77nboaZEWifyj/NCaC0WhSW6KX4g2Nlc6+J0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE96KR0N4p/cfKi8o1GNjEMAjrMeQGUOY6XEhVW0ZhS6MjFPNV5
	4lA9AQVT7Znz/AoRRCEHXbkb0Mujszqdf6uFslNFWlTVy6vwbJTuMen6qvz00dQfs3cU5pDOEsV
	dfhuC9uSzf65OA6JDLVXYtniMRcxgaDdXvQ==
X-Received: from pjbmg6.prod.google.com ([2002:a17:90b:3706:b0:3b9:70f1:b1e1])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4c89:b0:3b5:728d:2d18 with SMTP id 98e67ed59e1d1-3b96f55add6mr3192303a91.2.1797564993235;
 Thu, 17 Dec 2026 19:36:33 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:28 +0000
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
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
Mime-Version: 1.0
References: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-4-rathodpriyank@google.com>
Subject: [PATCH 3/4] PCI/AER: Tell unsupported from failed resets in aer_root_reset()
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aer_root_reset() returns PCI_ERS_RESULT_DISCONNECT whenever the reset
returns an error, both when no reset was attempted and when a reset was
performed but failed.  Error recovery needs to tell the two apart in
order to decide whether the affected devices are still accessible.

- For an RCEC or RCiEP, probe for FLR support first.  If it is not
  supported, return PCI_ERS_RESULT_NONE.  Otherwise issue
  pcie_reset_flr(dev, PCI_RESET_DO_RESET): pcie_flr() returns -ENOTTY
  if the device's config space is inaccessible or if pci_dev_wait()
  fails after issuing FLR, in which case log FLR failure and return
  PCI_ERS_RESULT_DISCONNECT.  Any other non-zero error comes from
  pci_dev_reset_iommu_prepare() before FLR is issued, leaving the device
  accessible, so log that prepare failed and return PCI_ERS_RESULT_NONE.
- For a Port, return PCI_ERS_RESULT_NONE if pci_bus_error_reset() found
  no slot or bus reset method (-ENOTTY) and PCI_ERS_RESULT_DISCONNECT for
  any other error.

pcie_do_recovery() treats every result other than
PCI_ERS_RESULT_RECOVERED as a failed reset, so this does not change
behavior on its own.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/aer.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 1973b6eba6b3..da557adf5890 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -1912,6 +1912,7 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 	struct pci_dev *root;
 	int aer;
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	bool reset_failed = false;
 	u32 reg32;
 	int rc;
 
@@ -1936,13 +1937,29 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 		aer_disable_irq(root);
 
 	if (type == PCI_EXP_TYPE_RC_EC || type == PCI_EXP_TYPE_RC_END) {
-		rc = pcie_reset_flr(dev, PCI_RESET_DO_RESET);
-		if (!rc)
-			pci_info(dev, "has been reset\n");
-		else
+		rc = pcie_reset_flr(dev, PCI_RESET_PROBE);
+		if (rc) {
 			pci_info(dev, "not reset (no FLR support: %d)\n", rc);
+		} else {
+			rc = pcie_reset_flr(dev, PCI_RESET_DO_RESET);
+			/*
+			 * pcie_flr() returns -ENOTTY if config space is
+			 * inaccessible or pci_dev_wait() fails after FLR is
+			 * issued; any other error comes from
+			 * pci_dev_reset_iommu_prepare() before FLR is issued.
+			 */
+			reset_failed = rc == -ENOTTY;
+			if (reset_failed)
+				pci_info(dev, "FLR failed (%d)\n", rc);
+			else if (rc)
+				pci_info(dev, "not reset (FLR prepare failed: %d)\n",
+					 rc);
+			else
+				pci_info(dev, "has been reset\n");
+		}
 	} else {
 		rc = pci_bus_error_reset(dev);
+		reset_failed = rc && rc != -ENOTTY;
 		pci_info(dev, "%s Port link has been reset (%d)\n",
 			pci_is_root_bus(dev->bus) ? "Root" : "Downstream", rc);
 	}
@@ -1955,7 +1972,14 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 		aer_enable_irq(root);
 	}
 
-	return rc ? PCI_ERS_RESULT_DISCONNECT : PCI_ERS_RESULT_RECOVERED;
+	if (!rc)
+		return PCI_ERS_RESULT_RECOVERED;
+
+	/*
+	 * Only report devices as disconnected if they are inaccessible or a
+	 * reset was performed and failed, not if no reset was attempted.
+	 */
+	return reset_failed ? PCI_ERS_RESULT_DISCONNECT : PCI_ERS_RESULT_NONE;
 }
 
 static struct pcie_port_service_driver aerdriver = {

