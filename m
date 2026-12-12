Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5C7606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAVtdwLF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhpc554xz3bfY;
	Sat, 12 Dec 2026 21:03:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::9"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069800;
	cv=none; b=DsTo85K/Htau75jDWM4p4tMzvEUlZlf5NM/wfbdvpnhUlz8TMH4QhQ1PVLGvMmijH33zKvqVh5fdV3nEN/QsTL6lmfDR8I3zmzk8bK3uzx3f/aGvNGCyvXh6ezdeG9w9LOyXTK5NUBE3CAnlmmddfTJXhVDEChaePb8aZoUHX4ZtGhQ2ub1qVHVhfXJE8Rd8wkvRRr+ewWxOMP/H7YJLmj1OlU/+YW98CzucwDDEc1iUXqiyiBCNlTNpRQlaV37R8OjDI7RuncoeIG65eCwVbCseDOUVFQ2xhh+O6Hk0j0M6yCn5cw7r6DHC9JNnQeBIrShoO273cWODQi9CtMzs+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069800; c=relaxed/relaxed;
	bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=gySfFNG3Ch89vniOlDzN8dmSWkbsFSMx/X+koVXRBMEVmXjjwXKuS/DpC9zYpQ/C4IevkteibxkHUkuzRLWEGEHjBRBVSaefLs/EJb0HSS0OKLQv20oYZc4kv5DCEDCTOz1NdLpCWwxiYTgCzGSNBkyuwUyzKX0Dk/UXx9df83AUYnkvhsW5NGrqEIuUNhyFyXRqr7dD6gtJ23N8UcH7ghvflBD9fWPeZoPV5TKLv87pddEPw12UzckL3bqMw6o85FabLF+J2MdE51G6xu0EZW5oxdZbF0nQTnvdKoFpf6DIXneTV8N3/Uqq591mhCUT3NcwNmnC9fN/J3zBTSliBQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAVtdwLF; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::9; helo=mail-dy2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAVtdwLF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::9; helo=mail-dy2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x09.google.com (mail-dy2-x09.google.com [IPv6:2607:f8b0:4864:36::9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhpc09xnz3bcr
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:03:19 +1100 (AEDT)
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-387362aa672so481052eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069798; x=1797674598; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=LAVtdwLFQehwCKWwoSKqtKW7LXd4Zwe/ei4dcTyB28qujsVaxLIIUdU/t35h8YCoTo
         DNolDciiDHwobRpSh9Pbh0LzAd1a3o5fxurwP1Mik/I2CBk6vyYDuNK2o5fF4HNtnRTy
         oHefVdziMG3uz8HadnGg0roytWLF9Y5ChP+6fjCM6N4at/Zd+aA7D9CPguJt5LBmMipv
         TvO9ZZ2ii/6BSGyqmo+rZz6cSh3eAm6Cm6UtG4aBb/xGIcrt687blPa7bHgyXUZcxCji
         v4405Jk1aXBZt6xXty9rFcwnvU5xeWFyL4myf8h8PasnHqG+v4d2YMySYwIoGN/rx9mg
         pkbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069798; x=1797674598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=oEil7eb7Cmr0lzXAimykJj1hOGBRGb+oN2CwkngRV00CgLfLhDCqHMTH3Qf7mALtjY
         WysMCK2P03Iq/iOT5j8tUu5NBHZfqJs+FSfDBfcQsVjQILIeQ6DZjLrle+UjiMwlFsHT
         n5sxZwA856ImQd2yOfOjupCvkMMDsbmkzYQlVW3GlYxD7CKfa7Q2x8yYYG+DxTr84Bde
         KbFuqSRMzyg0Btv30H1vIL5V35idnYRTV234jP0eGjV7p34D9Nf+z81GRVmYdFIHfdGo
         jemgaDOBO6FLMqoWZpGf4MvQZvhBzD5MdAACmQvpGupvlL3o3IsBnK8o+zObQvkLYD0N
         bIPg==
X-Forwarded-Encrypted: i=1; AL+hErFoaxMotjU3EUH2UM4PMdxr5jiOVwa9xnZJePFJeIOKAYwoFV9YA+0RWNz0wNXmW/wtSeMOzlVOcpSNVXM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHpI7BpcAYorF+hj0cqrN30QOsUdGDvtoFYKtJO4S9BfCReYW7t
	4wEgwIluyM3tLXrPrIJlyGOSngB8xfVs48j63pkVLMj5duxcWUx3gdVy
X-Gm-Gg: AZFdTZfHp97fy6qFimPmtM3G00dBd1DLyYvQjDYK6tiZ+e2VJ4+LpLSD/JA4q1JwbO2
	WDPEs+Q5v+8B7XpZgmOgDw7PGt3kxeKlq6J1jFhnqtcFOWcvX55z2tzP3Wrr/dKkEFYqqTZID9C
	ZsrO4klJSnwsA2DY0+1OBRZ69uKOmd5+vTcXhc4RxkAT+LQjFaB0D9c3q+8Q+9CTPiFV0eErKYH
	29hE2xaQCDDaDOpeSKWdXWWxvOr1OvzzXNmBmCWlxFJSyWhl7Xd4LcjZTDRUJfZmHzrdQLTeIn3
	T3udCwNoP+Ap5NhmztmHArXZlGOinKijIl16VDetExTh1b8Y4kngWAJ3NLnwtOZH0Ec/EYypWvH
	eqSq6mb7U12Hw7fAE/4HHAJN73vTBgXlzsLnZfG77rYOmmDA8BOBKXGQVRpeBxgEYmXg6BQRNmz
	RkNPypx7o9A8vE5X3M8Jbo2nF/veS7lklQmREjy2+PiRRmBvzXMH/xCQPTvDCrtnwXYL2AoMFcP
	obnfpTspTQ+3jMj8r8HbBwIEDK4HrFixXmSdoMCxw1SUW9Y30ZJDE7DBEq9F0z9V2N3u5hu8soT
	aQOL8M4JY7n+I0HBKpUhC4Gi9JexXyLfl1Drafh1psB+m+szWH07dGS4aqJ83OYbuRRaVhZDAZ+
	XytKxzhgW6XXlOeSYuZqYSd0V+dhzyKXpvQ39ESu4syNSO+KVGFI5wVu4po5BFDtR89ShGwjcKP
	kMo3S45KKwSu+rCf4yyg0=
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr514269eec.10.1797069797911;
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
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
Subject: [PATCH 02/30] ALSA: als300: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:07 -0800
Message-ID: <20261212100235.42454-3-enelsonmoore@gmail.com>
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
it from the als300 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/als300.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/als300.c b/sound/pci/als300.c
index 5832f4d38c4e..caa77308c275 100644
--- a/sound/pci/als300.c
+++ b/sound/pci/als300.c
@@ -5,7 +5,6 @@
  *
  *  TODO
  *  4 channel playback for ALS300+
- *  gameport
  *  mpu401
  *  opl3
  *
-- 
2.43.0


