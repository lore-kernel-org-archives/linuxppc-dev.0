Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98E6606A329
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqphc4mv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhvJ3Pwyz3c8h;
	Sat, 12 Dec 2026 21:07:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::9"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797070044;
	cv=none; b=HXSHCJvdqdFXzPbN8nwWqaK3Q760Lb39SAZeJAkZsORjiVjrRTR9QZU+HyvuHtSF5FVSzi9h5gxNBIAnNXD2V9ALQUy5/DF4KJAC/A702gGSJLcpc760/AtD56U1VBbWNZKEx0hFBM6R58mja1BnavZPlPlZnlMYyMVJYupA0YGFbC0dBKijERWrhbJVQ7ceevYFqjm3g775FfUazM0VGS/RTBE7zXNsP9jwtkeobJDNnxDhXCzlOhBIKUHN66fN5umane7bO1/kjS6oSGksLO2+Mflnfs0JKVM2Se6u4c9IulV+IxGGmoZsdt0UzyMul55bibzi/A5Ib9N5mJQsrg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797070044; c=relaxed/relaxed;
	bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fhGOCM9s6hZasMYxoXKxfW1Nvwr07rUJjpegcz1KG0c85sDVbONroBtD92ZbMrlywlK5f34s1xwQVWUoFi/cl4yDA+FcfrOoGbXAHj+4lYamxo+AXC6E7mmv+eDT9gsrVCno2wd7H2sjUr3bmYjtdv5051/zJHWP5ulB6Nuu1oepAOAOHDCBB3W87iqk3fsQf/jQDf2k7m8GVmrdj4hJ/I9+f9haP/25osEdtAC2fU/UEurZ0egwOYvBUAJ9/XX3Vhq9/x/epTr3s5kFu2EzI0VigJOeT/9dRPFMR/oP8yRrOiz+NTBSv5jk2UwffYbjighbTJzBSbMYqcauN7sa1Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqphc4mv; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::9; helo=mail-dy2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqphc4mv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::9; helo=mail-dy2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x09.google.com (mail-dy2-x09.google.com [IPv6:2607:f8b0:4864:36::9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhvH5YrPz3c8g
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:07:23 +1100 (AEDT)
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-35adc681e1aso2125210eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070042; x=1797674842; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=tqphc4mvOIbaE+Asnwt+dQp5LDs9V6KsUn6Ycqg9c6kVyDsCjU2TqH8FdFBaWv7bMf
         vdzXF8UoVoD/5HIvJbrAiKF5BkH/AJ/eLd0FCO/I69VUGHJDIjux3trkZbbHSqvzAwYR
         wUzXljMdH/GFks2XYMg5ym/SDygnt+tT4844caY3GW6h0gt4Zf9fuO636aeuvyvgjghC
         Ype4PuLge75Qft3BiWNMrZgIgMxJAF9lx0J1z/cY/8jpxrGIjaC4EMxcZkEO5SVcI5GW
         ADGvoLpZgtVL+lPupmFcqiPNvmXHjpHpJCFq4y/h3Ln0tNoCvley+8emqr2LqV4LmwnX
         ysPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070042; x=1797674842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=Dpr8PP9Q3CggSM8J54V64j0CJFDtwiX9sROzUL0Bn3vuKzW0WiNUcCAUXEZuMUc7IX
         iRX2zoMkB9BHDoql70Yn1Pcm/Sa2iRFwFZSuBCCVPDtOA7WwNbzWfjNRFDBnYep8p1+R
         ckN2y5DJF4Y4IGmsHlZZ8mrpf4os2xaZZZYljvFartjzb4NyWk5f2xvz1gWN8LRXDaIV
         5NaON/O16RdroDn/4ANDa9SFjirVVzuXrg9uyIZ2o6eRWnABy1AQBCSLwHrDPWvJeJ8Q
         /C6iyNt7+2cs4fvxojdorhG+k5LJQ0VJC7vN6XTaeCWltpB0lAEWmypofinfI4lMBu5O
         Miyw==
X-Forwarded-Encrypted: i=1; AL+hErFGdUK4waIJJ2UFppZLL1vn/pnO37CmL24DVw/y8MxllrAo/+3MwDMSBytRGKuIvOHE+sk25zD7aNIOxaY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/38/bl6f5FYo+4cNmd0mb0S1a9udqAoagcMYkSyRj1q6o1LsR0
	GKoW0FotK3dYWKwwtaFUpc5xdLVn8EETOqErlBrT2bH31LdnL2jkMfVE
X-Gm-Gg: AZFdTZcPP9o8XndsS3bbKjS8se62Qhz3hAbcvKPFCk9athZsfVzVlT2CaEiVPE2bhmD
	WcGI57IgvuI0qIlB3DYWenU3cYEFBRbkF9kRiVbOcBC4/EKt+8CreOhE0pzASCW53uiLaxaLZUm
	zjgVw53zzF301a+h3uF9OCsWg2qABcPGDLFCVK+dDPPUPcsFHu9vz2hXGgTA3MT6EDwZhF1whK+
	kqpYgCjtUs+lL5flBm7c3vIr2APneB7H/O2b2C6afHYgOGcK4pSmz4sdi32lCK1dLnNQFKy2yA+
	vFQBoDeJu4QmyqmDng+UHehDJVY3azdxFmOh06bLuIV+RZTCStBatTpx89TxAAKP+riQlhMDl7x
	SGMDCBEqhm5udSn42Kq3GG4vMiIcitYiQM/aPqb4fJcgsJNoxgE7Nvt2W2od79xLs2WOUKLBt6W
	pjUogSuyfbrErSEg7ztTeaY8cvgHTks+tNu4FYxrh3hRhav0lTzNWiHCaFPHv17j0+FS6T8YDBv
	HRqHMaJs7d7n4aDaV23gh+VRdu+2E5N3qidMHfAw5jUQ5UqJlQvZZKdvEo6Y9/q2Ph1uz2ynaFc
	RqzM4G5HqpKTrqf4sjK8qu4inoVHklG07MB5iwlOKG+0kSS81WL9SVT+qyr9Rk5TvkB72ZxL8vX
	/7uROndOpRBeM0XQBQjNQ8mwsRErV1cj+DIFxr/lkPU5WwuxYn92jpcaRBU88m9x5WMrfw6inxB
	9RYwVk5wtRXhpP1J1n5WI=
X-Received: by 2002:a05:7022:299:10b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b62532bce7mr312512c88.24.1797070041813;
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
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
Subject: [PATCH 27/30] ALSA: remove gameport-related code from <sound/core.h>
Date: Sat, 12 Dec 2026 02:02:32 -0800
Message-ID: <20261212100235.42454-28-enelsonmoore@gmail.com>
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

Now that gameport support has been removed from all ALSA drivers,
remove all gameport-related code from <sound/core.h>.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 include/sound/core.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d6584967fd49..05ece5b91f52 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -411,13 +411,6 @@ void release_and_free_resource(struct resource *res);
 
 #define SNDRV_OSS_VERSION         ((3<<16)|(8<<8)|(1<<4)|(0))	/* 3.8.1a */
 
-/* for easier backward-porting */
-#if IS_ENABLED(CONFIG_GAMEPORT)
-#define gameport_set_dev_parent(gp,xdev) ((gp)->dev.parent = (xdev))
-#define gameport_set_port_data(gp,r) ((gp)->port_data = (r))
-#define gameport_get_port_data(gp) (gp)->port_data
-#endif
-
 /* PCI quirk list helper */
 struct snd_pci_quirk {
 	unsigned short subvendor;	/* PCI subvendor ID */
-- 
2.43.0


