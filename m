Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D13606A32E
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGYLdTwl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhsG5qzsz3byT;
	Sat, 12 Dec 2026 21:05:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1244"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069938;
	cv=none; b=Cqyuqhu39AsraYeNe8GSERWjfibfVlvSjTNAGe/8cJP5BRGNeH8qEdvId/svOaXZacfnvUX7RvUnjseKffNU+FLmkFAo215IdsZjWruAPsopXsUaP2o1yBSfDUqiJwzPu7gc6G/g/tzIbJFtQvgF83g2otIxoh6JJeUDmqYDTPiHxqsUoQSBqbhtRi2LuEwY+unLOz3UkPAb8V3NmnLvVGooTvpADCN3+OyWfrCdF3wXB4Qu7tYxB100J5RmE781XjXLqXEGAO84Qx/in4WrdyBywX3k3WcM1fLdgKOBoTdmp6cORPkUJfCscjudWn128kQcsCeYffOGjqhWQuq6kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069938; c=relaxed/relaxed;
	bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=GstRfECLMVPH9cffFnyhn9afSn+UncCiHaitsg61g57xchZhaZcTXd3SOPPiT5dWY5UlfcbjR4ICmoeF3YJa1a/JQ72bXQ3hc4EzZJxP14DLLgU90NwohXlSTCw4qvSlWENIBm+7pz5MI1neBxn3pCHF/KRh0/v8gCAu3tp+Qu/N0/bO/VZBM1cbYyCw5LFsWvjg7RtHaJjKCD/N5DiWL8NIlSLmhyoGmRHxxENF8fjOurG6NAIyh9vFU9u9X+zHjyQZHsdA5JIunWc9zwrKiyWD2pZGl09QWZLr3gfbkL3oPDeJ50YBdcvz3OK7WkcHjNsCq9fhpjDxewl7BTC2Ww==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGYLdTwl; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1244; helo=mail-dl1-x1244.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGYLdTwl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1244; helo=mail-dl1-x1244.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1244.google.com (mail-dl1-x1244.google.com [IPv6:2607:f8b0:4864:20::1244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhsG0snrz3c56
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:05:38 +1100 (AEDT)
Received: by mail-dl1-x1244.google.com with SMTP id a92af1059eb24-1b5cd9b3131so285747c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069936; x=1797674736; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=SGYLdTwl6yrGfqdcdFbBCa0sRGP/c1+K6Tjq35es1v76+C1o13NXAoh0tCqcPDqHEa
         7gOQDCydGk0/bPP+gakvg5axy0N9CHXYOU8MZ82EkJly0ZQwhAe2nsM+az/ECosVYdh0
         rl9CXXe/ZhdvPPtovEf4TD94mh07hy7x2/cgyW+zD9kgZUBiABEi2AvgXyre2Mlx6Rma
         kxn2RWFyA3FQBTXnKD+PO4btP+ai/TVhV55g4Gt0bnHg/orzwiLCjV9OX1PFt3LaOzc9
         s7s4mxCut7IAfX9QCMG5tmyWcc88hB5znohePCiay8Vd/+0aR/Jw88BtOhORANfbttNP
         LBSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069936; x=1797674736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=OFgVlmBaxVBOFmivossoPCe2xYvTlPl+8Jaq0m/UFAuheLSuVdiDA5EERuczUJpWYw
         L1MbH1vWWXXyPS2huEK7ms2ExLmwKt3v6+77v0hqHYd9yhZcbzrVL5Q8IShO0/KQj/zt
         eiawm9KD4y7K+XYYkHN0cGzy/azqZ/6nF8UGDlduKUIGs+SycXdiR0XyFp4G+335OpzH
         ffLKFMPDgKzQDRaGEjYybgCJ5RvDiaQmUvvqEiVb/yFuapfOx9WP8rFOXeY4xcIGVn7l
         k4jVVdeLbPnDeBTp4nw5mI33CMioPfLUpWe6LkKJfsOsYgFaBS8DNg1cQYxE24/Mk8dg
         pYCg==
X-Forwarded-Encrypted: i=1; AL+hErElG6LewhXpI0iMvSc6bCKu5LJIjb1KAvSy+i2sth1PZlqAscMJ0JcpswtKG7i+jNJEamaUXxD1NGiTaDg=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9w5zg9D4s/ofmZKLgscGFaCY6zaP3yVjSmvMH9Wtt7NhqwrScL
	oSEqnWgoM9GNVLhzudNhYrtb+2j61/teo+SEzocviUd3NPx/M03wvHmB
X-Gm-Gg: AZFdTZef77t/5x99nmLxp8cJDOSdpFNBZFne1AmxtcFlkvBK24NgML9FRReTQQeeuq7
	IDtorZAEAHNf7en385wFGmx4pQBX7AGKtBlI4zrjMKBBXzokLpSnlAiWKbmg6VexnPH2Bu0mzQP
	xahgfIv/Zi/6leknIFIJYBRNz6mV3U+OyIR1L164wQqr/awTyEIzey+lH6vGtqqZdd8YjBsZj1/
	LqrwJM/jskG0IQLcZFlL4QwsXBDcGb8YlyrTY5hZ7D1aJ0kGPJiv7t557PTmKS+ImvPYN9tCPNW
	a8j/yw+7j5XgJtfKUvywKrJHG6pPv4k7ASHDzDTyhq2mPyZoyhJmVKFxX+bT6x4wyIlPLN5t1fY
	5P6yHcDzyyjQcVt2K5ZJzGBK9kI38AE1IixmHbow5gWA94xu9KVQJhQDJqAfPJ/PfZttsj0G2wB
	msVa+Gr27bcVaB+Gn1ywKvCOBwpcniVQ5+raUrF3paepPxyVy+mmNJ3kI/vPCEY7783CS10eaCT
	Pl+5zoNznAOmLsS2Vnhd2xPmReMXas6VrAexBTpbS0jezGcraw+wwIAwPsT3mbyiEV75k0ajZhE
	WOZByE1iC+rKXptKb+f/570xfQN1PVpOj8Q8OeBHv5N8WmmS0DIT8q2p6jdXuCe6yl1e7sQ+B9o
	L427Vq2B6ryxV94RNp+qlIYzXv1YL3xrXnLLz/azvuJa4ICWQwkPlKwg0yvQnCd39wDEO9o0VXS
	rOx4mVph4D4A1hT7gruLU=
X-Received: by 2002:a05:7022:318:b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1b621119c5emr1983751c88.11.1797069935790;
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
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
Subject: [PATCH 16/30] ALSA: galaxy: explain retained gameport-related code
Date: Sat, 12 Dec 2026 02:02:21 -0800
Message-ID: <20261212100235.42454-17-enelsonmoore@gmail.com>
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

Gameport support is being removed from the kernel. The galaxy sound
driver unconditionally sets a register bit that seems to enable the
gameport. Since it could possibly also affect other functionality and I
am not able to test on hardware, retain it and add a comment explaining
why.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/galaxy/galaxy.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/isa/galaxy/galaxy.c b/sound/isa/galaxy/galaxy.c
index aa31744ed582..3a715dd97d87 100644
--- a/sound/isa/galaxy/galaxy.c
+++ b/sound/isa/galaxy/galaxy.c
@@ -365,6 +365,12 @@ static int snd_galaxy_match(struct device *dev, unsigned int n)
 		return 0;
 	}
 
+	/*
+	 * This is a remnant of gameport support. Removing it would probably
+	 * work, but since it could possibly also affect other functionality,
+	 * keeping it is the safer option without access to this hardware to
+	 * test the change.
+	 */
 	config[n] |= GALAXY_CONFIG_GAME_ENABLE;
 	return 1;
 }
-- 
2.43.0


