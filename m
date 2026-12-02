Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0783606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:04:10 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfbyd4sZwz2xQK;
	Wed, 02 Dec 2026 23:04:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796213049;
	cv=none; b=eKl5tjQjRyAlZFv0kfkMsqHLoa7C7+6zHCMIIWq9P04CgG/mb70uSXnbiEQswYcpqJlpiw1Og0G/SpXVcMMYx0SycZM+GhQsQ3uS1SqiF9n2uVuXOCfRfOVIs8ggad8D0xNx6BnSirsXX8LIq5Rc08uUVRDGKkvG6ffLvQOftF7rgn626K/0k5brBJjw0sCxymS7XSSVRmr9FdT5D5j05jB29fFmG/a1NMkgOZNJejTVjttDGtcHq6OydPjAu9hawfPNEXZPKiXzf34bP1eoAOVXuolQa7ta0GvHL+9MWEr60H7RbbTZjLj5wQex0huInEeAPdT2ncR46SNyM8gcjA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796213049; c=relaxed/relaxed;
	bh=N4pmg3fJPYulsepP9p4vkvihHW7AnDoXvkDG7hUsOxI=;
	h=Message-Id:From:Date:Subject:To:Cc; b=HnxNryY1pODxkozva/5ijygHUqWyUniQ3qg8gvCjiitEklc6nJYDyGgFOmOrS2ZEt+dULdc00yZA75617CK1MuRDZsynYpvr5x2OCrlDGQQq/FCoFo3fJy0L7eWEMXTVLWcf3nNSs+DGj7mJ945uxC3OITFy/97siEbgKHXWyvhmU9/m/Ye3IN0s+LJu0ykfKFXS+PZIwfsfsmKEKyQ/0dScdIBaAwv+/Cqjq3Hk+apBu/DLYYF22npbNVMfG/vqfs6XnZyUFvvUO83IIGH9CaxfpVhZhBXF0uUjvhJEYhzRmlET3bJ8fyaNFOlfMCCjoPGAUqHdY0Cyg2p4LWd7Fg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=144.76.133.104; helo=mailout3.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=144.76.133.104; helo=mailout3.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfbyc3Fg4z2xPb
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 23:04:05 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id 28694EB6;
	Wed, 02 Dec 2026 13:04:00 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 098BE6029BC3; Wed,  2 Dec 2026 13:04:00 +0100 (CET)
Message-Id: <b52d25c02c4268d2f832b74c1abbcb20a01691f3.1796212287.git.lukas@wunner.de>
From: Lukas Wunner <lukas@wunner.de>
Date: Wed, 2 Dec 2026 13:04:00 +0100
Subject: [PATCH] PCI/DPC: Document spec update on Surprise Down errors
To: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org
Cc: Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Yazen Ghannam <yazen.ghannam@amd.com>, Sathyanarayanan Kuppuswamy <sathyanarayanan.kuppuswamy@linux.intel.com>, Keith Busch <kbusch@kernel.org>, Maciej Grochowski <Maciej.Grochowski@sony.com>, Sizhe Liu <liusizhe5@huawei.com>, Yicong Yang <yangyicong@hisilicon.com>, Sourabh Jain <sourabhjain@linux.ibm.com>, Oliver OHalloran <oohall@gmail.com>, linuxppc-dev@lists.ozlabs.org
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

When PCIe r1.1 introduced hotplug support in 2005, sec 3.2.1 was amended
to state that a transition from DL_Active to DL_Inactive must not cause a
Surprise Down error on hotplug ports capable of surprise removal.

But when PCIe r3.1 introduced DPC support in 2014, sec 6.7.6 was added
which states that:

   "Async removal may result in a transition from DL_Active to DL_Down in
    the Downstream Port. This transition may result in a Surprise Down
    error."

I raised this contradiction with our representative at the PCISIG Protocol
Working Group.  He noted that DL_Down is likewise nonsensical because it
is a Status Output, not a State (sec 3.2).  The PWG recently approved the
following new language for sec 6.7.6 as erratum B157, which will appear in
the next revision, either r7.1.1 or r7.2:

   "Async removal may result in a transition from DL_Active to DL_Inactive
    in the Downstream Port.  Error handling for this transition is defined
    in Section 3.2.1."

Commit 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
changed the DPC driver to handle Surprise Down errors per the old language
in sec 6.7.6.  This was needed for AMD Epyc systems.  No Intel system is
affected.

Document the spec update in the code comment introduced by the commit to
make it clear that the old spec language should not be followed by new
hardware implementations.

The functionality introduced by the commit might still be useful beyond
systems which adhere to the legacy behavior of sec 6.7.6:  Sec 3.2.1 does
allow Surprise Down errors on non-surprise-capable hotplug ports.  pciehp
binds to such ports and handles removal on Surprise Down.  It makes sense
for the DPC driver not to interfere with pciehp in such cases.

Fixes: 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
Signed-off-by: Lukas Wunner <lukas@wunner.de>
Cc: stable@vger.kernel.org # v6.9+
---
 drivers/pci/pcie/dpc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811..5538dde 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -374,8 +374,10 @@ static irqreturn_t dpc_handler(int irq, void *context)
 	struct pci_dev *pdev = context;
 
 	/*
-	 * According to PCIe r6.0 sec 6.7.6, errors are an expected side effect
-	 * of async removal and should be ignored by software.
+	 * From PCIe r3.1 to r7.1, sec 6.7.6 allowed Surprise Down errors as
+	 * a side effect of async removal which should be ignored by software.
+	 * Newer revisions point to sec 3.2.1 instead, whereby Surprise Down
+	 * errors are blocked on hotplug ports capable of surprise removal.
 	 */
 	if (dpc_is_surprise_removal(pdev)) {
 		dpc_handle_surprise_removal(pdev);
-- 
2.53.0


