Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62195606A321
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 05:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+D/LX5W
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhvMd4r7Wz2yCS;
	Sun, 06 Dec 2026 16:45:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::122f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796535917;
	cv=none; b=oyAvqnhu80nHFlktdzkZ3bKE1LeXblQkDxdnfmc7LoTPsjxEhNfj38qi3ViiJJfofDNJI5VIb76AitONwX8iO/dlRMy5lS4Dmhzt9AlamWrPC5p+t3bLorruebqwdKG0GvK6XkCdZxvP2gzuoFk3M6nKaktSdHmp2sgrwpDOuqUYtasPTL1NFDtF+osQ8nLcPpXn6tnLEqrejM/c9AlSqTZ7kB5UZlUzkzodH7ZjJqkXFHzyuIwlDKtzM1VzMLWaE1BBG+h1J0SZH2aBI8tB7DSRN7QwUCjTejriTP705UzMMriseLIXDgodxEQeoYrThpmA+KcyuzrvmSVpskU3Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796535917; c=relaxed/relaxed;
	bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=hZn66p7EOPkwWe9ShUsLtREfMyLcHvVBN8awRb8nGC6lEhTPAVBu1GWT0AoyzVCDeJG+wJPPE+VjvkGTw8UWpZcq5XkYDX50CcBVFEdFHKAStrr4BKWz21CGVMQEmrUALMOodKDxs1Y00zXS8xAFA0+fte3bEyTtwUovlmm97h5ZVLuTc9B4z52I9ctjluO9PbFFyc6KkD7FHduWZzxu9pPJYkq3hHRSfBK0Ht0bPZRKcNxs4kFam9b2WPe+2uvJO9G4SUJ31Rl0o2QyEPBs0nea5kGGWAhO4N9PITLqIKpHAncrw5eFbXR+fNWqdGf+ruhL0u1sJr4TOWWAKlmsMQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+D/LX5W; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com; envelope-from=praneethb2002@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+D/LX5W;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com; envelope-from=praneethb2002@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x122f.google.com (mail-dl1-x122f.google.com [IPv6:2607:f8b0:4864:20::122f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhvMb4sgzz2y8m
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 16:45:14 +1100 (AEDT)
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-1b59dfe466bso3004536c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 21:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535912; x=1797140712; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
        b=H+D/LX5WFl4L0nMrJrs6Xe3+B/wcUB8macMeDmw+Fzo2Hki9pA/IwXhlxs94o98T2I
         MWnC8pZqtxQJ9WtT/kgTFPNiEEZK5RnHaGI/DaohQKPh9mX1zDk2o0oGZ8oITv9NeA80
         t5XZB2AOarhTvxOQt6p45Ngia620PVDe8uIztEIbKpKbnqQUStyowSFiem+aa4JZDsIa
         lbcp1j1K/ER6x2ZaK2CPZvlGjnqwquHtOComr+P/Y0xyOw6q6Fw4lhMrg4QfcULcSebU
         Gqqy7TE6qVggl799fDWrJZjYVsWtA/TifMTN6euCRUy59EMGEQnHZ4XmCsJecaMCMmqP
         mLFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535912; x=1797140712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
        b=Leu9m3nIOhM6IQCNPGEKBN4lPheSYasEzrx9SWgJgxItojDmHyc3qsLMS7dQlpgt99
         2WGtJhuvyTD1q5+3shfWAtHJbp+WjzNEKXfM/vfEa7mxUwtV3erVcJaUDYbzcYpCv00V
         S1sAgRzybchEYH7tSi6mH9ZJD/z96HiXzvf/7yjE1HoFYP7k0i2UPxdxwkJoj5AwiCMI
         GHw3ONygwyLzPBCdmtOnAP00L/Z9zLuOiMM6POqj7lXPVkyfsKEN7fx4sqcv6o2RqHPr
         nVViGg2YwsoSmiXvq7Yxir7MraCMbecr/chRvo8GslGX6Kg/Btd6gLpUFI/s+4PtxrTs
         8Hdw==
X-Forwarded-Encrypted: i=1; AL+hErHxVSV0+P/Pg6HHSFI3kZUMJB3DwfXMUspn9r9TPaiJ7jzmsXnebv+2NRvMIdLRdD7jtxVa7Byu2Fuscw0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+oQpPuMCnrqxqxdjeGw17sRiutei6rJHYSucksLi5YewinjC9h
	ef2GS789USp99jUlz9ORzPSsDyrlFcpAiM3MS2fuYwfaypttUf0bie7v
X-Gm-Gg: AZFdTZflGC8IJx59XGEOggiSlkO2u0fIBtsdDH4gQoo9+aKjoEx7U+Z/di1nMiTICwd
	8LaxvdfwgrKuMNxtTy/0ZfqTB06QJ/k5jobDOVAOJsgxfR7W0hPCBgRh+8tgSwEACac8r/nB9wr
	J0luP44qYrmFGMIP1fLjD5MCvTVEFbVBkPAW6LEZIbhALyrZ5RjD/duHeaKOlAkVzJ0vIyoDSUs
	gtK4XtLspKliz6bcRr3Xclljeg21v/IW1iZyZ4OCGL7pa7evz845KyAGaRZWjdOEB2G5+Y9gIZJ
	A+Vk+V1HygUOa//kQHD+7SeHYDn/M97cztultLxGsXffd1+Gd5tDX7am6cEvL9TZS+xgi/fw5aF
	3hd0yltoK7PlVICLkxpvjLYS3osxoyXu6v247mC5kmYGGbpSwYq+ZEpNHjTE+aSqnJPqpzvHsqo
	iaX/rk9/tDnQcVl53XiBbSjn5u8I2fVDgJKt/WzwrJWOOT5D8gIisFNtky5LxfamgB4m61yZLb8
	VRMZ0Um4MYQaM0rb/6eJF3YvCrDNIJ+h0RDgzIvJUe/TtW/7qZ6LV2hI05TbVd1AF2aRzVDas6A
	tYbR4oUMCcs1zWdIjQtVlJKRbLncvTzja7HbTelr/IAPolm6gGkMpwf4SiboFmeP1BU=
X-Received: by 2002:a05:7022:e80d:b0:1b2:41af:c21c with SMTP id a92af1059eb24-1b5d711b4d7mr8911924c88.39.1796535912267;
        Sat, 05 Dec 2026 21:45:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm23377865c88.14.2026.12.05.21.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:45:11 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev
Subject: Re: [PATCH 0/4] tty: fix a stack overread and missing locking in serial drivers
Date: Sat,  5 Dec 2026 21:44:53 -0800
Message-Id: <20261206054454.2995902-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <2026120538-morbidly-rocket-6fc9@gregkh>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <2026120538-morbidly-rocket-6fc9@gregkh>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 09:21:55PM +0900, Greg Kroah-Hartman wrote:
> Your tool needs a lot of work, please be more careful.  I'm dropping all
> of these...

Understood. Please do not apply any patch of this series. The same goes
for "powerpc/pseries/hvconsole: Do not read past count in
hvc_put_chars()", which I sent today to replace patch 1.

I will be more careful, and start again with one patch that is tested
on real hardware.

