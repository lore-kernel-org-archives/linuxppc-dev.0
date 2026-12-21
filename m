Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3519A606A334
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5q7IyaY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTSh3yrDz3c78;
	Tue, 22 Dec 2026 06:52:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882772;
	cv=none; b=LXAAV0XRclZqCdF6oab9PBhYTvC5iNop0cANLeLeauQPWoUER41H4N5ahZ8Qx6+GYFMZp2wyPwwP84c02D16w5o56UOfQXJQ82hwCUwxikClmAQ1cXqSuqVBhlksDc1tcy7QrfGGKIfqXCNrAD3VFS2oSq4b513/Gu9E/mUlPzdtQP02uIkUzItKUx5GczckllKTHxKG/RumbVxWNRNHsV1OQX+YCzQ4lpG2Cma1sZLBuQDNAGGncTWRTAi9qN/oAw1Cuj1SpjfwJQtZobfhy9A37LpmZsJOIgzqcTCeUtHszjKNDpHyPi3EQToBNw1jAyEU1n2RDH754bHBjStUgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882772; c=relaxed/relaxed;
	bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=XqPuBz2HB0HVW1O1tf+n+guyNtOUEEFa97XjyxVfZw3bca01meKHnk/f0KUJdxq8MI+/EKFTWBiDUsf2Af/JCxkgw9zIk0ZZKx7xDAbFHOFF51YRU5zin6LVvbi22/1w5c6vCQrOdKO0KSOssdIW4f6EZ5FtHbBlYoW8kkXMSxZEj54y8jidLpq/4tNwrRQf/yjk3B8Yhstg9R0Bqkkzj0DHb2j1UBV/RuyMiIWHcJxqPmHqYDITVl72Gz1x1fLTY8+V+jQ5oBHYbYpXcx1cgJcPr4LT6lcbOgdsJy1Hy23rbdU9zIfza++aVoZ4uHwbKD5m155DruFYPo4UnDEqvg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5q7IyaY; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42f; helo=mail-pf1-x42f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5q7IyaY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42f; helo=mail-pf1-x42f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42f.google.com (mail-pf1-x42f.google.com [IPv6:2607:f8b0:4864:20::42f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTSg66k5z3c4l
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:52:51 +1100 (AEDT)
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8f22cb83019so47716b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882770; x=1798487570; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
        b=Q5q7IyaY5VIMy7SA3wxLIbH4aRSfGSA0l0O2xctIqhXRBSTKq1evf4i4ziFrsLbAgW
         QZshF7UqNCjwjFwlXRRkR6WmeUdRcraAX3bsatZmF8EELWy2wQsISjJ6B4L29crZgz5V
         uiM9+FDW/O73zuLI4Aegw/a0x1zvdbE2E4oheP05KrPnNWDyAlz06c/vVGVVSfcXpOqH
         ki9MboVrznoLnr0c66mH0KP8YazkfxGy3QEXwDLch3wT0fI0Xbiti8SAIXWz2UdOOsMp
         7oqeJ4CzrfDVdXKndEbxDmSnc0YXs4bAwZONKgjzVuin3OeMUuNmbNQ/cXpZpLly/0pU
         PtTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882770; x=1798487570;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
        b=hVhTf87aPLNilc4zCfgoswSRgTnfYlxfJoaArqJ0/hL9MO3KTXkxEHggRzMuDqr7x1
         oBlQkn0LVmPfCFVp+bVFXQha5U5nKVmbjzE+uQxV6dAqMuSidE8f8ryZH6QOXnfIy20d
         2bhmCbBpoeH3EFjWEb0DUdruc7U9k6pwAxEbVs2CxJ1zf4GNWOpJqWP1KN7JWkqGUjXG
         inkQBh7z6QOljiwPiTZmLuffoctJDJgjV2Pjn+bbR0jY9ZFw/reRtpDvX4phjuWYETG1
         p2Q8R1NVE+vhHNx9/7K1+m/qWVsoo+/lKHT+4UJuK6N6pfobpeVfTcYLpVkFPUi68O28
         DVtg==
X-Gm-Message-State: AB4q+uGVlREJqUdmRPzox5sBye8Z/RRbgnk4oTrioIM2gIFC3pSMelVR
	xv7W/+JtXrQBS79Xzl7Ua6Hi5FE3zTruNMbj5a4BXsp+o1hZKD8cCpkOeM8RVQ==
X-Gm-Gg: AZFdTZf43CMWLNCBHjXLZn1IpkYdT5P/E09Ck94TyZhZMsWJw0fverHdspfur8D9Mlb
	edEeZm1eqjRvZTw/g4A6mnUgzyMTdWyqvnsktk6jbHG3lM5QNWLvVshu1wOWoripptNerGp4G+z
	0SdlQguk4s6RlKfmoUVMljFOzWJIuJb8URm9mg0UunOq3BmD63Y9ABZFhMjCxn6Z1u/JJi8lOxT
	U2ZohoA7VDoWsb7hyNMJCwA3+aFt/sv9KKd/26LC9nmcHaVepVmavAPMsAUO5DallVkAUbIsqVF
	dnI/92q6O3JQ0ybwXAsPnKmk5RkHTsSTZGOR0LOatzETC3GmUw80bhOyGxlTxQVihLW9R6mbSUk
	reFmsxawfn0iggeXDhE95PAIUOHU5PdALUIxh+BTyHHKHNmeAsOZYBJtLHi49vOKA8KclEPL6E5
	0a+BWcC912ZsFImx2W0GP+8mZqdUTchjxlp4yceQC2yFdg19rS4gxVFgahtX3a3d11oUFiTRngd
	kURypFEgeTJvcYWv/7k4WXeIjh1XUbdJDcF+zeJ0b3oTbicPit59OUq2HNgFT+rXdfXuvICBNYW
	EGfyHFVSvtaEzmFOmJMl6Q7v3ZFe92Pi/SzdOM5kXMqme5Skvy1NNw4=
X-Received: by 2002:a17:90b:17c3:b0:3b9:b547:abc6 with SMTP id 98e67ed59e1d1-3b9b547b29amr6119592a91.13.1797882769726;
        Mon, 21 Dec 2026 11:52:49 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:49 -0800 (PST)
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
Subject: [RFC 08/10] pseries/papr-hvpipe: Hold the RTAS lock for ibm,receive-hvpipe-msg
Date: Tue, 22 Dec 2026 01:21:18 +0530
Message-Id: <88d36b6933e3439a73421c1c65a4fc3f59c38b89.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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

ibm,receive-hvpipe-msg has a lock in the RTAS function table and
rtas.c expects the caller to hold it:

	/*
	 * If there is a per-function lock, it must be held by the
	 * caller.
	 */
	if (func->lock)
		lockdep_assert_held(func->lock);

The driver takes the lock for the send call but not for the receive
call, so every rtas_ibm_receive_hvpipe_msg() can trip this lockdep
assertion.

Fix it by holding rtas_ibm_receive_hvpipe_msg_lock for the receive
call.

Fixes: cebdb522fd3e ("powerpc/pseries: Receive payload with ibm,receive-hvpipe-msg RTAS")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/include/asm/rtas.h              | 1 +
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/arch/powerpc/include/asm/rtas.h b/arch/powerpc/include/asm/rtas.h
index d046bbd5017d..3883fcfec2fe 100644
--- a/arch/powerpc/include/asm/rtas.h
+++ b/arch/powerpc/include/asm/rtas.h
@@ -527,6 +527,7 @@ extern struct mutex rtas_ibm_get_indices_lock;
 extern struct mutex rtas_ibm_set_dynamic_indicator_lock;
 extern struct mutex rtas_ibm_get_dynamic_sensor_state_lock;
 extern struct mutex rtas_ibm_physical_attestation_lock;
+extern struct mutex rtas_ibm_receive_hvpipe_msg_lock;
 extern struct mutex rtas_ibm_send_hvpipe_msg_lock;
 
 #define GLOBAL_INTERRUPT_QUEUE 9005
diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 8f9a7c11ae16..4151ca345d6d 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -222,7 +222,9 @@ static int hvpipe_rtas_recv_msg(char __user *buf, int size)
 	 * so that pipe is not blocked - this func is called
 	 * with NULL buf.
 	 */
+	mutex_lock(&rtas_ibm_receive_hvpipe_msg_lock);
 	ret = rtas_ibm_receive_hvpipe_msg(work_area, &srcID, &bytes_written);
+	mutex_unlock(&rtas_ibm_receive_hvpipe_msg_lock);
 	if (ret) {
 		pr_err("ibm,receive-hvpipe-msg failed with %d\n", ret);
 		goto out;
-- 
2.39.5


