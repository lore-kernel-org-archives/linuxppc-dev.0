Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40244606A33E
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BchDDwEE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrqB4W8lz3bcj;
	Tue, 22 Dec 2026 21:25:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935110;
	cv=none; b=ALoFGmDB08bnhjnpdnGJzW84keUt/Si+ss3pfXkD0rkz9paMlBOAVFSsq5vwJxUw3QIMEIfvir/zPS6lEc4hDdQLNZ4VgoPSvmVscrjIVz5jBqa3Uh1nAAH1zwdkGT21LbrAKdU+ju+x9cxP1X37MeAMnwVtg+7Mj4bDe5u53EnhEg4LoJu85vCSyotWa0KjyI5YdJ/O3w+TG5F2ctwE0952FyulzQkyfc4WSLjYoYaJZUZ3Vb39vCIdrt3A4v8cBgXrAG+2PfnWnjGCErKJElUgIXA83+B1eQh9MNxkHd53aqgYai4XJoGOuFwChs4TMblU/FNhIbZsWU6xi6cgZw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935110; c=relaxed/relaxed;
	bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=U0HfSarV6QHxxZXNt1eWJWyCiFUHmw+yEnx/zl/MYTZMOmQrNFt8HBm9eocULynb+HovCCOETNatO/xbF59hdFXSHdGKLPljF0PY5VxyLub62eZl6qEYy0GcLHPIj/AqomHU8NFZz0zWy5wQMacyGf+V735EMYRRjznMaJbJ7ZpJ45jxkMln2KBAwjGZQ0GeXSXinxPn8T1R2sNsm5F3/8jgG3FAChkkOiL7Ih0Won8QYgsgE7Z+vGliBI73x9Ebz/4KEE2WYdopSvkb6xyhv8T8vDgbdxJC69JHjGSVD70dFj2fNflSC/YqiPKaxN3r18O7slBXTHNIHgNCvJwGMA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BchDDwEE; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BchDDwEE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com [IPv6:2607:f8b0:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrq96ljMz3cFM
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:09 +1100 (AEDT)
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so451457b3a.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935108; x=1798539908; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
        b=BchDDwEETPsaSAOcJGp+RQ1KCtJRmEhpUMzMqJVVyEIerkaG+s4z6GNtVCdpWW/zB6
         eI009sDQdZWLNA7H47r1VYLGJMQjBWJOAH6NIPO34do19jo7GgbsT1SkRjTQ310b5wwu
         TU1Mdfej/m36kJTeeAsaBJr1qTltRx29TKmAck80llDbrKGAj9fQpgHSGbBXQgbGlPzn
         93lm3Sf7VrS3tDmqE3n3VWqE07hcbpw5mxvVEAQIJE/6BfbSl0JaBoBqwmTWixR2oMgz
         0ujbndsDcnYMU9ZxiocZ6Nfo2GjKWW5+hMvbP9PA7L3Bvy8aAc4jWxJAeiOVwOANWOiL
         z/Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935108; x=1798539908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
        b=STxuqitS0gfhf6DjYmga4pSNWZ/hEuD9s2Z9Kxz7OoMEwXbXQWfZSYQ58F4NiRz4Fp
         2m/FozhyyoUI7mJHM0yj7CzX02oL6rAcoePndhbHkANSvQBuv2eSe+NF3LqmmlEHta79
         pj33lmb3ya6TzqOvyRYZL66+IakTKTUrZvwJonvQbDh6I30y8Kc7GX49GWkxr0YaVBlr
         lWryW55X0Bn6uOuWf7sNwQ42Xhz2ctj4QMnWFZhKdQhJTqGVs2jreOX/PkeE3NBM2SrL
         tuOr6VyAdo86drBv7DWc3iEDw0Q8hzVjy11vp/dhM0iYLYB0zAk14x/65JwdyyNiWvwv
         PX7A==
X-Gm-Message-State: AB4q+uG8cGN/SqYqUbammbEMHmip46EDmATn8vKPytlzdAT1mD0irx2F
	RcHtORiHU3T0Fr8l6n5FIoLezRYDKi54IxtjkhHYTuVXPMnveDSsgOIT2mNb5Q==
X-Gm-Gg: AZFdTZccdKpnDQBpNjTAGcta2fT3DFv1HhIV6QNn9I2b5GmcNZBDpaVido+wpmMHHOg
	ugx9qDPi5U7DOwpg4W9BI/s0AMc2bbDzFlYj2M1gWyU3kv5WjdozeUyFKnA0KyaH7k1PgtA1XlP
	v4ulp2HEBVYHKkh26kQkg9C70LhxyTWODTVi9qj8T9nXTydUO/0DUdvDIfB5mGKAEMumIiBZWhA
	FR19tITl05XvakdYwLMC6Fx4Pu0Nf6jrKfw6O9fruAKdhQTt6nh4wQIXsdwxd5a1jTbfgrrArLa
	RPQ4H463oWw+tpL28loAR67KN+SonXgQS8AOhUAKwKat1i9rzgTkDyukX05uNKpdqUJjJIg3He5
	nfYst1itK2QqFX6GFqHHvtY5M2E47eyOXx+4GdLsk7TVyCsWZdcniwvgeMLiNuJ8rPolx1crEuW
	QzrtxkFB0t8dx8F2mikhUmyhjQgVDmtq0aCi6e4+XAK2r20EEg+WgB/xyFE9pYNdsvcyMevUecK
	1MzWeMG7Vf2kPJuRQdC2GKAVU09BLVX2GsoftvgUKMFcdqqibrptMhA4ZYigSSCEmkA/ucCkgta
	TQvVm7bESq5VlvKhgdlb1kP4oj++79zi8RnOHJ4ifYseN64sNT89JTDb
X-Received: by 2002:a17:90b:2807:b0:3b9:b938:9035 with SMTP id 98e67ed59e1d1-3bbbb7de9b4mr1513852a91.57.1797935107906;
        Tue, 22 Dec 2026 02:25:07 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:07 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 07/15] pseries/papr-hvpipe: Return -EFAULT from write() on a bad user buffer
Date: Tue, 22 Dec 2026 15:53:54 +0530
Message-Id: <0db1a38c0c66799228be5e4fa84a465d17a330d4.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write() which is given a buffer it cannot read from, should fail
with -EFAULT. That is the error for a bad address and it is what
read() of this file returns in the same situation.

But papr_hvpipe_handle_write() returns -EPERM instead, which wrongly
tells the user that the write is not permitted.

Fix this by returning -EFAULT.

While at it, keep the return value in a ssize_t. It was an unsigned
long which also had to hold the negative error codes.

Fixes: 56dbc6678bbb ("powerpc/pseries: Send payload with ibm,send-hvpipe-msg RTAS")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index dc3dad5205b0..8f9a7c11ae16 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -257,8 +257,9 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 {
 	struct hvpipe_source_info *src_info = file->private_data;
 	struct rtas_work_area *work_area, *work_buf;
-	unsigned long ret, len;
+	unsigned long len;
 	__be64 *area_be;
+	ssize_t ret;
 
 	/*
 	 * Return -ENXIO during migration
@@ -329,7 +330,7 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 		if (!ret)
 			ret = size + HVPIPE_HDR_LEN;
 	} else
-		ret = -EPERM;
+		ret = -EFAULT;
 
 	rtas_work_area_free(work_buf);
 out_work:
-- 
2.39.5


