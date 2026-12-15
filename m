Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47DE606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 23:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=F+ujtTp3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jptYx4k8xz3c1C;
	Wed, 16 Dec 2026 10:29:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797372794;
	cv=none; b=LWIWhSxhM0S8GYXa6i1ozo402yQuoxqdZ7pUqFDhkJSagymSmIlemxsY+GCLJvxiC6l3jtdxPv177PpOG83K+HG9l+6rihGXXZvk2tbeP0Hr5WnXECo3Yk/7NMRX84pcEib3/5+kC9HcmWidXgWBKQToyiL8N0imfotqeBES2KOxS3PDUsxmEuTB5gqRO+EnUY6KHR/Vz5b+LAYWho9dAjxTU20u0UkMrZiHYT/2x5TFjGLReQv6VX1FgxpdW1uLlOPWLDdnrYcqNS2ytaSFf2OUT4cJSzTcq4Ju2RE7VEK7xhRm/cmVINKNbMysXoGK4rWZPUZy8ayvC82lPzfZfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797372794; c=relaxed/relaxed;
	bh=5KBESQZbE5lOxbPxJVzYK5OKGEaS4+Srnnl6BUMeRHI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=KbHmvaiZsQ4d4nhazzWQJOuUt01CMUNdl+NGJdJ+AoywVHPENiV6QahN1x9iFsiCPV9sKVi3KFY5SJADvsgnIfkg0ddzLdeb2LSAZz7GB2SjABGtOnQORG0tdM4KEbtUMiUrUvrSh1LjK5BdFWTHjOQIRH45iSyiLtqrPQMKVwB4LgpKHuxj4Sc9oSOnk3b4mziKEMMM0z3yFGy97HKFxMymEJgfW/LKGhdlfOV8vOIQjcp5Eb/KYXPbjAKeWQaB00SCqtOJMxJcL4uLD9eV62tP/8Q6urPuJHWGdc00e2bbkUntb6HzPs/F3XncHWUGs/RU62hF94r+sF1K/pjCXg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=F+ujtTp3; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=F+ujtTp3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com [IPv6:2607:f8b0:4864:20::102d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprsN4Lrkz2xSN
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 09:13:11 +1100 (AEDT)
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so926133a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 14:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797372790; x=1797977590; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KBESQZbE5lOxbPxJVzYK5OKGEaS4+Srnnl6BUMeRHI=;
        b=F+ujtTp3rF5XqGluFgqf2p1MZFLWa3esiXOhMmUNXRyr5+QQeCMPaAfOP47HP/srUN
         8LR9P7yLlmBMXhT8mnkopRy7ULABIpFQnSXsRaqpzVZhEtrUF1ypMa+OU8OeenfNTO9D
         0J7iDK12BGvDxTSxWlZXA4ocuH7mjkFV4H2cIUl/L8W0g2c2eM/EZz+CdCPAbtL5LEKT
         tyymBlOdbmG5vymg6LRSPutYcRQP68xTLPtYXwhR2bJrMsJo1rxFiegcPEvaPpzQIguX
         8ZbWrWcVonFbR+TXvkoNxxE39hbDGuKwTR68wPiUY7QWGdzcI1MwYIp2l8p4fz+pShhE
         0iuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372790; x=1797977590;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KBESQZbE5lOxbPxJVzYK5OKGEaS4+Srnnl6BUMeRHI=;
        b=QLAHtlJisZYUBdknn6Ys1rNGzHDpINWw+gA1vQS06fSx9QdA6dJy6Cg9Ufp9mbm05p
         pydKgnRxco200puLLk8tPRwXmOWLQ8+1wu3ZY38cVw9bG/jJOMDX1vaPkzZaRbtkQe9W
         qEQ6fD9C2C3zBTFxwyHBA7ma63IU3wgLGy6V91D5t42+bcIOWzJb505SZwwiYZ9QPAkg
         SCjZ0/je6XmSsVSgbmBy82IqxdWlkiRoGTV1JGQU7LH4w2cfOnR2OCVSFN3cs5nZUb+H
         SWQhx3N3/rtciD4Vu5y/OTFH0n5AefbaieGaLzBs3YX8eq9FRb1KFeayJ7wC/xzprhUV
         pq3g==
X-Forwarded-Encrypted: i=1; AL+hErHrdMtNDSyyRUsSlyTdlbPBFH+67+O4EJzS3faVVprffsXmEcJwXHW/kKiSxzVGhLCeOfffW5R6jsOjPpM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG758W4WflEGzKkaDF/WazUZZSbxR0rlx9gp4J6exE+w/ub50ql
	+zVoLYJPOmzHgu1ChbSdfaSy1Xdv3ki3zTRE9W4lb69CDOs5BA65X5qj7AlfEk7VkmUx3+tWwDq
	VMabPCcHUOw==
X-Gm-Gg: AZFdTZdT3PZ+gwNDX0ZeMqU7AB/tzNVKNIL4XnRFkrMuanXBjFSCpCA5J2eo5QdzdJv
	uWSVLJK6LfBM13TjBblsfFtGXRFJsl1Jfwu0fg+eudill+r0+oju89pwz5FuzvLG6+yZvkUN+gs
	iQxkobppMDMn8HdQtNn4DXlaB2Z81zqHQmhzFYdqfb02cwvx+CjUw5kRp1lzptRtP2j2siIBFl5
	gogzlDvIxn9uAlTtm/MRbmGwE8NLrNiO93T7W1/2VL2aSMOW2eNTIdUBhjFa7/JrxBSrlx/sSS1
	97GqsndPpw146IwEW+bxax8iBndy8KVG6MmWFAPK/KiyoHFj2mbw28xa7+w1y9w+K9sq1bOD4qf
	AcOO1bA9T7SEmk9Oa+kJIHd11ympEeBti1JL8Urm8wCTGOLfkLMOIZ6eHfdSs0yOhJPrBCrRMKZ
	Y8w74fCQ5wG6TSwoA+Svf3Ru56FRmJZM0S9IiWlIP11JiVaacX9kj51Z8wWb4RB3pPahhlYey6I
	iZBL98LjEt+SvyZYTRQYaXbnxJ3p4aKrui3rTQB8KJpHoToApsV+5zHIrgWcUsmNQcJzpSmuOIB
	EntuzojOKXVV4OD4Qm14U1K0ZzJLm8+ANByvdkOHrdotDCyXEZMY4rH4pJfC7B/5rw8TZ4WPNhI
	5BnP9+gfjDx7dtWQ0mbLOP7WWA9CFZnOuaY+91w1cakgXQb7WUgSGEqRSwcMz1WzkvoC0ClV//4
	WBgQb/mdQlVkPzxsoo
X-Received: by 2002:a17:90b:1d51:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b94c902f00mr37680a91.18.1797372789568;
        Tue, 15 Dec 2026 14:13:09 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-90fa-ce94-a96a-7eec.sta.dodo.net.au. [2403:4800:34cf:9200:90fa:ce94:a96a:7eec])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm276465a91.4.2026.12.15.14.13.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 14:13:09 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	dri-devel@lists.freedesktop.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/amdgpu: don't unload MP1 at shutdown on PowerNV (OPAL)
Date: Wed, 16 Dec 2026 09:13:00 +1100
Message-ID: <20261215221300.49296-1-8@tle.id.au>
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
the unload there as well.

Resetting the slot afterwards is not an alternative. With the GPU in the
failed state, an EEH recovery of its slot completes, but the reset on
init then fails with the SMU not responding at all.

Tested on a Raptor Blackbird (POWER9, OPAL) with a PowerColor RX 6600 XT,
on 7.3.8: with this change, the GPU probes after a plain reboot, with the
command register still reading 0544.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5056
Signed-off-by: Trung Lê <8@tle.id.au>
---
Notes for reviewers (not for the commit message):

 - kexec looks like the same situation on any platform: the next kernel
   takes over without a platform reset. I have not tested it, so this patch
   leaves it alone. If it is wanted, the helper could also return
   kexec_in_progress.

 - I have only tested a card with SMU v11. I would appreciate advice on
   whether skipping the unload is right for other generations, and whether
   a firmware property would be a better test than FW_FEATURE_OPAL.

 - On warm boots there is also a delay of about 40 seconds between "register
   mmio size" and "detected ip block". It is not affected by this patch.

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471..c20b094 100644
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
@@ -2603,6 +2607,21 @@ amdgpu_pci_remove(struct pci_dev *pdev)
 	pci_wait_for_pending_transaction(pdev);
 }
 
+/*
+ * PrepareMp1ForUnload leaves the SMU waiting for the platform to reset the
+ * GPU. Where the firmware does not reset PCI devices when the machine is
+ * restarted, the SMU is still in that state when the next kernel probes the
+ * GPU, and it refuses the reset that the driver then needs.
+ */
+static bool amdgpu_no_platform_reset_on_restart(void)
+{
+#ifdef CONFIG_PPC_POWERNV
+	return firmware_has_feature(FW_FEATURE_OPAL);
+#else
+	return false;
+#endif
+}
+
 static void
 amdgpu_pci_shutdown(struct pci_dev *pdev)
 {
@@ -2621,7 +2640,7 @@ amdgpu_pci_shutdown(struct pci_dev *pdev)
 	 * unfortunately we can't detect certain
 	 * hypervisors so just do this all the time.
 	 */
-	if (!amdgpu_passthrough(adev))
+	if (!amdgpu_passthrough(adev) && !amdgpu_no_platform_reset_on_restart())
 		adev->mp1_state = PP_MP1_STATE_UNLOAD;
 	amdgpu_device_prepare(dev);
 	amdgpu_device_suspend(dev, true);

