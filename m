Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C147606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5ZnAs2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdNmN6wR8z2xlh;
	Mon, 30 Nov 2026 23:36:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796042164;
	cv=none; b=Cd4+X4IYojfWU4ZOfBqQnL99fupeLGc/NH9h3eKE6y4hb+xtrngmDCmESNLvcJzHYSSnxzhQenzoJOGv7uz/Qmiyv3NTW+xAWAyUMzAjhlLihmdLR583QrCT4CH+1IEiVYPK9yZeOiRiVnf3btTBPziN6b7lpO/sPBIua0uIATyqFVPsaf/Za+g8SaIi8Xor+OpntUGK4Rg4YbJujLFAT+7Ku62qMTrRyswYppRZ+IHITnko5653HEvDKdCiSEt7GNZSZ8Bu/5w4X1fdm4bdrKcZm//9quac6xmdoGAAL+aAGUSASsA88jbrsoqFwVFcrfZryBsTJ0KalYhVNDHibg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796042164; c=relaxed/relaxed;
	bh=IaPbjgHFt9iRzgdDGKtH4zXYm6AHEt89zu4phvtIEL8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=PWyoRktjXR0ELfVO9lWMMK7nDwlNKEsYf1bkTH+ZdS7ZJNBBzjGGtA9SA6XFJtABhNBBwsSJV9oEa2sKSjWf0jAFCY8qEyuN7fBbTfjcDo7nhgMLzHSLzU4b+DGzfJwQBvZylvzru70g3BhT2cLmTCiuzBphHtzDe9+zAJK5YcQ4R3zyfXZgw5Ue17H8vBi5zXaO0WHUbftkXFLACFcaNyFrVyTN7PpcnDHBIuZt0LsDH+8R00r+P1S6GdjJuOy9oJ7xC/2NMWhc266VxU3R6u5aw2b4MQDhq/gft5/sTLMiizl00wEIDXLyN4PJoS5oHwbaLMt5kXbJpqn8foVarg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5ZnAs2; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5ZnAs2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com [IPv6:2607:f8b0:4864:20::1330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdNmM5Kcgz2xL5
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 23:36:03 +1100 (AEDT)
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-386bd881d39so3153694eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 04:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796042161; x=1796646961; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IaPbjgHFt9iRzgdDGKtH4zXYm6AHEt89zu4phvtIEL8=;
        b=to5ZnAs2eEtdMKiYML2a6x3cP9OXfXLZeKkndGUAtvbplYvcpilnoLU19amgcS+sNu
         fdMWcFXld8ATtvR3IFgodLgXIvRNuvhxwoqsVzyIL7up8qSd3qIF2lvcOLeUuKruZf/n
         G8SqBEdgES9ow5PqF99ObydPnJZSuTxXGxOevCRxv+IpcGXfLpe9H5EUACHMByQs8hbI
         rHsdNTYB1GfH/lMdS4DHIeuP89i8Z4PvYg01v0HTIBCeC78f3i5DCCeK+N3rRyRscx6W
         RWMWHlOm1auZJD+QUf6iSEfjI7pd6qnO4s+JGb3szaaWG3NxYoQuiFpT7zT4EdKw14JQ
         dVXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042161; x=1796646961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IaPbjgHFt9iRzgdDGKtH4zXYm6AHEt89zu4phvtIEL8=;
        b=AXVKrejJgmxot0zS6Qoob5Y9xmuvRn5sH6SY9PVa/VYfRfrQR1/W+4ny9lZ0ACCpMG
         pthITTXVvK/uv7Ct6TNlKpQanglJUIpVUPQSNrmnFwUv9jp1qqxGDTxwOj2kMkdIbs9Y
         rU0SHQ0E9OLefTdoxGRHXJxY3P/t+pjgjP3rITDTlXwcOXLiryFD3w+6ljE+oR8mHWQX
         GIdsyw41YJTrfEVhQYaZny5Z2fTuVlfWmfztLjpZxlvfP53ykg3yBALwrnCT1j9BKpMw
         Qw3fvvcoFgpSIqGs5ezmuCp2C1M4y1R9uoh9eDr4zSs85wPNd8gbE7kvhfButsohFAwo
         wIwg==
X-Gm-Message-State: APuU4Z9zST1QVwU64rUe9I8rcMOGzEPwrfltmIYNyZq0tqOrmYyuKF9Y
	GeUa3pDLS9MapvLnNylloJ/JmWxylJprtMi1TXGOTCQr3EUlrqaCZcWJ
X-Gm-Gg: AZFdTZdDWB5qsHRGX6SL2SA4UG6wNFqcSrNySdtclAUsXWVkOlVcN3HmskI1Th3wJAi
	nW9TFoZWEveuEB6i2N9u8DAk6n5lBsvMLLAWjeEIj7j/a38TmEzg9FUZsfYGlTP/et0XdBU9bb3
	EcEP+ZdHPqNnXSGi30Yt4HTp2PHbl4jcdmLqOuxC9b1NiQL7YJWaVDPEdhYPSZ70r/T+Fi2WKbC
	KaRGQjjUzMxEMQpdJB58o7j2udbQsL+zwBRZ5FTj+IlmxzyL4v+L4lSfXNsYEaOTGwgcXvFcuUU
	Y38Usn2wsy+e10IoASfKtDDcLmIVVPwcq31r6BcpRiQgUTWfLiOmYR64rymsslS1JK/qMVyeKK7
	Xtff7OKXMzu7txUSistSVl9KrKlPjyD/bXC6Fz3znRYzf2pxPVqqNSIW+T2scn28xXMKD/hcxeO
	NCpDXtON498lIOX7rfvPSedViD8UL5klJGKMx+w18JOQ9txWHMoh7xkJCQiwZNwkg9sCycAvd6Z
	Ak4FEmcAmriIS2Ef7YzDkteKAATgX0xvEJVI68IMLdYK9K3W7+nJAEg0Ys/+TZ/anRYac3SIaGd
	RYZDGTYKJVKPBVgeUXiGckMhkYLaALJDSab+Q/FnvPOdnzOvtw==
X-Received: by 2002:a05:7300:f68e:b0:369:f291:49da with SMTP id 5a478bee46e88-38571814b1dmr32681715eec.40.1796042160516;
        Mon, 30 Nov 2026 04:36:00 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm105057617eec.6.2026.11.30.04.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:00 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz,
	johannes@sipsolutions.net
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: aoa: Return ENODEV when no sound card is available
Date: Mon, 30 Nov 2026 12:34:45 +0000
Message-ID: <20261130123445.3060-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aoa_snd_device_new() returns -ENOMEM when aoa_get_card()
returns NULL.

This is misleading because the failure indicates that no ALSA
card is available, not that memory allocation failed.

Return -ENODEV instead to report the missing device correctly.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/aoa/core/alsa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/aoa/core/alsa.c b/sound/aoa/core/alsa.c
index aad7dfe089c7..bc7e576ab279 100644
--- a/sound/aoa/core/alsa.c
+++ b/sound/aoa/core/alsa.c
@@ -64,7 +64,8 @@ int aoa_snd_device_new(enum snd_device_type type,
 	struct snd_card *card = aoa_get_card();
 	int err;
 
-	if (!card) return -ENOMEM;
+	if (!card)
+		return -ENODEV;
 
 	err = snd_device_new(card, type, device_data, ops);
 	if (err) {
-- 
2.55.0


