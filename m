Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC319606A327
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeQRDU36
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhpT0RT1z3c0n;
	Sat, 12 Dec 2026 21:03:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1243"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069793;
	cv=none; b=VGs9V1h/gWFHIBD9WEdZhnk1cJg8anKoukO9+ArHfmfs7rfcstiA9k96qLyTHv8BoZ27WlcM6DhkejmrVDwapq+3qF5H//S8SvEQ+Sh2CC+UpomnI3D+/6HHTLN9uKo95nokQSkBMTVOQs8/cj88BdXgMPGilKxjkUtTJXktc2GHGGcCBvSXGRjVfLu5fbtQrQu/dYxTYfPdQCE0Br2s82qPiQlj6XMhrCvTk+WZCrIDVukCbsa+BWH/mLQaSddWrHkMIqVm+uBib6lwGpgeiKYapn6TiUQI2Khow+7MLKYuDF8GVYk+8YXVMyo8FjmkDVJsTo5L6306f8Gwy5Byfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069793; c=relaxed/relaxed;
	bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IxW04mulKtyp3P37tFjh93jThajUjKk2aQyL1rEj/NkSg1cREZ33FOkHZAqb1OSZ9zi09xawIXkynJT8YDZsGtTaGshntEYAhMVGJ9+Z8C6YaxVLwwf5WKqG0TV+OVzJh3S6HVbd3BRADH9nLka4bQPx64i8u7sRxpDuJKcwaAtMbeAxPDqNL5lPm9WozqZT/a6s8MrfhSyEg42nE7MN0qBV9p7xgloSQg63a0R6XLn2eBL3MX/Y7IJ3fDU36e/BfsolFAAvIcgy8V6G8PJtkAhy3JY3rRKsBphv9Vcdq2kRYT6UEUpg7l77hxrapwInKekrIMBGTktqlGxpyWgG2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeQRDU36; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1243; helo=mail-dl1-x1243.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeQRDU36;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1243; helo=mail-dl1-x1243.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1243.google.com (mail-dl1-x1243.google.com [IPv6:2607:f8b0:4864:20::1243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhpS3CFfz3bcr
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:03:12 +1100 (AEDT)
Received: by mail-dl1-x1243.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1079447c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069790; x=1797674590; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=zeQRDU36qllKErNegWPVVOGwUZMYgnwPE5Y0+EvlqL4FBnbM4EL7leumVg1XCkilfL
         0oPLhPHhQkOQrEUdr84qZyM1GVohUupuRMAk54nfmhtwm0QTWfghB4YbigBOC9ob9/JA
         Nqj8gxRNR79pE8bW6IaKVu+9jPc0YiTQEa7LCjIV5m2rzwCbFsZorHc0XMSK83NqIL+F
         mQM0qhqoNX07ll00ClQ2/DLDrKiGfumc1g7qLHhP6xXGLZWGQU8Ntgcfr2RZL6ovMqmj
         0+hIa/HKKoCxxiG8QUW3VVSMDJWWcZOQBOw7I+rRS3gwLVC/emEGcP2tgXQ/1/0uNPCz
         kXiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069790; x=1797674590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=KuJ/41UtmzW45EdkNA6fLwBFXNUfboryEqUkQ4QMhyn2NWaiIHS5BaF2429gjWexAb
         28mNgbnd2pCkrR1yZCqL/NGZ4rq2y54NUtIaNYzz+oSuwEEx3LkCr76qQktnESPr8vBo
         Z69XRdJgMS8wTgwwmOWpn8U3WmlAHzKlJGb0CS/2pNuplaVO3zrDLZKJcWxVEiy2vS4e
         zav08rzv231DE6NGzQ7CPFo8leu2PVKM0uqNUHaaJD9+ZM9X0wpc3llH4c8+Rpak7glb
         u73HERCowJy05gC6POuSdawQQDmAaEoclORiLTYeoBiObO09McSlRVH+NIAQwJWDdNxg
         bNoA==
X-Forwarded-Encrypted: i=1; AL+hErGR9KgBgEjFSzTtu+bkttjhaBPTLhYpgrbs8MzJ5KMVEM4wqr+RAJ5fd7OwxN7oyza68IXD6EOYo5f/AJQ=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+nGtIfuBbCtuKmUJ+lyGHpEzRcPnDylJ2XnjsTkuTupAKbRDAK
	KPJSQ6qdmv7583acgOiCxOq3A9Hh6oYI45eg1AeKqyS4y2LOULh89clP
X-Gm-Gg: AZFdTZfGJzQ2tH7AI1Iqhl0v+OwRN6R2eOoPSMxs/zJ3hLJ3kGIV4mAcK+QyX0wa3kB
	6AihHkLiEMGuXUL6Zcb4ok46kJoaeRM2Tm6mK+Rc25hJ04yY7atOR77nMtAdmZWIp+IVWBghiL+
	2tGElOkJbAz4nHr3ZbOkxXfQQeX+GgAWKxpiUfHTWAIdt2HLxqb0aZh63CUN1MkpGpfffEyoaHu
	wV5g/FopjOIZ0S+Qf2HxRInc0USS5LvixglFO5hR3p35r2J22jB2a1osDC0GlxxiCfG0bUE3g/R
	MRfghpf8uQUGY8bdV/4wCPG4fFVh6qiNByWdHz+ngk6K7D+3DkSOXMCxBssIv44gLVwChRSJOuf
	1Es3he2m6xwA4JQ7mZhri3H3nytliyev79faAQawKKmIpKBWD7J/mBJ+yXLgw0JCdHSnnNSUFys
	cJ/Ab6rQjGa50lPdmcI1gCR6g38RGbV49sFhBklS2Fk939vWf6DtjKa0mRCCuEW486Rmw1HMi+A
	8uv7ALafU+IpA9g/0oQmnWfi/a6Ahs9at9i0qgv2oXTt56VAkI1T8RMsV3S1da49tUzpsjNcG51
	NQZaSQGp9RSuAcvv08VvjvPObLykC6Ry1/2ygWtjE6PwjbzVMHG24hmuHxImUvYyU4Akpey582t
	5pUo7P03r3xC8oKC2hvbPCjJYP34zQGaOc+SrBq5+JoHbDUFTI3zLGaWkU/QFmCehyQ6wfWpqGk
	Bcx3923JcX6ZITEYS2hAg=
X-Received: by 2002:a05:701b:42c9:10b0:1b6:161f:b010 with SMTP id a92af1059eb24-1b621130870mr1194710c88.12.1797069790241;
        Sat, 12 Dec 2026 02:03:10 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:09 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr,
	linux-parisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 01/30] ALSA: ad1889: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:06 -0800
Message-ID: <20261212100235.42454-2-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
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

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

As part of removing gameport support entirely from the kernel, remove
it from the ad1889 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/ad1889.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/ad1889.c b/sound/pci/ad1889.c
index 42a8fa3f4fdc..6a68eca01f3f 100644
--- a/sound/pci/ad1889.c
+++ b/sound/pci/ad1889.c
@@ -16,7 +16,6 @@
  *	Better AC97 support (VSR...)?
  *	PM support
  *	MIDI support
- *	Game Port support
  *	SG DMA support (this will need *a lot* of work)
  */
 
-- 
2.43.0


