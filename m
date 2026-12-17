Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C44606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D7TVWd7G
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqfMq0N1kz30Wg;
	Thu, 17 Dec 2026 16:23:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797485031;
	cv=none; b=lYDjw6ah77Vu/1M5nsqOsmDqkqu6tnXeAxzlOulN8k4NwG+Ogy+7SrFAD6OIF5YsV2f3ZfRmc+vdOqc0thryNAd9FldGch4aMvYNZcdPtnfFKAy8WUeSUbXxbWSeecTsMiN8jx8dtIfhwiXiOluzuBJFta0HxVmOWBqdBr9cJ4VOxP7gBvs1Hi0U21hIe2kho7WTDUtRwiRfihhnCCOpqvlo2q4xwPfYdeO9ADN2EJ1brUSM7cJ2svTFGzdQvJD4yVjGJ2Ka0u+QtkUdIE5x4+PuUha4wCUbBYGQmxyFB9yww/CUXGdtfeztuDCYCWfZAr9pZBvNBAPxZdGn/95XKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797485031; c=relaxed/relaxed;
	bh=/X2N1nYNdeVJP/t37RAlTuTSxKWLB1pKSi+NBo4vbLE=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=Br3U2SAKDgCmc7Ymq/h7TRdccF8VJGERdkuUcvuNOrsRh1mjMG7ZP8yuEpai7e0XHEoofsG0Sy3eDDFyDl/SvIZuYFikkoqlNd5D1JHRBfwPb3AhFtw8UzfO6iMzsxUcak52qPOELtxh4qhCukAnQZk4wQ9fW03t2pxsliB5fDJWFjKMJ+MgrWhmDZ0gQQI5c8l75d12FzJGqV6uOYwY9Jd/cWgmBgCvLNwKufDR0Q+yUbrKZaQQpj0RI0sJ62R276HvUbe3urr7mnQFs+lroYbYulARp8ZI9xzqYssc+E5wQUj9XQr82rvlcIt9wQJCfRuzz42KD1dM++IVY0q8uw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D7TVWd7G; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com; envelope-from=35hejaw0kdlumvocjykmdtvifbjjbgz.xjhgdipskkx-yzqgdnon.jugvwn.jmb@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D7TVWd7G;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com; envelope-from=35hejaw0kdlumvocjykmdtvifbjjbgz.xjhgdipskkx-yzqgdnon.jugvwn.jmb@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com [IPv6:2607:f8b0:4864:20::1045])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqfMp2Zcsz2yf0
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:23:50 +1100 (AEDT)
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso400686a91.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797485028; x=1798089828; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/X2N1nYNdeVJP/t37RAlTuTSxKWLB1pKSi+NBo4vbLE=;
        b=D7TVWd7G49x15ReGheHEmQnS4x8CrC4/peFgtFJmaMdvAeXXow6NITbYqC6Fve1KZz
         ut1Q/JPR8rETWupq3c66v6xjKdFrHOJbtbip0pXb1MANPlvscXa4VWH7qfiuJ5Pa2AOi
         LQUHS9eNKzo7CvWtrBQvHhgzyNshiiO2Zoc3wJImDCyw3WjSUjK+9AzC9odIs5bmLld8
         X8HQhUPxJb2bPLQZgLOCO5+RU8zBxcYYWuv8Pk6JOQYy3VS9UOagY25C/xQ4U2q/v9Pb
         tf3w/xgFP0gmtzLy9XkLBm9wNhbIuO3NtIBkM+e6qdNQHS5XDODPPON1mxsgXfeyaE2V
         2iWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485028; x=1798089828;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/X2N1nYNdeVJP/t37RAlTuTSxKWLB1pKSi+NBo4vbLE=;
        b=jCJK3JXCwgHQaSgGZhCYqYbe5bRqNrh4R4QCEuBfF9EK1qPTNOM74J3QT9ctjC6hJE
         Qpf2DX3jiBWeC6US0j3ndnNsPTDREJAPxQucpVuDBsV8VCxb0EEjO/NfbhU2x/Uc1Ubo
         FEfP8xT/S9K47skrt9AR6Gz5K190m7wBFeM+xLYNnKGhKbYr4QNA7e3HFdK0sz5MnSUZ
         hKdhE3W1ZGIvqojwhiFJ068O7L/LB7A2kqmSLRdpA/I4PCGz9iyFkEhlkYS4BDwYIjLE
         1h9ZCMdQz+6OwxVadQqiV6L3+f4vx2YkX/N7vyCUOjYxEK+7omjhf1HW/sp9UU/RL/YC
         Joeg==
X-Forwarded-Encrypted: i=1; AL+hErHhJ9eNGfxOBj7/lFUqJ4vmD2juDajEXvEFgjnIthOyA4IdGhe+uf/W/2ncHJbxaKoT3sCiqsaCYU251SQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFE4qw/6Z3b4w0NyrXU0vtXXSSGak93ykvboMwiBgODyH2BMQGi
	ZgVs6rdSDcHnh/0Nh0yZscpsOgKBxubwgROhgy82PTxmte4qwvjqmKR+iSCtopdi5SpdWrIEVPo
	tO3gCelrnF/Rv+eDgMWGOw0yFSTy7HhP+nQ==
X-Received: from pgcjt8-n2.prod.google.com ([2002:a05:6a02:8b08:20b0:ce3:ef5d:af29])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:1596:b0:3b9:76ef:21e4 with SMTP id 98e67ed59e1d1-3b976ef22eamr39941a91.11.1797485028225;
 Wed, 16 Dec 2026 21:23:48 -0800 (PST)
Date: Thu, 17 Dec 2026 05:23:48 +0000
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
Message-ID: <20261217052347.3310313-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Leave port in DPC if link does not go down
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Keith Busch <kbusch@kernel.org>, Lukas Wunner <lukas@wunner.de>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCIe r7.0 sec 6.2.11 requires software to leave a Downstream Port in
DPC until the Data Link Layer Link Active bit reads 0b; otherwise, the
result is undefined.

dpc_reset_link() only logs a message if the link is still active after
1000 msec and then clears DPC Trigger Status anyway, releasing the port
from DPC in violation of the spec.

- Fail recovery with PCI_ERS_RESULT_DISCONNECT and leave DPC Trigger
  Status set if the link does not go down, as is already done if the
  Root Port stays busy and in dpc_handle_surprise_removal().
- Log the timeout at KERN_ERR since recovery fails.

Ports that don't support Data Link Layer Link Active reporting are
unaffected, since pcie_wait_for_link() always succeeds for them.

As with any failed reset in pcie_do_recovery(), recovery aborts via
report_perm_failure_detected(), notifying drivers with
pci_channel_io_perm_failure and emitting PCI_ERS_RESULT_DISCONNECT
uevents without calling slot_reset() or resume().  The kernel does not
clear DPC Trigger Status later on, so the Port remains in DPC until
reboot or until DPC Trigger Status is cleared manually, e.g. by writing
1b to it with setpci once Data Link Layer Link Active reads 0b.

Fixes: 26e515713342 ("PCI: Add Downstream Port Containment driver")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---

I haven't seen the DLLLA timeout itself on real hardware, so this is a
spec-compliance fix.  On an arm64 system with a Switch Downstream Port,
normal DPC recovery is unchanged.  With the Port made inaccessible just
as dpc_handler() ran, on a kernel without the all-ones fix below, this
turns the false "device recovery successful" into a DISCONNECT after the
1s wait.

It applies independently of "PCI/DPC: Don't act on all-ones register
reads when handling DPC events":
https://lore.kernel.org/linux-pci/20261217052303.3309095-2-rathodpriyank@google.com/

 drivers/pci/pcie/dpc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..e98693817d77 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -152,8 +152,12 @@ pci_ers_result_t dpc_reset_link(struct pci_dev *pdev)
 	 * Wait until the Link is inactive, then clear DPC Trigger Status
 	 * to allow the Port to leave DPC.
 	 */
-	if (!pcie_wait_for_link(pdev, false))
-		pci_info(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n");
+	if (!pcie_wait_for_link(pdev, false)) {
+		pci_err(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n");
+		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
+		ret = PCI_ERS_RESULT_DISCONNECT;
+		goto out;
+	}
 
 	if (pdev->dpc_rp_extensions && dpc_wait_rp_inactive(pdev)) {
 		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e

