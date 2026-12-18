Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D2A606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TfxDRQ2z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrDNp3V9Cz30VQ;
	Fri, 18 Dec 2026 14:56:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::246"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797566202;
	cv=none; b=oocE0R4P3a3Qtp5Ro8C9ZcYxKflXwdhCkLwdeDDrhGCsQjfLwzcRSU/2KnuAv48pQPlXvoZKoSQZzo6opFHIZZ+Jo3ciFb719ohpNQtuo9GgyiVepjDIGFUPwMif+yyHR6z8xqcV6F/q38hgk6sQvs6ErkVhcba2LNk1tkaKaU5BCoYAKNyYzPmP3JtelwWpRpR88tBTolkaLFLHEvpCPtfeP2ldGM6ngJ9xkRUT0Texw0YK67zAVnTp0nlX+8t3ubDB4hG9FYvL02mkjjMydF5S2eQ2oe5WLa1sD6pDvDuNiXL1XvnRBFdkWx3I2JUgoNkzI1RhZ7LoiO55djpP/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797566202; c=relaxed/relaxed;
	bh=Z39HyumUou4ukGX5U6xkxROBpnzxYmse7T83jJBwjo0=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=FjSlQ43Wwd2lye0VEPk2swjOoYmZbKo+k4Acn27GcQZGimL3pA4bXscNPFR7kL/kyDGzavzQzJzu5ZPmfSpNdC7/eaaZiba61RtM6chPkgNQ833MxHt0L5pk3O73NtNWOgQJyO+cLT422IedXVG9ccboyUsOoDGacmXYbv/emMkxdw+Oj9AFP2xHwApc6Hvtgbq7sELf+9fjsIMyYwwT2Zr/unx4m6YZoi++TF5VeyVw31HL5xtiH2VffEy13M4lhmVa5N8KCKYrjEbiozEaZh2+2213a5m6oppOvXNk4kc59eca+ubqxb18HpT21pgC8TSiwoZr13f6oRwxsQhXaQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TfxDRQ2z; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::246; helo=mail-oi1-x246.google.com; envelope-from=39q4kaw0kdec0j2qxmy0r7jwtpxxpun.lxvurw36yyl-mn4ur121.x8ujk1.x0p@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TfxDRQ2z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::246; helo=mail-oi1-x246.google.com; envelope-from=39q4kaw0kdec0j2qxmy0r7jwtpxxpun.lxvurw36yyl-mn4ur121.x8ujk1.x0p@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oi1-x246.google.com (mail-oi1-x246.google.com [IPv6:2607:f8b0:4864:20::246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrDNn58nfz30DY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:56:41 +1100 (AEDT)
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-4b597558c4cso2361304b6e.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797566199; x=1798170999; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z39HyumUou4ukGX5U6xkxROBpnzxYmse7T83jJBwjo0=;
        b=TfxDRQ2ze3ji5WcxbNQz0hrU8FBF4g3avvfc2vIeMS/uBbYunLLHgvLgavhhfj4Sir
         N7RpdXyEIbC7Km5zgnUdxZXXkOtz/l6Zk2NG1ZUsnrWmSyBniBnz9cY83ARDMzOJOioE
         VZYYAg5qdtIacmkSTB4BWxnE8jBBC2izm12Q7ygnarbPErNphxlUVQMC7/Pc3TVoL/Y9
         +bzWQl2W8+rKdGCFmRniaoqqDPgJMUa7V/MhdyXVeLMVDzWwlTZRnKOKtvd4ABtI57VJ
         Giu61IVYvbqO5cPzvbZQD9vIqMPHwnpcrmrLdl0admmYACyuMk8xM1YLg9FGPbYR+hFY
         mjFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566199; x=1798170999;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z39HyumUou4ukGX5U6xkxROBpnzxYmse7T83jJBwjo0=;
        b=FtFRNyjtd1H3NOsxe7EJwOpClFqanDJajaqmrBepQbwnxmcGGZzjOgeDw3uuF2yUsR
         f2ccPReVzyVKzi3xHEAvCa5r7bzK77FPnZT7zW0LK9k0CT2oiLBd0fYQc3/hRTtfK73Q
         mK4sNe01kh3AVSxoQs9pNpC0PhJGWVmQr5qRmFcmdkpq2ulMHoVqFdR9Je66odpYpAQF
         1ZDaGKpLJQwNOt++Lxr/8+fsXOurHbb9JNKiWT/2JDwSVfmdh/L2cWya+7gKztSuSGWe
         68SxNVKSmtbPKwhREM8oGpnwznKBdFP2qnrdqrD9tW7m+gJn3bhOwnoXysPept9fHbOZ
         me6A==
X-Forwarded-Encrypted: i=1; AL+hErGMRMDydRn1FbPt1AdvEhxkRP7jx78dJn3Tx6b8RT/4evGCPy+miS/DQpYbrWiNuBcJJ+AwALuo42tec4o=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH0P20mxXmth6Afkcj5rXNKPi4PaPJhzKi62FNUhM3uvJwh8hA6
	mWnC+yGFKpSwNVYvSdyIVAkwwajdR1zcWjntWYm71JA+JoWpO3bGtWAvaxTr6+EZYuajJ8kosVJ
	lI/G0OBFJ4uTX96QcTRmdq52psor00K1iPg==
X-Received: from ilbek16-n1.prod.google.com ([2002:a05:6e02:4f10:10b0:54e:9371:e0d7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f07:b0:573:399d:d487 with SMTP id 5614622812f47-583c0cbb995mr799922b6e.65.1797566198899;
 Thu, 17 Dec 2026 19:56:38 -0800 (PST)
Date: Fri, 18 Dec 2026 03:56:38 +0000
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
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218035638.3506594-1-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Fix DPC Control read-modify-write on enable and disable
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Keith Busch <kbusch@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dpc_enable() and dpc_disable() do a read-modify-write of the DPC Control
register (PCIe r7.0 sec 7.9.14.3):

- If the read fails and returns ~0, the write-back sets DPC Software
  Trigger and the enable bits of optional features that software must
  not Set unless they are supported.  In dpc_enable() it also enables
  DPC, so a write that reaches the port triggers DPC immediately.

- DPC Trigger Enable is a 2-bit field in which 01b and 10b both enable
  DPC, but dpc_disable() only clears bit 0.  The kernel only ever writes
  01b, so this matters only if something else, e.g. setpci or firmware,
  changed the field after probe, but in that case DPC stays enabled
  after suspend or driver removal.

Abort without writing DPC Status or DPC Control if DPC Control reads ~0,
warn and return -EIO from dpc_enable() so dpc_probe() fails cleanly
instead of logging DPC as enabled, retaining the threaded IRQ, and
registering a DPC save buffer, and clear the whole Trigger Enable field
on disable.  Have dpc_resume() continue returning 0 so
pcie_port_device_resume() still resumes sibling port services.

Fixes: 26e515713342 ("PCI: Add Downstream Port Containment driver")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Notes:
This patch sits on top of "PCI/DPC: Don't inherit firmware ERR_COR
signaling settings" (https://lore.kernel.org/linux-pci/20261217021529.2588799-2-rathodpriyank@google.com/).

I verified this exact commit in QEMU q35 (pcie-root-port with native port
services, CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_ATOMIC_SLEEP=y) using an
out-of-tree pci_ops proxy and kprobes test module emulating a PCIe DPC
Extended Capability and injecting 0xffff reads on DPC Control:
- dpc_disable() with DPC Control Trigger Enable = 10b (0x000a): clears
  full PCI_EXP_DPC_CTL_EN_MASK (0x000a -> 0x0000), instead of leaving 10b
  (0x0002).
- dpc_disable() with DPC Control reading 0xffff: aborts with 0 DPC
  Control writes, instead of writing back 0xfff6.
- dpc_probe() with DPC Control reading 0xffff: logs the warning, issues 0
  DPC Status/Control writes, fails probe with -EIO, unwinds the pcie-dpc
  IRQ, and skips DPC save-buffer registration, instead of writing 0xfe6d
  and succeeding probe.
- Normal bind/unbind (0x0192 -> 0x0009 -> 0x0000) works unchanged; during
  suspend/resume (pm_test=devices), dpc_resume() with DPC Control reading
  0xffff logs the warning with 0 DPC Status/Control writes and returns 0
  so sibling port services (including pcie_bwctrl after dpc) still
  resume.

 drivers/pci/pcie/dpc.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index 3d936615d007..ef2302c1304f 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -447,12 +447,18 @@ void pci_dpc_init(struct pci_dev *pdev)
 	}
 }
 
-static void dpc_enable(struct pcie_device *dev)
+static int dpc_enable(struct pcie_device *dev)
 {
 	struct pci_dev *pdev = dev->port;
 	int dpc = pdev->dpc_cap;
 	u16 ctl;
 
+	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
+	if (PCI_POSSIBLE_ERROR(ctl)) {
+		pci_warn(pdev, "cannot read DPC Control, DPC not enabled\n");
+		return -EIO;
+	}
+
 	/*
 	 * Clear DPC Interrupt Status so we don't get an interrupt for an
 	 * old event when setting DPC Interrupt Enable.
@@ -460,7 +466,6 @@ static void dpc_enable(struct pcie_device *dev)
 	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_STATUS,
 			      PCI_EXP_DPC_STATUS_INTERRUPT);
 
-	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
 	/*
 	 * DPC events are signaled with DPC interrupts.  Disable ERR_COR
 	 * signaling of DPC and DL_Active events, which firmware may have
@@ -470,6 +475,8 @@ static void dpc_enable(struct pcie_device *dev)
 		 PCI_EXP_DPC_CTL_DL_ACTIVE | PCI_EXP_DPC_CTL_SIG_SFW);
 	ctl |= PCI_EXP_DPC_CTL_EN_FATAL | PCI_EXP_DPC_CTL_INT_EN;
 	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_CTL, ctl);
+
+	return 0;
 }
 
 static void dpc_disable(struct pcie_device *dev)
@@ -480,7 +487,9 @@ static void dpc_disable(struct pcie_device *dev)
 
 	/* Disable DPC triggering and DPC interrupts */
 	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
-	ctl &= ~(PCI_EXP_DPC_CTL_EN_FATAL | PCI_EXP_DPC_CTL_INT_EN);
+	if (PCI_POSSIBLE_ERROR(ctl))
+		return;
+	ctl &= ~(PCI_EXP_DPC_CTL_EN_MASK | PCI_EXP_DPC_CTL_INT_EN);
 	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_CTL, ctl);
 }
 
@@ -501,9 +510,11 @@ static int dpc_probe(struct pcie_device *dev)
 		return status;
 	}
 
-	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
-	dpc_enable(dev);
+	status = dpc_enable(dev);
+	if (status)
+		return status;
 
+	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
 	pci_info(pdev, "enabled with IRQ %d\n", dev->irq);
 	pci_info(pdev, "error containment capabilities: Int Msg #%d, RPExt%c PoisonedTLP%c SwTrigger%c RP PIO Log %d, DL_ActiveErr%c\n",
 		 cap & PCI_EXP_DPC_IRQ, FLAG(cap, PCI_EXP_DPC_CAP_RP_EXT),
@@ -523,6 +534,10 @@ static int dpc_suspend(struct pcie_device *dev)
 
 static int dpc_resume(struct pcie_device *dev)
 {
+	/*
+	 * Ignore dpc_enable() errors so pcie_port_device_resume() still
+	 * resumes sibling port services.
+	 */
 	dpc_enable(dev);
 	return 0;
 }

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
prerequisite-patch-id: 78c41b59f470abdcc787831a851a7b4671dbe2c9

