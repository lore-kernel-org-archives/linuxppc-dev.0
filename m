Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3554D606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 23:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=PgYYiz7K
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jptnL5Wlyz3cMH;
	Wed, 16 Dec 2026 10:39:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797377990;
	cv=none; b=Lb7wmjkfk11uUXRgG0NE+OuNemSW9s9bgvXXzVnlqr31E76Lc3tGCR5PF6CWrXSDQ9lsluNy0GMmKNenvrIv7+fsbTlPBaBlO8siZS4Lo89ovQv+JaHpchaDzMWC7y9dIgYLMIaDe8gRV/bzbeNMJNBsOrk1mJ6aMvo5VH08Gap5xvxZgU4H8UWXglXV8R4GYBU5b6kjKMgB7c7tWaGKA+GcMMseGx7OGnQ/eD+UVrkEaFEPHsCfc48Xdykhw8H8cyk1HE2IXMTC29NvL91Fye+z2GEzdHw/Hk410GbSERdhGeT6XuYB8+AYzFeyXHjGs7uIouwwfj/5N7ZPrllc4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797377990; c=relaxed/relaxed;
	bh=PTxjV+Wnyc0ld7SjG1cevgSClD52eRLerByCh70u7/0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=fSNIFO0wv0lqmRglMEYr8nrdNfl3GeeyeaMTsJ3Vqt66WRoP8IwnBziszMCc6xD5oEEdEGXF2M2aWFSRxPElg+dsJCCRm1EzMnCIZDs6cnsXYVvK+hGBifkZWhU0WTQ8vhAnytXtgfe9d7k5xrExlrjBDTF60YvPQlqHKOx3Ia55bDIhLz/C8rG74Dqkcj8ULo2+nzPYOVCtxyLXsK1k7WF8GxGb8mT9zhWYSbfraoMUarJBtgfye1UJ6tY8dOuVejLGELzvZdQ09D6iuIK5ui25QuZW4kYLfCPiWThbqmPPF+7mM7obXKpEZCvcHqerH5QRC0Ta1ShSngBaxZPeog==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=PgYYiz7K; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=PgYYiz7K;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com [IPv6:2607:f8b0:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jptnJ6dqfz3cM8
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 10:39:48 +1100 (AEDT)
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso812679b3a.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 15:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797377985; x=1797982785; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PTxjV+Wnyc0ld7SjG1cevgSClD52eRLerByCh70u7/0=;
        b=PgYYiz7KHRBfzn+2IikC+9t2D4WRrApF6EZYXd8ct7/eoOO8XPIRV2u8FiZa0Dpqlq
         NPFeR0CP7PpbgzSh8yi77eaIs2Q9G6/AuI0SBKZ4yigYVhvLEbYkcQq35SjwWc7qYOnm
         ULztqBphyQYhoJkK3ixZ9Upv+aRnfZKpfVpfJZO7v6rXxuIAGIVUK1jUArLxF8sfiTh3
         4fViK5rynR73TPXzVLPm03MzZYR5iPXhfe5FYhLHUXK93AuUwc4nfDRClPowusMpyrx+
         Oqj5NOUkEmHZsjZMg60pjgnD+xwxuPndiXO/We0/BYVuQS/6lDC1ZZx77qbWU6Yj3YUX
         Tong==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377985; x=1797982785;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PTxjV+Wnyc0ld7SjG1cevgSClD52eRLerByCh70u7/0=;
        b=P9e5ecUJarsLyivXFsSAbu3zxuoXZ6Sig/qHs0HZgwSS6PGOuzckmeMNcqtH996EKg
         EVAyLJOCpmnG+lGUEmHgFOgnRFGLuQrd7gpGTD9TQIg77vsrZUFoIrSYgWjDOJndtwvX
         6Tlr/vYJg9ZGe3V3FxDAzle5KWAR+oXd5izx5wswJ9eDuZYsRuDJux4Vcs1U+1D8MJNt
         fm//IKNG9yc9+6oOjTV6VTvAt1cHmo+EjvdGFMpUYptALf40GjqZEy3DyY/jP0W8W34b
         JAAu8giBy2YXT9Ci5b8Ti/bBEuTDsvMWZuYvFiRuxEjPmTaXCD0D8O72X3VosLR1r65+
         f/4Q==
X-Forwarded-Encrypted: i=1; AL+hErGsbdC7t65CbX6AZlWxt4Uo9aUtL+pvI6NSliRWzGWTyIoXCH/W8JM+OKUvSPR49MXhnpvJsplUtVutoAw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFZ6mSc4RaETlGIgegqlGHqNdCFzM8vHAPxfSbW5peP2t/QhqeN
	uE2AaJCYW80eUflqIm0r8PxPKxDsF/3gdebVQ0/MqfLjyIihdJdabjGH+CGe1k93QnM=
X-Gm-Gg: AZFdTZdNVUspqAzbj3C8yBuO1DrmqaGMtDkD2N1u1Voq9OA5QeH2C1J/h2ZjHr13qTb
	s7Jwuf5FemR6AcZYuPeTFaxz4vmpqK03M03zdLBOw70JncgstBsnGdFUVFALWCxaVHlmuYgWGwV
	O99gg4nMMqLmkjHGwLoP0L68YaRtQ1mxwEMFZaiEmAS5NgyMrlKUtAJqLx0eJ5+UBMnEd37F1cM
	WqjIP2ZwpJK61xY+FutanLr+4I8Yuu7adUX/rnKG42KxWCodWObelW5G2olq5vcXGLRYKqF8+3l
	pL9orEburmPcQLloTBzljbQByB3fi3Qv4F39/nOqm1DKgLANhotEeb5FyO1SbNM78hj93mPRiGt
	/5pGeSEKfcsfDaQqmZeBzhDIIo464pGWOAgoB9HLj5PuwcZKq0kR9f64zim07bEctH/nMGT1dLv
	ZAfUtghD/DDcLmlJRdA8Fzdz79shu51/WPqd5Otyu6hqEd20IdPPBTIRd1GuHokq7n8i/Q/HgWA
	YUrWDq2DFIDLtIAtzR7305DazGQSdBufxygmGfrnO2dG2OBflHX3Att/XuJdYNticm+4g6mDbAf
	SzpcuiyDEK2o0nel4HD7sHMLLNM+Ee+kij9E7TxSE8M0mAiJDf5rpAwu9fP8sGqVv1Mrq/WsULo
	DVhZTRU50h9U9wvCN5JOWoqXSxV45iFGsfRNWvRtRNK+VK1kB88jtjXOz3EN33RAYSfnYmYhMvI
	0dNRoO6gSe5Luh/4E=
X-Received: by 2002:a05:6a00:23d2:b0:8e3:962f:8a51 with SMTP id d2e1a72fcca58-8f0a360e74amr235213b3a.49.1797377985344;
        Tue, 15 Dec 2026 15:39:45 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-90fa-ce94-a96a-7eec.sta.dodo.net.au. [2403:4800:34cf:9200:90fa:ce94:a96a:7eec])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm3423526b3a.13.2026.12.15.15.39.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 15:39:45 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	dri-devel@lists.freedesktop.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13
Date: Wed, 16 Dec 2026 10:39:33 +1100
Message-ID: <20261215233933.51378-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Background, for those who have not met these machines: OpenPOWER systems
(IBM POWER8 and POWER9 servers, and the Raptor Talos II and Blackbird
desktop boards) run Linux on bare metal as the "powernv" platform. Their
firmware is OPAL, not a BIOS or UEFI. Two things about it matter here:

 - It does not run a video option ROM. The GPU is posted by amdgpu.
 - When the machine is restarted, a card in a PCIe slot is neither power
   cycled nor reset. It reaches the next kernel in the state the previous
   one left it in.

The result is that on these machines a Radeon card works after a cold
boot, but gives no picture after any restart ("reboot"), until power has
been removed. The machine itself boots normally. amdgpu fails to probe:
on a Navi 23 (RX 6600 XT), the MODE1 reset it does on init is refused by
the SMU.

  amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
  amdgpu 0000:03:00.0: MODE1 reset
  amdgpu 0000:03:00.0: GPU mode1 reset
  amdgpu 0000:03:00.0: SMU: valid command, bad prerequisites msg_reg: 2 resp_reg: fd
  amdgpu 0000:03:00.0: GPU psp mode1 reset
  amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff, read: 70000 exp: 80000000
  amdgpu 0000:03:00.0: PSP firmware loading failed
  amdgpu 0000:03:00.0: hw_init of IP block <psp> failed -22
  amdgpu 0000:03:00.0: Fatal error during GPU init

The first line shows that the card was not reset: its PCI command
register still has bus mastering enabled (0544). After a cold boot it
reads 0140.

The cause is in the shutdown path. amdgpu_pci_shutdown() sets mp1_state
to PP_MP1_STATE_UNLOAD, so the SMU is sent PrepareMp1ForUnload on every
shutdown and restart. That leaves the SMU waiting for the platform to
reset the GPU. PC firmware does that on a restart, so the next kernel
finds a fresh card. OPAL does not, so the next kernel finds the SMU still
unloaded, and the SMU refuses the reset.

If the driver is unbound before the restart instead, which does not send
PrepareMp1ForUnload, the same reset on the next boot succeeds:

  amdgpu 0000:03:00.0: enabling device (0140 -> 0142)
  amdgpu 0000:03:00.0: MODE1 reset
  amdgpu 0000:03:00.0: GPU mode1 reset
  amdgpu 0000:03:00.0: GPU smu mode1 reset
  amdgpu 0000:03:00.0: GPU posting now...
  amdgpu 0000:03:00.0: SMU is initialized successfully!

The unload is already skipped for a GPU that is passed through to a
virtual machine, where restarting the guest does not reset the GPU
either. A restart under OPAL is the same situation on bare metal, so skip
the unload there as well, for SMU versions before 13.

SMU 13 and 14 are left as they are. They rely on PrepareMp1ForUnload to
disable their DPM features, as smu_disable_dpms() returns early for them,
and they request the MODE1 reset through the debug mailbox, which does
not depend on the unload state. The driver already sends them the unload
when it is unbound, too. I have no such card to test on this platform.

Resetting the slot afterwards is not an alternative. With the GPU in the
failed state, an EEH recovery of its slot completes, but the reset on
init then fails with the SMU not responding at all.

Tested on a Raptor Blackbird (POWER9, OPAL) with a PowerColor RX 6600 XT,
on 7.3.8: with this change, the GPU probes after a plain reboot, with the
command register still reading 0544.

Fixes: a3a09142f43c ("drm/amdgpu: put the SMC into the proper state on reset/unload")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5056
Signed-off-by: Trung Lê <8@tle.id.au>
---
Changes in v2:
 - Only skip the unload for MP1 versions before 13.0.0. SMU 13 and 14
   depend on it and can be reset regardless (Sashiko review).
 - Add a Fixes tag (Sashiko review).
 - Re-tested on the same machine and card (7.3.8): the GPU still probes
   after a plain reboot.

Notes for reviewers (not for the commit message):

 - kexec looks like the same situation on any platform: the next kernel
   takes over without a platform reset. I have not tested it, so this patch
   leaves it alone.

 - I have only tested a card with SMU v11 (Navi 23). I would appreciate
   advice on whether a firmware property would be a better test than
   FW_FEATURE_OPAL.

 - On warm boots there is also a delay of about 40 seconds between "register
   mmio size" and "detected ip block". It is not affected by this patch.

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471..d29e0e5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -40,6 +40,10 @@
 #include <linux/suspend.h>
 #include <linux/vga_switcheroo.h>
 
+#ifdef CONFIG_PPC_POWERNV
+#include <asm/firmware.h>
+#endif
+
 #include "amdgpu.h"
 #include "amdgpu_amdkfd.h"
 #include "amdgpu_dma_buf.h"
@@ -2603,6 +2607,25 @@ amdgpu_pci_remove(struct pci_dev *pdev)
 	pci_wait_for_pending_transaction(pdev);
 }
 
+/*
+ * PrepareMp1ForUnload leaves the SMU waiting for the platform to reset the
+ * GPU. Where the firmware does not reset PCI devices when the machine is
+ * restarted, the SMU is still in that state when the next kernel probes the
+ * GPU, and before SMU 13 it then refuses the reset that the driver needs.
+ *
+ * SMU 13 and later are left alone: they rely on the unload to disable their
+ * DPM features, and they request the reset through the debug mailbox.
+ */
+static bool amdgpu_skip_mp1_unload_on_shutdown(struct amdgpu_device *adev)
+{
+#ifdef CONFIG_PPC_POWERNV
+	return firmware_has_feature(FW_FEATURE_OPAL) &&
+	       amdgpu_ip_version(adev, MP1_HWIP, 0) < IP_VERSION(13, 0, 0);
+#else
+	return false;
+#endif
+}
+
 static void
 amdgpu_pci_shutdown(struct pci_dev *pdev)
 {
@@ -2621,7 +2644,7 @@ amdgpu_pci_shutdown(struct pci_dev *pdev)
 	 * unfortunately we can't detect certain
 	 * hypervisors so just do this all the time.
 	 */
-	if (!amdgpu_passthrough(adev))
+	if (!amdgpu_passthrough(adev) && !amdgpu_skip_mp1_unload_on_shutdown(adev))
 		adev->mp1_state = PP_MP1_STATE_UNLOAD;
 	amdgpu_device_prepare(dev);
 	amdgpu_device_suspend(dev, true);

