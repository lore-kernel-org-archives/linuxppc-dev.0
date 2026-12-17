Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ADB606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 02:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T3aWgEWU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqZBb1VJqz3bV5;
	Thu, 17 Dec 2026 13:15:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::447"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797473735;
	cv=none; b=SoL57ZyPMpa4xSulSx6/vmosAIzavTcf1yoTm4OzWnyj/4Gd+VO2lOz/gu/CvQLrQBk3DNF3rz7lELcbxgDLdZYGngK+GNBVSFjlNDIDIKpN6UqlXOENJNh/1Qo1T7rHuYJqRT3H0H8XZ7X0tVqLNxNEnwyQjmvPwkLSfB910UfOzF1uvqi4VM/B7x1ixZS9aHsTHvxRCKdAKWhod9FhNeAHPyuO41mOe3SGiR7+XkurrSJTBrRYGNNfSQzgZAQ4jWND6CuYu+3CpdERZnqdi67lqRtTTEDvetijLaXZ9xoo6HaFg+7M1tv+BKmKjLzU2vldbFD6I87K+OZsaBBq3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797473735; c=relaxed/relaxed;
	bh=Ewb9MB6NiUt1G5JIupfpA6yFoUSp6ReL7Gt7igFX8G4=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=d2md56OHNdAtRX96Qzcb2HIMUB9uoLAoWC03yG4f6goL1fzEKXNYmyEbXxrMuoXfCX5WqaGygrJKQavxd08PqVnIzQVtGk2dFaJrP05h0IvzjjkKTlpArXZAmA0FR9dCpEkwMwlwwlL8Zgme6JSfckSXFot2CAD8RJYt6J9xNfjCum3ElDfiRpgjeu5dyr9xq3Aw+ZgMLGzgvCLCrkcOq+OxeVSrw4c4WJ5ITLmYj333Kpls5Dj+gma/SAU1dbBRbf0qFlP86tdaCPE6Jfk3GetoWeuNYoXLLrKtEOYkSz64wWnqxcyh09cgd3jQKKFafOeXCW6Cmptrbg1TLiLfzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T3aWgEWU; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::447; helo=mail-pf1-x447.google.com; envelope-from=3wkujaw0kddsoxqelamofvxkhdlldib.zljifkrummz-absifpqp.lwixyp.lod@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T3aWgEWU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::447; helo=mail-pf1-x447.google.com; envelope-from=3wkujaw0kddsoxqelamofvxkhdlldib.zljifkrummz-absifpqp.lwixyp.lod@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x447.google.com (mail-pf1-x447.google.com [IPv6:2607:f8b0:4864:20::447])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqZBY5Nvpz3bQq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 13:15:33 +1100 (AEDT)
Received: by mail-pf1-x447.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso197046b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 18:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797473731; x=1798078531; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ewb9MB6NiUt1G5JIupfpA6yFoUSp6ReL7Gt7igFX8G4=;
        b=T3aWgEWU1EjP207Y+LHBw8suYz+a0elI7oR7SrYVfYjizwnt7YKHJIQ9CTmkZAQI60
         JB28vyvddW3+33Wzn6/2GkjRF0nr3dec+cQMe4ebRFfbCWtFXot2yc1Wky2Pq1tBzfsI
         xpH8aCwXl8XIhQcSeAw2KqB745cW5qVuxlELIFAKUOzY08omZLFOY2RGT03wJMaANeKl
         Eii+wc4k0fjnh7vxMGeqD1vuW/ff1ZBaRgq4iGidXij60PANPIDS4+v3AsxtLnSHamWN
         UYfvfKnOI6y2s4JrMB9DhTpTQhWp/P/x4Tw24phRM7xW59GrE0dDBJfOcLpMUmz3um/T
         5zcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473731; x=1798078531;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ewb9MB6NiUt1G5JIupfpA6yFoUSp6ReL7Gt7igFX8G4=;
        b=w1bmjfz43qr5Cc2cRk76qTBzL/CuCQf+S1vtY9iz94wDiE9tzJZ9QUhZh0Gx6rQ1Ti
         42QX9+CfInAYvpOG4vivAgyZbdGr88/2zz2LXxZRzfZlMUWTJto6RjxEI5Ir1VC4YWm4
         C61/Qu9k4eTLpU3+FclGHYQNQIxqzQIdeKUzXbdodPbEIcvbrs54Ie7N289oq/irL8u5
         Ke4689cirLHvXMl/XYHbhxJMzoaW6uKychSrwcSje1Bh/q5xTH5tpf9O4cID9/pAamow
         fmoFI26WHvPxjsggt8BBgbOANuSMSoLR5VWW5w1Mqa3i/WLKf1ZSjWwiEPWHUourD32g
         bn3A==
X-Forwarded-Encrypted: i=1; AL+hErEGicrUaIUL8kf4QoqOYoHL1rTgPGJt4xQMP1mSZQFlmhxUGogEEJSV7pSeAEsvKAV1YIMu0qcJ9vCOlCA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEeHcMACNs5h3YMj4OaPaUwGMGZUMKN03TmZylXOiJHT8H+Fx8g
	CQa7flSPV3msgU6PuPeuSo7zjzfHLU3c0qfnXlcVf6zGXPjcmB81V1Lx2pL2DZLyVEAF5sG21tu
	kjlHbuvaqwqX+9Gu+EVLuphnLPUyFPArsHQ==
X-Received: from ploq3.prod.google.com ([2002:a17:903:1aa3:b0:2f4:9e50:37f4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d551:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f548cad6abmr2983975ad.66.1797473730734;
 Wed, 16 Dec 2026 18:15:30 -0800 (PST)
Date: Thu, 17 Dec 2026 02:15:30 +0000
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
Message-ID: <20261217021529.2588799-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Don't inherit firmware ERR_COR signaling settings
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dpc_enable() preserves all DPC Control bits other than DPC Trigger
Enable and DPC Interrupt Enable, so ERR_COR signaling configured by
firmware stays in effect after the OS takes control of DPC:

- If DPC ERR_COR Enable is Set, and either Correctable Error Reporting
  Enable in Device Control or DPC SIG_SFW Enable is Set, the port sends
  an ERR_COR Message each time DPC is triggered (PCIe r7.0 sec
  6.2.11.2).  DPC SIG_SFW Enable alone sends nothing; it is an
  alternative to Correctable Error Reporting Enable for gating DPC and
  DL_Active ERR_COR signaling (sec 7.9.14.3, Table 7-281).
- If DL_Active ERR_COR Enable is Set, and either Correctable Error
  Reporting Enable or DPC SIG_SFW Enable is Set, the port sends an
  ERR_COR Message each time the Link transitions to DL_Active (sec
  6.2.11.5).

The kernel uses DPC interrupts (and Data Link Layer State Changed
interrupts) and doesn't use these Messages.  DPC and DL_Active ERR_COR
signaling do not Set Correctable Error Detected, so AER logs them
without any associated error status.  The spec recommends that operating
systems use interrupts and describes ERR_COR signaling as primarily
intended for firmware.

Define the three DPC Control register bits used for ERR_COR signaling
(PCI_EXP_DPC_CTL_ERR_COR, PCI_EXP_DPC_CTL_DL_ACTIVE, and
PCI_EXP_DPC_CTL_SIG_SFW; PCIe r7.0 sec 7.9.14.3, Table 7-281) and clear
them in dpc_enable().  Clearing these bits is safe even when the
corresponding optional capabilities are not implemented, as their
default value is 0b.  This is a policy change: DPC Completion Control
and Poisoned TLP Egress Blocking Enable are left unchanged, and firmware
that handles DPC itself via EDR is unaffected because dpc_enable() is
only used when the OS controls DPC natively.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---

I've seen firmware leave DPC ERR_COR Enable set on a Switch Downstream
Port, so AER logged a correctable error on every DPC trigger with no
matching status.

 drivers/pci/pcie/dpc.c        | 8 +++++++-
 include/uapi/linux/pci_regs.h | 3 +++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..3d936615d007 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -461,7 +461,13 @@ static void dpc_enable(struct pcie_device *dev)
 			      PCI_EXP_DPC_STATUS_INTERRUPT);
 
 	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
-	ctl &= ~PCI_EXP_DPC_CTL_EN_MASK;
+	/*
+	 * DPC events are signaled with DPC interrupts.  Disable ERR_COR
+	 * signaling of DPC and DL_Active events, which firmware may have
+	 * enabled but the kernel doesn't use.
+	 */
+	ctl &= ~(PCI_EXP_DPC_CTL_EN_MASK | PCI_EXP_DPC_CTL_ERR_COR |
+		 PCI_EXP_DPC_CTL_DL_ACTIVE | PCI_EXP_DPC_CTL_SIG_SFW);
 	ctl |= PCI_EXP_DPC_CTL_EN_FATAL | PCI_EXP_DPC_CTL_INT_EN;
 	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_CTL, ctl);
 }
diff --git a/include/uapi/linux/pci_regs.h b/include/uapi/linux/pci_regs.h
index facaa324bd86..e9bf7f4d7594 100644
--- a/include/uapi/linux/pci_regs.h
+++ b/include/uapi/linux/pci_regs.h
@@ -1092,6 +1092,9 @@
 #define  PCI_EXP_DPC_CTL_EN_FATAL	0x0001	/* Enable trigger on ERR_FATAL message */
 #define  PCI_EXP_DPC_CTL_EN_NONFATAL	0x0002	/* Enable trigger on ERR_NONFATAL message */
 #define  PCI_EXP_DPC_CTL_INT_EN		0x0008	/* DPC Interrupt Enable */
+#define  PCI_EXP_DPC_CTL_ERR_COR	0x0010	/* DPC ERR_COR Enable */
+#define  PCI_EXP_DPC_CTL_DL_ACTIVE	0x0080	/* DL_Active ERR_COR Enable */
+#define  PCI_EXP_DPC_CTL_SIG_SFW	0x0100	/* DPC SIG_SFW Enable */
 
 #define PCI_EXP_DPC_STATUS		0x08	/* DPC Status */
 #define  PCI_EXP_DPC_STATUS_TRIGGER	    0x0001 /* Trigger Status */

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e

