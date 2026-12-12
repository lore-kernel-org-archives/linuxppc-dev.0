Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A0E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cE0UmJu4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhrc2YM2z3c4V;
	Sat, 12 Dec 2026 21:05:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069904;
	cv=none; b=KIPlblEaj+hZabLRlYOcI+bkn2uedQw9cG2EvKwt20xHTODBsAslFV7RHTyg9nGJRgJXn0ELCtOPYCfW67bIlFRu9U33wqw1iAc46hr2lxNHvcQKuFmfWSxJlKnF7X0u7c1fCmmBOWpruKtC+o6n0DSbQTADrCq2in4GE+EH7W8TOcx79B6e5Ilmgzi8jemw9zWcJP7i7Hgw4jxpc+u9zC9cPFBFsPZukkCacaZrXlcHWZ38OEcVlm+bekKRFbdn6OB7wlPtbX+XkhMRCwE/xhEZP5M3Xk8dkKI1FeEHQZRjnzS+hBLgAZwHvWul5SStwfxV5hBqsB6T08HtqZ9GLw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069904; c=relaxed/relaxed;
	bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QEOxIeQQI1PuWERzeGCqcmP1aO4BBNf+JlfC/godzsl8HmgZt5M3ffFmtaMeTypGFvJ/l398KC33ZGtCN3voqmzrFpc5DxZnPrnu6siB4QZQ7+UYimduoI6vvN6Gbz0Uf7V4QxEv6U1QOqRhhq53qXFgNJsQx/vr+qAsGj++PIr0L0IF0NSz9XJbz+AVjHUtdSIHOMGkfPRVppiuHNWtPuBcYJZryeHg/09JVQo6BFhB9aERfo/L+z6Tk2AHPnf69bwOb+iNNLk9sgm69AEmR8UmLmNyfoMp1aW6C6tKBde1WdpZFpJ9FyA9vEv54ITyCeAn3IF0P7ZiXdL0E1tQXA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cE0UmJu4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::1; helo=mail-dy2-x01.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cE0UmJu4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::1; helo=mail-dy2-x01.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x01.google.com (mail-dy2-x01.google.com [IPv6:2607:f8b0:4864:36::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhrb5Rrvz3c4C
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:05:03 +1100 (AEDT)
Received: by mail-dy2-x01.google.com with SMTP id 5a478bee46e88-38753d0732aso604565eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069902; x=1797674702; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=cE0UmJu4LzTUrXSyWtrUni+b9NJuSyKifBkDC2sqwFyXZ63JftsXPtJ9BHlvHhvQ1+
         8IQRJAV269YazZVFn6FrDFgjBuHIa34KRrCHvkdG/WJeSHNHSuAmdufx7jmjxKQf+IZm
         4RnccLwYUm948/qrjJ82SgAS5/wth9DHf3H+MkhZuCQ+6yPeoeB+Q7CYBFJ/8ZCFeBIl
         sI/q0do5zRvwLoqFeB4rQImSzHqGe4lPUC0+vaMOsTrX9XfjWou5k5H2tfZFsbKAUNeI
         0/kn5iYdjlgwc3c/9qv0MWeLwNaV7wpB7yrM+O0olcIh72wo1VKNkhIbK6Cfbhd3Gmci
         6mxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069902; x=1797674702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=jg5ag2/SdmaPSXfKn8+a60+Z0A/wh2+nc7Q1/4fXDEsFeP9i3OSm6FzKKwHavasdWi
         auFXc2943PWwmD+XdxEMbvvani88NXZvJ/R4jLbwhcN/jldQ0e6Te+10c/5sWaq6qU72
         0cgAmAlnF4JYDV4xjGJJqvTUm62LCwG0jNP0liqxhxLL5zyo7zGwax62EyiDwwhTiHt9
         GjyZwGnc56MGg22N03KB4al3InInyxUPxancI/c/BzwSDyGpdXAoKBhp+QXhijcUQNoC
         KX8ObpzJEU6Amv0NRTqOugOwuMpg7tx4X9AXt/fSIp9waaTD8lqWgfuVwUxzRrivaYG7
         7FYg==
X-Forwarded-Encrypted: i=1; AL+hErEhUNOiV/cjCmJ9ymt39NMweWCqK2rI9E+EupAJVaXOLOsI2KYJb8hrlc8Xcpl4rTaP9DwLkwNxt0f5zWg=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+S4ioR5+n/EwoHI+Rq3ChK+EU6QoicgzZMd7aYpmbT6+aGMsMT
	RmdIU8dWW0n4QILbzDqTKfekX4ipEWCsWRSC+7dfK6cL36M1uR2clVmR
X-Gm-Gg: AZFdTZfyidKoHgVJRUkGAwdp8FfC8+zlmdu1Ot365Xzo1RgDBtYQ8SwkMmQZx7R5MJJ
	8TIFf+B+pPhgeDODb1gdNsWVm9CSV9ud++QY0AUzvRK4OOmh0oW+PdAeBHHNorXMYQ2UxamOZvX
	GwS9jPA3LHk/q01crsJH6VflAdwks2IHp9X6NH0qwLD9vGgy18dOB7RGV2nfeQ9K+O0cKqi05bT
	LDTG/O//hatuinrGNRvXRqEEvlRtfzPoVqgGkrgOlrrtQSOa1HKLqHrcZmMRHcXO0diZskfNKnB
	DcJqH2rbInOueRb7vSslJmWS4ERZoKGBu/bxADtoI1PJsTmqSZ0BaANFMfFE9lSvhbgQUFGyjym
	Q5DGzkXDKR2RyxOMMQv5BTUz9x1ohL5HkYvB3amAYYHvTgYO/x5PavnCoIKehrx/gieHHvPrOKl
	SivYshoHrOVoNIHR3YTc9HXdigT8Yx5pMMo9TZGyJuqElb4WLO8UE/OMWe2ZZUk37zCPyH14G1N
	XuJ9JXsj+TSG3bEi0YKafbPcQksDtVZPsNlV+rhMIiz9xBJl6oPTtc5/0uyzQDpf/jB126Inq9j
	lAB9W4dDSkghOzuElO9AKKTW/7dAPmyjNrv7b9S8I/YLgJLXSD2lykHdYGTLCOrtXhQfQieMoUJ
	1wpbRWYl06JF/d26mTtY7R+2EMYvUg6BiSZHVIXYQfkqDNxYDsMQdTixHyzuG2rSbDX6Fu65yQp
	GGTczopwqABW09Y2fe/IT/
X-Received: by 2002:a05:701b:424c:20b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b62538f03fmr313242c88.36.1797069901511;
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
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
Subject: [PATCH 12/30] ALSA: es1688: remove gameport support
Date: Sat, 12 Dec 2026 02:02:17 -0800
Message-ID: <20261212100235.42454-13-enelsonmoore@gmail.com>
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
it from the es1688 sound driver. The meaning of the bit in register 0x40
is a guess, but very likely to be correct given that it is the only bit
set.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es1688/es1688_lib.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/isa/es1688/es1688_lib.c b/sound/isa/es1688/es1688_lib.c
index 59987dbc9ae9..a63ec0282e20 100644
--- a/sound/isa/es1688/es1688_lib.c
+++ b/sound/isa/es1688/es1688_lib.c
@@ -170,9 +170,9 @@ static int snd_es1688_probe(struct snd_es1688 *chip)
 		snd_es1688_write(chip, 0xb2, 0x00);	/* disable DMA */
 	}
 
-	/* enable joystick, but disable OPL3 */
+	/* disable joystick and OPL3 */
 	scoped_guard(spinlock_irqsave, &chip->mixer_lock) {
-		snd_es1688_mixer_write(chip, 0x40, 0x01);
+		snd_es1688_mixer_write(chip, 0x40, 0x00);
 	}
 
 	return 0;
@@ -183,8 +183,8 @@ static int snd_es1688_init(struct snd_es1688 * chip, int enable)
 	static const int irqs[16] = {-1, -1, 0, -1, -1, 1, -1, 2, -1, 0, 3, -1, -1, -1, -1, -1};
 	int cfg, irq_bits, dma, dma_bits, tmp, tmp1;
 
-	/* ok.. setup MPU-401 port and joystick and OPL3 */
-	cfg = 0x01;		/* enable joystick, but disable OPL3 */
+	/* ok.. setup MPU-401 port and OPL3 */
+	cfg = 0x00;		/* disable joystick and OPL3 */
 	if (enable && chip->mpu_port >= 0x300 && chip->mpu_irq > 0 && chip->hardware != ES1688_HW_688) {
 		tmp = (chip->mpu_port & 0x0f0) >> 4;
 		if (tmp <= 3) {
-- 
2.43.0


