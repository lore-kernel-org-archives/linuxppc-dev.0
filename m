Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FA3606A323
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 18:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dhg8O7N8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr0940wxsz2yjq;
	Fri, 18 Dec 2026 05:45:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797533144;
	cv=none; b=gBKJd3mQFEzFIBA+Pj3sePWRTex93E/mI5UrWbI3jyHoqc2aj2IMPwgej6ZJ2/TTpsKk9jAtoNwbJ0vVmGiogowwrz4243o/kgOxqIxeeZm54w/oc2nQQk3jYPmzSk9kKgVH39vwq4TOvwlcW4MNvv9TvCM9G1+Vi9QdwaHrJAvw/8AL8YtsmhdksJFGsWR9H5cbfPehHxiM9Em2oZC1EQdEUAILRFEQoCo9gaTqG3tfH3UfDpFnbpZdWkDm2qmlA9o50UrgjwMuclEtzSir9lrbNnEbuBI02USWOXUk8eD06silFWtR2d8jGDgOScju4xC4oQXs+6iwVYqkdhM3DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797533144; c=relaxed/relaxed;
	bh=TsQagf9RdehTswxhu3KnpYAQuxKh2C41HoXlb9GdXTw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=EW6pf2rD91+73bsAn8jp0iIGmgZ6RstEhH4iYy7ZdKM78C9NBxEeG4PYPboqMczJw4mWGlMyA+JGKy7d46WTH36hVhPtGU4MxM7jEPDlMZCWT6YyLhJiwbFdZLJZZZgNlgIQPpF8cDfSb6/FEAdN26f/N2CY4HsmMs8IvHrYLstadgjYfElosroCiBQdDiPF+xpTYriri3rIagXleusYD0Iz288k61grygxP3qv0x3yBElcYM60QrY415YeSM2YiL4lj/B50jzL6tPfO6YMxXcGh4JfUsyzFwiOCwsGPvtJhBaHvURtZCP26pVAHXVODT4y4tYH/3uh5pcoUb/TyaA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dhg8O7N8; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com; envelope-from=bestswngs@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dhg8O7N8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com; envelope-from=bestswngs@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com [IPv6:2607:f8b0:4864:20::132b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr0925nk1z2yhV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 05:45:42 +1100 (AEDT)
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1654626eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 10:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533140; x=1798137940; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TsQagf9RdehTswxhu3KnpYAQuxKh2C41HoXlb9GdXTw=;
        b=Dhg8O7N8yv1l+l7xmEPEuKNtjjomE9axvohqfwXQQCJrrA68miysIIJaYKusH1zjDM
         WNeKF102whrRLUycVYNiyfNZYhiGh5O5oP42u3Wpa+qMu4wSafwlNfUaW3I+hkVJ53He
         vXtPchpkscoE838nFuc1Kp0FtdJzrEsFiNV9tKtSmoF7ItN49WJuKe93GSPfDpACAEHc
         KPbWVawIzziOT7pOsQpeXRZxl+wwqYYDreiTGJfRDBl5dVt9y2JJp7/A3Rwa2G+3dMCq
         n7Gt3sWi53kIhaPQzag+IVAY9j94qpQQAzU0ZSMD5NLinQEJgw0QOshERbZxZ/uVNpZA
         ugnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533140; x=1798137940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TsQagf9RdehTswxhu3KnpYAQuxKh2C41HoXlb9GdXTw=;
        b=Pk4by+2b5Fl2itDwvVkaLw1uz4pHrU53M5+Rg0O7b9YhOOZ0WhsV4D3Uxx/Rjh7YHx
         /X/+pRLA4K3XUWBZeKlgn0KMT3hq+ssxFeWhL3jQ1L3BbYUgQSFDitx9oZzsCORMArv5
         bSGN1GMyIg8yBykp96i4Bnr89tQbtcG21mnEQn74iN+KDiemsQXbjiVNKwmY5x+2yeUT
         5VT+qPmz5ehSQ9zaK8DQZmZXrnsNzNW7pPPlyF5p60wMckGWTvQKff2wZZ+aNHY9zNC/
         27C5M3M/SlxDHtOJoOnONlTT3vcEFCD2h602YtwFi84/KHOy5lxhKfyIngtUYOzYWo5F
         yzUA==
X-Forwarded-Encrypted: i=1; AL+hErHCpnKk/8WZgsXklL9XinScelGJHFNGaRtBwLDjVpYUgcJQKfNDDA98kngx/Wmte9pK2EMp5QlYx0jCdis=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGe0gVOftybKBoH0Jr/zGD86RaM92jJwWQKGafX8V93EHx+Zby7
	R9JG3rBYTaLDroYSUOERSoIPOvYS+9o9WATww7l0Ie8h8NYKirmVr0nL
X-Gm-Gg: AZFdTZfkf79q/LuTVh8oYiXd3yFIB6DOU7Hrl5hVvcy801vchCZjq6pu/30CzZPLiXf
	VKDF/IVv7APIU5Apjn7fm7wfF77GRfidXQ7j6aH8nIkkLUhT9SvmIKlhTrS2bJyL+bP6Oq7ff+f
	N161RRge29m7QhSte70J5fym/GEvN54WTaGxuW4GDLnNNDou70mmcfrK91IMVe38fZQpmbU0WfC
	fp/CnkL7II4N3xeZ8vTsflTRVPMc6FAYJn+UZJ0dN4fS+zMfXXWggQZORFBzfFac35zAv/UZ6qA
	RkwGm2TF2Excqk0p4DWT5gp6idvsheQeAkDRqK7FWpucRm5VgLt13GX6ECz5hoVwAy5SM7+mmRe
	xTiH6WZkGu3vfWLxoS+yd+GiqX3GAiCB98AvjsyjyIGhCo5CzUQSZXVdeBtt2Zq1XcYcW1an48F
	YYadlbcI2iWBybcKC8eMhkQIOisu0yV2ZFb5SacIdh2LNJb4Re3eQJ7NuVSuDlP+9AEo45CqQxF
	CMDMNbd7M/ccn93wqOE57KTXo2Ie1jY4XTBLNIltCnU7kSIXUfaSbcy442Nh2pC1VjJcMGUGk3+
	oDjo/sh76z2wMU1LLZI0hdcDU97rE/L28bx7JeXARII7Ys6nn/3QxkSogYrw9UO7ieiCjloIGU2
	+LYg8Pk2ZofqDqjzLDLLtSUU=
X-Received: by 2002:a05:7300:d4c3:b0:389:a992:beeb with SMTP id 5a478bee46e88-38a725c2023mr3409160eec.14.1797533139701;
        Thu, 17 Dec 2026 10:45:39 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm14941618eec.18.2026.12.17.10.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:45:39 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linux-integrity@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	co+f1852cd9e7afa305@bugs.sh,
	stable@vger.kernel.org
Subject: [PATCH] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
Date: Thu, 17 Dec 2026 10:45:06 -0800
Message-ID: <20261217184504.3315792-3-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), and
calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
completion after ibmvtpm_reset_crq() re-registers the queue across
kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:

  BUG: Kernel NULL pointer dereference on read at 0x00000000
  Oops: Kernel access of bad area, sig: 11 [#1]
  NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kernel/sched/wait.c:153)
  Call Trace:
   ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/tpm/tpm_ibmvtpm.c:579)
   __handle_irq_event_percpu (kernel/irq/handle.c:209)
   handle_irq_event (kernel/irq/handle.c:246 kernel/irq/handle.c:263)
   handle_fasteoi_irq (kernel/irq/chip.c:768)
   generic_handle_irq (include/linux/irqdesc.h:188 kernel/irq/irqdesc.c:687 kernel/irq/irqdesc.c:702)
   __do_irq (arch/powerpc/kernel/irq.c:259)
   do_IRQ (arch/powerpc/kernel/irq.c:269 arch/powerpc/kernel/irq.c:308 arch/powerpc/kernel/irq.c:315 arch/powerpc/kernel/irq.c:313)
   hardware_interrupt_common_virt (arch/powerpc/kernel/exceptions-64s.S:1652)
   ---- interrupt: 500 at plpar_hcall_norets (arch/powerpc/platforms/pseries/hvCall.S:126)
   LR: vio_enable_interrupts (arch/powerpc/platforms/pseries/vio.c:1712)
   tpm_ibmvtpm_probe (drivers/char/tpm/tpm_ibmvtpm.c:655)
   vio_bus_probe (arch/powerpc/platforms/pseries/vio.c:1240)
   really_probe (drivers/base/dd.c:707)
   __driver_probe_device (drivers/base/dd.c:869)
   device_driver_attach (drivers/base/dd.c:1211)
   bind_store (drivers/base/bus.c:267)
   drv_attr_store (drivers/base/bus.c:125)
   sysfs_kf_write (fs/sysfs/file.c:145)
   kernfs_fop_write_iter (fs/kernfs/file.c:351)
   vfs_write (fs/read_write.c:575 fs/read_write.c:667)
   ksys_write (fs/read_write.c:719)
   system_call_exception (arch/powerpc/kernel/syscall.c:42)
   system_call_common (arch/powerpc/kernel/interrupt_64.S:289)
  Kernel panic - not syncing: Aiee, killing interrupt handler!

Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
registering the CRQ, which also avoids resetting crq_q->index after an
early interrupt advances it.

This change was developed with assistance from an LLM.

Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
Reported-by: <co+f1852cd9e7afa305@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Cc: stable@vger.kernel.org
---
 drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 51c7e2add3d2..08efc48a5a5c 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	}
 
 	crq_q->num_entry = CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
+	crq_q->index = 0;
 	init_waitqueue_head(&crq_q->wq);
+	init_waitqueue_head(&ibmvtpm->wq);
 	ibmvtpm->crq_dma_handle = dma_map_single(dev, crq_q->crq_addr,
 						 CRQ_RES_BUF_SIZE,
 						 DMA_BIDIRECTIONAL);
@@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 		goto init_irq_cleanup;
 	}
 
-	init_waitqueue_head(&ibmvtpm->wq);
-
-	crq_q->index = 0;
-
 	dev_set_drvdata(&chip->dev, ibmvtpm);
 
 	spin_lock_init(&ibmvtpm->rtce_lock);

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1


