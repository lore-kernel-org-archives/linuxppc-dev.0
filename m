Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E900606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ek8GM8iq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRm54Ncz3dLG;
	Wed, 16 Dec 2026 08:54:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371668;
	cv=none; b=WwAZcwKfKhKXTnIZDLjE8VNq5J7LhPsAE8TkuN8IohVhCiQfGhp12WyErBwo+OjcehsrpJ84U9BiyyN1a1MHG9e690+yGzyo6F9hBWxpCJK4XMHZVK62cTsDg9Lhmg2UuFBXIY3Wa32q5AO5Fq5/Kdle8T6v28T3C0gD9KIA/WY7jZQCg645Iq2mOxNU0A1TvQ8I2ufuBO0IJSRvChP5hdu1cjPP8ekb2RzjE2izr9R7L0zEyemY86w1M6R2MIKAA+KeQPBWbhZZ1fEWfDq5vZrj6NX8lHZCHG3LKdyNzizdAZMOMKWe78nEXc+C6PTjftVu7ghMBY/FPZyUQQetjw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371668; c=relaxed/relaxed;
	bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=eujRYrOqkstzGTJwJUAe8K1YVrER6S3H5zAz3e0EBAlvZ4mJ8Y66HGfEBHUulcFta6skOJLo5jVE2aVxiDKvcx3o95V9QWMPORw5QIBL1locM2voUVCaqcnOIuzjJFeP16rHfj284ndQzqmSldhRwHti76QUOJC52fUsKiG4Nk7rhvATOw3RHLUmqgHKXDOZAhr+Z3Nr9hjAjB7/6m/J3Atoi2bYOW6Ksp9mqMG1si3FpYjYnhsKw0tVuaEqfW9aIDkpAP2oL7jpIU6JaR94bBWvFECBzASRfTcgp2GS3cwj1Aqzbjy109n57LOnFq1NYD7FH1OalVMnfaUMPqMWWg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ek8GM8iq; dkim-atps=neutral; spf=pass (client-ip=209.85.161.71; helo=mail-oo1-f71.google.com; envelope-from=3elchawgkdgugpdwodfnjrrjoh.frpolqxassf-ghyolvwv.rcodev.ruj@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ek8GM8iq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=209.85.161.71; helo=mail-oo1-f71.google.com; envelope-from=3elchawgkdgugpdwodfnjrrjoh.frpolqxassf-ghyolvwv.rcodev.ruj@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRl5s90z3dKm
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:27 +1100 (AEDT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71dfd94c032so904149eaf.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371665; x=1797976465; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
        b=ek8GM8iqKkxKi0g1tiFD1sC/qaqsFxO68Wfuuj2+FNFpbeMSAaC2hg3OAg95w/CvRV
         xGKJ6AvPT/ezm82SQugYyCAUsdo3x8UVrMzbWVmD5ztQNIUlTaZodXjwCGufDOVLEbGx
         gorI3zN+WOG0yL7kF6TBAYcC9PCMEFIAz9+98g9A2w05bEUOiWtmIfgAXL8ifsxl4367
         iEm7smt7Btu2snuPgMwf90EJ6dsJ6ezOA0sJ7/qB5020Wt8ew163cW2LYmGcAbl7A9M3
         Fv6bccELc9DiDyucUe4joxMjqygWkeJbsnVOfFwwrH3dD8vo4t87IZwC8L0+r9htetcC
         vgFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371665; x=1797976465;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
        b=f+kMWDU/v/gx1oZNrSQXjAEewaekaSYIC0/w98sx/zeMsAXTOgbSkjJo9JFDZIA3tV
         EQGXuqC9kI6/+eG7XwNndRScIGKqP/HGUCQbhqClQSRXvq6CxqpuEKaNb7r78L5zV8t3
         sn0I9CFD3lYQjCjIZdCq8SrG87DgJB+JyphM6LENbCynn7ULedf8fDcwM69Ny6F4HKQw
         +Cq24T23KaDY584U0n8gd/cKjHQCQtqAxIdM38JyofxGsHNhO2yWKZqIF/ugmOD905RI
         A+3bn2+9KElJr01X5GSlq4gseRyLfF6cAnj+KG1aGYGs9vYUttPLk8iYzlWZmLEfSXqI
         TNdw==
X-Forwarded-Encrypted: i=1; AL+hErFCqmdwe8rMgNwqH8NGTO2YmLxWc1YchqhPp1Mh9GHxc9trLQE+kFg2BPtb0P7SDBRcPPY3uTGbuuCw07k=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHR003/mDuae+yd7RawA2pShAQMr+6t0kcVVKdx+Ol91hTtpTEV
	9JtsNCUpfJ6BUycPOdEYjGjJ0n3MsaQ9UgTpEf4pJn6tH4jKeq6TOhXfXr3PXN3x4ahp21YrPzD
	bv+Pecl71Q2GrdQ==
X-Received: from jagi4-n1.prod.google.com ([2002:a05:6639:44:10b0:61a:c6d0:40f4])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:99b:b0:71b:87ac:6eda with SMTP id 006d021491bc7-71ff7513317mr62196eaf.73.1797371664861;
 Tue, 15 Dec 2026 13:54:24 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:00 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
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
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-15-dmatlack@google.com>
Subject: [PATCH v3 14/20] PCI/DPC: Save DPC state in the saved config store
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the DPC Control register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

DPC Control is now saved whenever the OS has DPC control, i.e. the host
bridge has native_dpc set, rather than only after the DPC service binds
to the port. Reserve the register in pci_reserve_dpc_state(), called
from pci_dpc_init(), only if native_dpc is set, and save and restore it
only if it was reserved.

PCI Firmware r3.3, Table 4-6, bit 7 says the OS must not modify DPC
unless firmware granted it control of DPC. Until now, DPC Control was
only saved once the DPC service bound to the port, since dpc_probe()
allocated the save buffer. The store has to be complete before device
setup finishes, so check the grant itself instead. native_dpc is final
before any device below the host bridge is enumerated.

Key the save and restore paths off dev->dpc_cap rather than
pci_is_pcie(). The old code relied on the save buffer existing only when
the capability did, and the store has no per-capability entry to check.

Signed-off-by: David Matlack <dmatlack@google.com>
---
This patch should be applied after commit b7e91bf93854 ("PCI/portdrv:
Bind DPC service based on host_bridge->native_dpc") in the PCI tree's
aer branch. Without that commit, the DPC service can also bind on ports
where the OS owns AER but not DPC. DPC Control is not saved on those
ports, so DPC is left disabled after the port is reset, e.g. during
error recovery.

 drivers/pci/pcie/dpc.c | 42 +++++++++++++++++++++---------------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index 2b779bd1d861..1cf683ef813d 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -45,34 +45,20 @@ static const char * const rp_pio_error_string[] = {
 
 void pci_save_dpc_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
-
-	if (!pci_is_pcie(dev))
-		return;
-
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_DPC);
-	if (!save_state)
+	if (!dev->dpc_cap ||
+	    !pci_saved_config_reserved(dev, dev->dpc_cap + PCI_EXP_DPC_CTL))
 		return;
 
-	cap = (u16 *)&save_state->cap.data[0];
-	pci_read_config_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL, cap);
+	pci_saved_config_save_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL);
 }
 
 void pci_restore_dpc_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
-
-	if (!pci_is_pcie(dev))
+	if (!dev->dpc_cap ||
+	    !pci_saved_config_reserved(dev, dev->dpc_cap + PCI_EXP_DPC_CTL))
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_DPC);
-	if (!save_state)
-		return;
-
-	cap = (u16 *)&save_state->cap.data[0];
-	pci_write_config_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL, *cap);
+	pci_saved_config_restore_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL);
 }
 
 static DECLARE_WAIT_QUEUE_HEAD(dpc_completed_waitqueue);
@@ -400,6 +386,19 @@ static irqreturn_t dpc_irq(int irq, void *context)
 	return IRQ_HANDLED;
 }
 
+static void pci_reserve_dpc_state(struct pci_dev *pdev)
+{
+	/*
+	 * The OS may only modify DPC Control if firmware granted it control of
+	 * DPC (PCI Firmware r3.3, Table 4-6), so only save and restore it then.
+	 */
+	if (!pci_find_host_bridge(pdev->bus)->native_dpc)
+		return;
+
+	pci_saved_config_reserve(pdev, pdev->dpc_cap + PCI_EXP_DPC_CTL,
+				 sizeof(u16));
+}
+
 void pci_dpc_init(struct pci_dev *pdev)
 {
 	u16 cap;
@@ -408,6 +407,8 @@ void pci_dpc_init(struct pci_dev *pdev)
 	if (!pdev->dpc_cap)
 		return;
 
+	pci_reserve_dpc_state(pdev);
+
 	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
 	if (!(cap & PCI_EXP_DPC_CAP_RP_EXT))
 		return;
@@ -499,7 +500,6 @@ static int dpc_probe(struct pcie_device *dev)
 		 FLAG(cap, PCI_EXP_DPC_CAP_SW_TRIGGER), pdev->dpc_rp_log_size,
 		 FLAG(cap, PCI_EXP_DPC_CAP_DL_ACTIVE));
 
-	pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_DPC, sizeof(u16));
 	return status;
 }
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


