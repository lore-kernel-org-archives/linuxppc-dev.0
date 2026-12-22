Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE17A606A337
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 23:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=b/sY5clu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv9hC0vzMz3cH7;
	Wed, 23 Dec 2026 10:05:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797980715;
	cv=none; b=a12NjaXLBSf17FD7CuumT4ZK/XSDqG00Ux9MF7424Ohg6U/6+wa3UfeHrkZnJqwSx1IfNcK9c5+3E8xuGCjYxIGwQdzvSroPXLYwoajEnk7OaU+M5n3S4usYRbi+XJ1xl6rX5o54uB/XW+/LzMgCmP8LD+w5DJHWwYkKUsoAWsnKYgcONpHH3ciIfbFlES33n8WSpNFNEZikWBdmiOJIhKJH/Pmbd16UwwN0zV6DfCas+YnmBqq7ACmiY4hi56iGoc3IoySxqArgdrfkTONhfnL9AIU7g1PYHQOmkb+AcFiJGXXiyHx/JsdQ2vsKAB67VIIklHovUJSVDmfTEMmg0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797980715; c=relaxed/relaxed;
	bh=KdV4NVQVvuJ7uOYO5jLhRfzjrkZKXIXsqCyS6ifhQ3I=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Z0xbLBqeK27dBpiRSIjFkSKxLWkex/awoxe4txrs6+mQTovYKpd7F65NMwAlvHS/c+1L/fZcnlOVOpVYKGliQ3uxU6pYBSJnF6gmA/s8XPnehbevBkHDnIDJjl7Q1pLsqH9dI+9hGBwuFIFwROYNjkGE0gQmDj2ktE3wSTubshPgoSYGsmHzjhijKvQ/CBMc6H73QAZF6D9rDkCOSIlfy6jw8pz6VmcDFOJT8dwfv4O7L/jj3n2RRY0rKvlx5vbR87x5Dgl8bjtDo9DuAyb3R8Q34jilUkTnuSwANrWc4XKDLKMG7N6GubY2uGjPFL6fCkgzs+gMng8YOQT7ASuHSw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=b/sY5clu; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=b/sY5clu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com [IPv6:2607:f8b0:4864:20::62d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv9hB3ScDz3cHC
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 10:05:14 +1100 (AEDT)
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f775b08c86so7187895ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 15:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980712; x=1798585512; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KdV4NVQVvuJ7uOYO5jLhRfzjrkZKXIXsqCyS6ifhQ3I=;
        b=b/sY5clugoKMiReVhDcunu0hEPgUVdIDxsWB6J0/XYftssmOaVeR04R/B7bggu9VDt
         Hsyft0m9/rsZOG+o2QGAK2/8E7Uch+f8MneadBKlGrpZXh9EDb8QROo0+PVB86p6IKaq
         lCyBHi5N7igvlt6fOZAOfmxaKlwYMcUHcj9AE95sT05wSFLu9Mj0NBVkjfeyH3Z8XI0+
         1zs4PVjPfWptQxIjzP2XQZvBaIuEjDAtU56znvpFcAUuh+XoesKOEY2osh0Hxq+WRwme
         jxIgykIYddBbtyeI9URbsnQva1ZSDaBjpRgz30mrayPghHH/XmPFWup2STphA2ZVtJAx
         ANxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980712; x=1798585512;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdV4NVQVvuJ7uOYO5jLhRfzjrkZKXIXsqCyS6ifhQ3I=;
        b=Rj9G0oWptW1fAg/Ka/wRbToEhCneDL7LS0bWQq631kM4b+9C9yfyTPpGrvN23/a/EE
         VMz8sgr7wrWMZQvF8ufGIMjydnflh2UKkd0yLGrqxTVPVaTS8cVbysHrVRWSS7hxtxFl
         foqZHnXFpSlSAHlZCqwnURM8xVMyDaqBmnYQ9lmnXxpB3L9Q40UXqAcsFFv1Iqm8vMIv
         7ZjsTuWX/0aKKtASX7SjKjoQgx8rEmySZ09ZLazdMlWOFSb9oUubpYk5F9oa7cpsPtnM
         cZXRgNvw4guZL9XA86K+PhE6t+l6VPPVu2HW0XJuuMfJQBcxRlnLPSUULBDn1KImI7c/
         XlaA==
X-Gm-Message-State: AB4q+uGlwupOxnnpKsbqFBOgmcRX5DnVG0aeyQuCRluTXHGvaZIsLMko
	dy2qFkibLPnoRglVlfApRUn15ETLvIm9eg5Ut4cBAFZGy9xb031ZWhgZsiyvtBDjM4nkLkE71wp
	XSYktSonBzw==
X-Gm-Gg: AZFdTZe2ejARXYZTMJRAFu3zxs5kKBQC7wAxT0dCYTySYw6M9fx1KHu3MQbTCpDMDwP
	39K+0B2Dh5f8bwfnO1QFm3ND5Biys89TXiuyFCTrly/4K76LffimNl6HMoVUXMzabJhLv3Vr6tJ
	YmGV/fBK28wPBBD9AUL46BiK4afpF4xqBXD8yytOlskpVyeVaYR2koP9s6qBHQGYPSSgjeWrF5s
	xfcmPX0BUNotR0jIe9MOJK31ihgVMndnJkm4dug17bxZ07ZDlVxvE4ufNoSEH39VytFRT7r23FW
	6TvvGp02tvfjxJXQpVIpeZuRgRYYAg3X8RBDF/Af7IBX+g7AEcDlLCZB6RiGwUpQHzsBHNPUrnI
	x4qjiuVMaqSeH8YcwFDFeYeAHsrSrHjBG9oIrvySUoQ8ZvV2dTZ8bycYQTYvOZ+D/EL7v763yVA
	FqwKWlwyPIFPIueUosxzhe960MO86G1vLYySrbUQUX86anPKoqWRN+mPMDIjRurLu7rvFHRecCe
	By6RHgomBfeg77YIcpnBm0H5BOq7Ji4zJE35Ge88dbSRqjrp/UhGGkDUZDq1HXt8I03rvTk4kzp
	37GIc+t9rU01FO/lfJ/0z+Ncnc5LpD+yHz5nKf0V79TPqlXOwDqUMgSWxowL107t3E84NLdobXj
	/3Nd/K0dr75z1OKj/0/QRPZs6vMiU8Y3rpAQGYJWFRWy1mkSjtZJrHP6/NuJd++/eLo0LuJ8EJt
	iO+ixonxQXerhln9f8
X-Received: by 2002:a17:903:9cc:b0:2f5:323b:cb50 with SMTP id d9443c01a7336-2f7723a4f45mr31890115ad.42.1797980712356;
        Tue, 22 Dec 2026 15:05:12 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:12 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 3/6] powerpc/swsusp: Touch the hard lockup watchdog on resume
Date: Wed, 23 Dec 2026 10:04:42 +1100
Message-ID: <20261222230445.35663-4-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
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

The hard lockup watchdog measures in timebase ticks. A kernel resumed
from a hibernation image still has the heartbeat time of the moment
the image was taken, while the timebase now reads whatever it reads in
the machine that was booted to resume. When that is less than the
stored heartbeat, the unsigned difference is enormous and the first
check reports a lockup:

  watchdog: CPU 0 self-detected hard LOCKUP @ pick_eevdf+0xb0/0x310
  watchdog: CPU 0 TB:14694510923, last heartbeat TB:14785700139 (17582052945076ms ago)
  watchdog: CPU 0 became unstuck TB:15883470830

That is from a QEMU pseries guest under TCG, where it happened in 2
resumes of 3 with this patch left out of the series. Under KVM it did
not happen in 3.

do_after_copyback() already calls touch_softlockup_watchdog(). Call
touch_nmi_watchdog() instead, which does that and also restarts the
hard lockup heartbeat of this CPU and clears it from the SMP
detector's pending set. The other CPUs are offline at this point and
start their own clocks as they come up.

do_after_copyback() is shared by all 64-bit platforms, so this
changes what runs on resume on each of them.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_64.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index 160005f13718..c569e11b69f1 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -32,6 +32,6 @@ void do_after_copyback(void)
 	}
 #endif
 	iommu_restore();
-	touch_softlockup_watchdog();
+	touch_nmi_watchdog();
 	mb();
 }
-- 
2.56.1


