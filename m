Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A3C606A32C
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dA7UVVhh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhrl3D6zz3c4C;
	Sat, 12 Dec 2026 21:05:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::8"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069911;
	cv=none; b=dOaIMQ6Mh042D1v0v4f3to7DthbMpE/22QwRueA0tSqJNdbsb8TpevNQG3lOW5pzvJaugBL52O5h3OrakH5l/GpGZkh+URxQ2UCV/+ye6+OtHdf7VNpsdp8i0J+7psV3A4K7tmC2Jo/goAbVItbr4rMnsiTsOLZ5utUiq3sApK7XJhHOwKQgO01aEqsuusxdL/vMKHjBOCKOXb3MGE/o/BdeppAk2alQk5HvYzMjWTypn7lHH9bt171GszDIMcnfViClWoYgZNXJK5VeviV8MJ3AXXJUN3fnBttg5VXA3VC5SXLOQFw4LXE1iY/Hxe+zog9KoUDPML2FM9bbP2kmhA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069911; c=relaxed/relaxed;
	bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TUSG3rA59kmTRtyvuoSce/gMiiC9bJq164o2Igtii7oZqhdY1z6eUqI9z3OTqLwVfPGqwwiY6/ANnExg5v70y+SJ8uJNz/aNAuhjXZoza5Pr+NyJ1lVYNye4/3NYYhd3E0ro0/arJdyhmFrl4O8epzDs2L0gBfQsxxi1WOgIengRT5wvHK7EyTG00M7OAjbC1ETIDhKov841hCTgXqsHH5hT/7SbzEgcMxLqsQ48RoeejDuSezVZ1MMf/p9dPJOipg278gErmvKbNz2GnMSyc3DvC2pyzmEm93GTrF+ra/SV3aCdV0b+/rwtySQFXR4yWYEnezoX2+0M1d7XKKRVJg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dA7UVVhh; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::8; helo=mail-dl2-x08.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dA7UVVhh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::8; helo=mail-dl2-x08.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x08.google.com (mail-dl2-x08.google.com [IPv6:2607:f8b0:4864:38::8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhrk62Cjz3bsT
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:05:10 +1100 (AEDT)
Received: by mail-dl2-x08.google.com with SMTP id a92af1059eb24-1379d236149so604459c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069909; x=1797674709; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
        b=dA7UVVhhxZQ+5PM17AP4llHpBlhnhcb6cBCu2FWZKqCc7rkxh5cs188Zsp6PwPY5Se
         +TgbIFZfxLPO+GNKn67cLF7jUfdPu+58k6ix4VjoFg2oL4uQG5DnLqT6kj/cuf2NXqLU
         GBcholM6EywC1J4xJf+j5rTz2XLrzB4l7SuUoVdAT6l2NGXvhupmfG4tJC8f/woTIv9Z
         q5RUbe00Lf+ihBsBXmkFTiKbRrcsTP9WoPf1WRFHpX5j7dCyTT2mWhEh/hEFOjNSnLAD
         65oVfH9geDOTTMS5pdMJOK8K8T8mZe+RhktCQbHSyHb9c0D6F6PjamFapz4SeduAK28V
         dfow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069909; x=1797674709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
        b=0aV1raHuei1BP5yU2ziE8MYXSgBwrGyTjNRGhbVaNBjmUhbkh6uVPBJ+zm+DQrCuZl
         fUfZZvwoXIO3mZrdV75SYmWdq+WU12Qa5XzSxImkyahFYK/1bLH9GkvVnfBdPNB2UAqc
         Cdk50N5c0iQurypVVBCgYKY/Dwrz020sqiX8zw6PbfiSWDj+UV+6osKxgY2ML/44/cJI
         GKWclX0u+hNkNGyyIw+SpA36zx2GeH2r0as34aFW3RiDGPGJyFhrdswDmanbhApyBxpR
         8Z333+2vsTfXRAoz/uPICy88DpKnJ0hqpjYWFMNKO0dAnNny1a+bJeEyOQ1bltOv3/Et
         VMqg==
X-Forwarded-Encrypted: i=1; AL+hErEhXQWppYKG7KSODOaz3glaMmTfo2y3KDS3TEc5DxfNx67HzauZSNEUiHfwUfw/Z+Zemex0zGfjlVO6I6w=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z83IS0hLtRLQWjAw8OFxFqJ7OzBlTLT5LqW/uEc6CgtOrm+Mr+J
	du08mLiKLhxKTZPBQuwOHmfA0I7Zh+QH95sxGtsL10aZxgr+WvHieNhf
X-Gm-Gg: AZFdTZdYagHBefmh76z9vev/CMr1P9v7rIBvtOzU3YXvntMDdMj03upRmXU7ox9ZYYr
	PRfAMBxOmFgEDbAVTojZuj3DRgEqqOzDFgQTgBJPABzuk3g0DdbYnSrZE5yPBe94JYRTDa6Ylin
	JKqZctdVYIfD0mGjUjxYkw57roT2/kjzUF7VGxDpBz4rhQ8pcTd6Dx272NI/rIKhpxtydC8h9JI
	gyW511wjP5v9eXUyYIyos5BPgxcyk1X/fZrkkCgiXKPn3Qqdn2v32qX53uDe46asbyIS1BvgeD0
	R4VJO3l6NfReaxvxMNXX/VvSiDFgMXSFMcF0luP93L7WwwK7OU6h/shc26f1cyiHCWpGRekiLmU
	3MxGLRniCI0Ii6elhz3u5+y729FIpmap1rtjSmXcGDb8hwF39Dyyc25m69ffo5EVZffgpghjQ7x
	5Pmptf8eMa13Qqxp3YojXylovCK2FIoA5+06CAH7F1UAtgu4bOm1X8UgHSBcdng72pz8PJ1mxyE
	XtV4nA4pDvXkVlllpBco47coY5G18yR5ahWk5Pdp7exKT2hNuzZlSnlrq22WCYjO94ia14CvfYV
	zyEn/xVPO2UlD2hzSnm2ar8OnCkBvH9Kz+68s0FvB5mV8vhlf5NiY0RMaUj94IJl8438IyutxZU
	eOz6g2yVft/TX/DE4vX1ZfHxC3T++ljUm2G12sB0rUxTTaVFqHspObpY8AwVa1Lickc8eDJ8L7n
	xk8fnUv8jizg/3hSK8vSPHmmPB/mWKPfu52d3ElWAn
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr290969c88.16.1797069908648;
        Sat, 12 Dec 2026 02:05:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:08 -0800 (PST)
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
Subject: [PATCH 13/30] ALSA: es18xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:18 -0800
Message-ID: <20261212100235.42454-14-enelsonmoore@gmail.com>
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
it from the es18xx sound driver. The value of the joystick bit in
register 0x40 is a guess based on the es1688 driver, but very likely to
be correct given that it is the only bit set in that driver,

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es18xx.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/isa/es18xx.c b/sound/isa/es18xx.c
index 3cadbf7cf238..6a891ac63ec8 100644
--- a/sound/isa/es18xx.c
+++ b/sound/isa/es18xx.c
@@ -1458,10 +1458,9 @@ static int snd_es18xx_initialize(struct snd_es18xx *chip,
 		snd_es18xx_mixer_write(chip, 0x64, 0x06);
 		if (mpu_port > 0 && mpu_port != SNDRV_AUTO_PORT) {
 			/* MPU401 share irq with audio
-			   Joystick enabled
 			   FM enabled */
 			snd_es18xx_mixer_write(chip, 0x40,
-					       0x43 | (mpu_port & 0xf0) >> 1);
+					       0x42 | (mpu_port & 0xf0) >> 1);
 		}
 		snd_es18xx_mixer_write(chip, 0x7f, ((irqmask + 1) << 1) | 0x01);
 	}
-- 
2.43.0


