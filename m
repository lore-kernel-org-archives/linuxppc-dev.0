Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D944C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Geh4qNMx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhsg4L00z3c6Z;
	Sat, 12 Dec 2026 21:05:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::4"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069959;
	cv=none; b=E49iF+gY5zuIEpCjYyY6qEoyy+E9rWsc6aJdUoR1HOC8nW8uQ6EbhK0ogM1VefGGyuDXdfSRw4hc8A3D+cW+bbTgb+9xNDfDjyaS0JVloGlBWplqNMIurY4D4YyUfUn6awbuq0vDyKsVyYVglrhGnsaF1LErWgMDhuotemuTjF9JHO+gHrc+PiJa7XzBSanxRhyyqnUexDdZRAyQzxKHbn+o6wWiIruVPQU5ZG5GX5LQFPRKxQrvDN/l5+xoIK88mSCPnRDuTkIUnEWQmSY0QQv6yXEb6JuxhdL53DKtW0e8DLrLDk+v256FGlK8cIDsmcdZgUXV+6JizWh1nzdBSw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069959; c=relaxed/relaxed;
	bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=EYH9Q9tfW2kUIxp0yVDOjQ2SQ9e3QtRnPUOCV2Q309LyeIbhD2aWQuKgK6lRmNPpNU/kLopYOaE6e0cj0g4XG+tmFlF7RMStBfHPJmgGHO6H5LmnGYuwP2RY4XQ6DaWxHV8MBrUcNa1EyRtfyKIcuCDgW/jR9eiKcmxEJBDv+pAMrR/Xqvun7JeiAkKTnyCnSSTzcg0GdoIcXpp8wIBdGmxR98KGvaqDaDz700AiEW9LZnRFsI/hNPHMAhkfOn3G/Hn2Mxp2VQbfF2JdevyykZ15hZQ8aEpSDzHooWCzkuMK3kn4WkClgpA2ruBxGK99BlhVvOjcI1Kyds1lAajSuA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Geh4qNMx; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::4; helo=mail-dl2-x04.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Geh4qNMx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::4; helo=mail-dl2-x04.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x04.google.com (mail-dl2-x04.google.com [IPv6:2607:f8b0:4864:38::4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhsg0CX9z3c6P
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:05:58 +1100 (AEDT)
Received: by mail-dl2-x04.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso818831c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069957; x=1797674757; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=Geh4qNMxy3PKfa2Uo3jiIPKK39LkQAdf7gidNun53ZPH9rI8mvd+mWjp1b+ZhG8sSU
         rio1apH72vCUpYeZ7c0iGQJG9S9Smc1ehE+yb4UE+yJvftePl08MkzrnVZG3SG59eDpZ
         A/HTo0V+NjhwEG2uAIBicyhTWPUiGquqPXpTPuYvDxypm1FNQOIKkAurEgZrS9OaGPj9
         zkqiO6HmrB1i4QtyedBDztFc2gKc391ZDtVSamihxyTRwjFccOylzXt5kdt2kM1tA6fL
         fRIcyyVCc4HIV1q34X3lMFVj4wA0Q861bYIlsXPoo6ZiHQlkNSwTfWJpTJvGG+ZKQmJ0
         /cjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069957; x=1797674757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=BECPdnfOCgq8DDzBXriy86ZPx/Zz4RpBdi01UF1TjHYHY2q5+joUNagaBBQ2BL3L9L
         5IP6eC4nFqZzD3l/Y2d0woMC+SgObIku0/vZ+yq5FdMLDzkAm4KCUx7CqdUArQNavvi0
         DKrz0uDgP/whUBMmPRT5kNJQE6h5rKCl+FHsorr/IMR3p9ivBLdZG8hfAmMv0rEOHjXp
         2D4V64FwrLUoQQDekLP8i/mIpwCCu83CodDjd0V73NxBc5r+bhS0ckD69r9PyOJN3J2s
         f1jb0YnHQ4JbqLSAkssHIu8ou9OrLotMdW2r1+AVnCbsm+vlY5ZzTLQJV63amZnLNgGA
         0PbA==
X-Forwarded-Encrypted: i=1; AL+hErFyWZWCLk/ThHS5j2kD1edUG/QzLdDxYPH9DUnL5UWiBOFjW25sr3IEEwF8KZx3smVw5Y4kNco4+DYJdh0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z81BdK4FaeOEAHK1o28jWKgEqjd9Q67Bog5j6TW7MwniIGMfHiM
	XJ8PWk/gy59uSOhnqgsGiDOSS89kqrNEVzBhg1nqHz5iCKOA9SpTDS8l
X-Gm-Gg: AZFdTZfbtUlx01A3Rc+s1lHzpW2eN5f50CKtOZADzJme5az+YayfxiNpREpKt/eBprG
	YQaVo+4uKKzIp547FLV5T04i0+wuJxmD2F0irCRHkcrlkt52iP0GXfTLYrnEwxNKnzHBkGVNnn+
	vuRJsidT3setUGoXxyG75S6zz0EoW0QjSIGuM0Jlp7pjaUz0APCcDSvRIAc+YTYP9F5GIYZL4x9
	aqIQ5P7KsGMUgRMVd/cBhSq//pdoqZC734+Z8Rpdu5uwk7asvqkGJO1Do2HJ4bEn5itqXBWCWyV
	X8zbJZlxTPPJ+WWmwY/snESTpo5Cp7kUFzyi4KNMFBdHUSn0s/ORqlH/3BsKjy4xlgNRnGDcGPK
	d+5xjQZpQgiUXEkiJkufsZK6KcObGU8xT0893IMPJ4OSYxwoWt+i9t6jr9fVE871K6dncc67x3W
	oN2x7NCEWNWM2x2AIn3SUYIItwE+v/0+lVl/VJ+5WBcBlc4XEJCwknlkpozTVxZCiMQHmgeSQuK
	tuRBPBAkdflijE67Jgq7gPA8Gjvteev0NKsysqykrgbSNy0kewFVcBhE+rWfuLgswC3idfj9AT/
	S89TOcPkpoTLSbQNg9abCSYloI9uN+O/QZqvkVrBQGLWpZ4hXXBWble7BI7Mif2xdhv/h8os66l
	4QnhJ5g6eOyAF4reRC4H4vKmXsl3u4XnPl6d4tE/7kyBKiPRxK5RtJNy5hovLEnD4r6Ue9qHF0o
	dTFDmr3WeklNP6QAwncRiNqIQS/pu9eUhX2rGXxd8WMw==
X-Received: by 2002:a05:701b:2214:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b621c0cf14mr934350c88.39.1797069956947;
        Sat, 12 Dec 2026 02:05:56 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:55 -0800 (PST)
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
Subject: [PATCH 18/30] ALSA: intel8x0: remove gameport reference from documentation
Date: Sat, 12 Dec 2026 02:02:23 -0800
Message-ID: <20261212100235.42454-19-enelsonmoore@gmail.com>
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
a reference to it from the intel8x0 sound driver's documentation.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index b4636e5199f4..1c075b89c208 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1300,9 +1300,8 @@ Note: the latest driver supports auto-detection of chip clock.
 if you still encounter too fast playback, specify the clock
 explicitly via the module option ``ac97_clock=41194``.
 
-Joystick/MIDI ports are not supported by this driver.  If your
-motherboard has these devices, use the ns558 or snd-mpu401
-modules, respectively.
+MIDI ports are not supported by this driver.  If your
+motherboard has one, use the snd-mpu401 module.
 
 The power-management is supported.
 
-- 
2.43.0


