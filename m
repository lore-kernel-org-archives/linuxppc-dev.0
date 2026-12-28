Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B7B606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 17:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCAJ4yR+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jykPS1CsHz2yhb;
	Tue, 29 Dec 2026 04:49:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1230"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798480188;
	cv=none; b=iUb8yzvj6HYaZ1iwi6rVjjPDSoIholHsUWAUSesvwNCM45yOfBgc1Pf7JdaA+UHs7vJsl5ziMDVU73YNAeeBDdCXzBaQEsetKe0y9SFfZRTxkiP4ptI1eiU0siLQYLf9tg9rksJyvPu3BQK0p4b8UD/F0dg3PFlmQ2Mklyl9gMAwffGSePIMeIuoQXQhWhXh5NwKjPX8Z3ZNocr+SFl9odA5tLKZs5wr2AwyUOxiBWHrl1HR410twXp1EwLVqLcBOYCc+NcQSNzGCsgMVe8NOGunElcA6bUSErA+6fWWv9xBGmBQcJWRS3OdpzP5Pc4dO+oCaLY54HVzr4JdOwMqbA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798480188; c=relaxed/relaxed;
	bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=l+ucFf/JBc3aRYLpLjZAL5sRiQZnTLemzzyWdNttlBGYquNoQC7N+oacixWYHepXI1sUrhhruNobzi3GAcN6VbldjgfqxBiuOf34Bm9SrikIoMmq19hkJ4EjFHWXLQu9w9jTePhIj4VwDvMvNYSADIay05kOSUBCaHje3qm0Pba0N+rHcdO8wKaUHAh75jbEa4JjdyKhTT6oYuIsse9J+zfaqKthxo1RptJTSBAOi7nA5G2o6Ut3slBPhdvvnYu/iG8f1v/eWYixQez8RECKcUxCqDCGmOFT1v09gFKXn6a0jTAiRwAzNy+f1AXCenn8UgmMPwMmVK1Y5qKn7LF4yQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCAJ4yR+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1230; helo=mail-dl1-x1230.google.com; envelope-from=bestswngs@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCAJ4yR+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1230; helo=mail-dl1-x1230.google.com; envelope-from=bestswngs@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1230.google.com (mail-dl1-x1230.google.com [IPv6:2607:f8b0:4864:20::1230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jykPQ5hrMz2yhY
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 04:49:46 +1100 (AEDT)
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3163068c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 09:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480184; x=1799084984; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
        b=nCAJ4yR+yaeZdbsYjwfinnT0qn6OcqsEhbsjwFlZe8O40/jHz+E6eifNBetaUtIwHF
         P6lvm4YmcWsGd4lwLbM1MwjjC3QOdhd6h+ebxR49GXitOCu6qHHCN+7itaCY0Ui4l2tK
         ChfLlR/zsSX3e4gJqrT8XVkjjn4nd2pd9ZAIzTPtfAXzX0Hpzccdf+QuukDnNZoz7XTD
         UGEkmgSrQk+ZOoGaZG54Q+ayMDmAYnbaf8Yg72szmSQ4v5R+Zxu1qRUY86kqYGwttAPH
         9DJejPWnVtfNXkhqApbND4Y6ncy90o5q7nnlFqvTdZZ4qMKKuKhYJ6s/uGNg2kOLxapm
         XKZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480184; x=1799084984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
        b=gOvbSUeguJHaQipipDHqgbzSNKZw+sn9p/1Q2dkI113QVDELw3x1UgVbpwvFFlfhqG
         3p3oQMFG6l6+NyJk6N10+uBm/Hs22Y+Sd+oInRgYbN1dt8S2lUo6QctFfRObxc6s8cMx
         0G0/G1eGGSOQ+LLQoKNR5uRQQY8b8bfrKM+lH626wiMyYrzSEPYHdxEQjXO87qeTR/Pu
         TTgE5meCaWAoewhP9iRx+v8YFD6FPG0cWN5C2xB6JSDdAZrttW9j3EvsOCuh2YhIzjUc
         FRUW+Zl0X/hyEX0aKVeXDSCeajDeWbqeMbi95lkkKVA/QTPX77/+YhREZDspDzVOHwDv
         3mWg==
X-Forwarded-Encrypted: i=1; AL+hErEG3upwjedkAszQSkZlWlnflKC4Bk1cOzdFmI8r9z/hLwdT4P1K8ztmpxafyNawGFjpE4sFukYdCXFqPH0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFYQFR4CODdl6kOdrXZmUedKQknfvUmGh9JS8iyL7BDoRPxwd2x
	xcprrWK94vA0JiPziyFoqoQomPaPKKdHQRQWvVwTmbbDj2K8r1xkNAog
X-Gm-Gg: AZFdTZe1yMls5rnpv3MCwpApyW1YQXoCboOM4XDOjZN1BqVlVLZ2klWs9N9BpICMv+m
	qc9OMHHekaORoLwiYwjbsnoUqQon3k4CrB2swiK8MAyq3qJ4sM1e8Yey7XMSJTuKx2TQfIO5BhY
	12/T0X/y8BUx7Sgcnv/k2RMfiUAe1HzxFqEs3bvyzdfwd9CfESY0xgpBUW+WRMfgnnRCLae5Gc7
	vC0+O6PR9EdZdXXw9Lp735JjX62pMo1kXj2cjj8L7Lw+15e84olFjTA3m2l/6EPWZyvfe1++Ta+
	aRK35b/Z8ystf+YBgCJcVWLFLS5GlnFxenaNL07U4Nw4DjnWw0PduIVO1fPflIp1EYjB6JoLI/x
	ULrPEuOi+k1tkTE6bLXeiNZtYUOedGb0Ubss07RRXxf7KLA3Xto7XUfdcNfMy/JL9cwvs1aE7xv
	XxlLNmhZtijMiVIjy2Z7c4orQqXFj3bgC1KojjOhbtDfMhpZymJhG8HrYsfl8hT5Hm2U04BOj/t
	Jm+ld8deT0g2947rptb82i6cYNxS0gP/7FKFG3I0rfj3uXReIZaUFK1Bj1Q0Z9L7LLbEuwu9UCz
	7sU3sg12LsMVJysdxVBDmQ+UkiNVQAmBrkIhroorlTjx0mKi7yeubUoFTKrXGMHprwzao9Vhe8j
	XImKmhUKIsEyQcxT/ekRZgUo=
X-Received: by 2002:a05:701b:2714:b0:1c8:2165:2c97 with SMTP id a92af1059eb24-1c9b7f9cd1bmr23728202c88.13.1798480183980;
        Mon, 28 Dec 2026 09:49:43 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm82100706c88.3.2026.12.28.09.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:49:43 -0800 (PST)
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
	co+f1852cd9e7afa305@bugs.sh,
	stable@vger.kernel.org,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH v2] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
Date: Mon, 28 Dec 2026 09:49:13 -0800
Message-ID: <20261228174911.1571684-3-bestswngs@gmail.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
registering the CRQ, which also avoids resetting crq_q->index after an
early interrupt advances it.

This change was developed with assistance from an LLM.

Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
Cc: stable@vger.kernel.org
Reported-by: <co+f1852cd9e7afa305@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
Changes in v2:
- Trim the backtrace in the commit message down to ibmvtpm_interrupt()
  as suggested by Jarkko.

v1: https://lore.kernel.org/r/20261217184504.3315792-3-bestswngs@gmail.com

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


