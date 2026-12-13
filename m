Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C27660A261E
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 21:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AATzP1BQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnc0T4ZJZz2yLF;
	Mon, 14 Dec 2026 08:30:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797142268;
	cv=none; b=d6lVLk385p4dRCrd/16b/MiN7cx2aZAwOAAEkFM6AHHXhTa8yEemVUB9iOQrdVr7Ubu5P/BC/kBkYCkZ5BDd8ltkUWRQ1xwtU28BGjhtTsAsNOjgaofuKoY/mxNXPVV6rby78T/l5gJNAMA3T9W21dvWIuq82li0KPGHFC1CtiP4yuAMc2CGlpx0/2Tqw5yC709t4Jm/54hPUV2hHxu+rP/LjC4vljIydeP1PaSkV1vrowHyZHG9FuFgRdj1soNvoohBwa9zZShqMuWJ6yAhKnbKuWB1YKZRJ5a9n8yCZS4QeiVi4o1nn4frsGQjB/8s8pQgY5vV16Q2SkzK5ZuxfA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797142268; c=relaxed/relaxed;
	bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=bTxP/BLMgz0UrT2AaAYznnvXjoIEiJFnH3NwNDiy8vQw+yC+eqSGIddl0uNjy8rrLRpR3u9N56MxbtcRREM6bS+jpgCmKzOjnyZdHMqs2siddKqzWmJoQKBerGDV3s8DNvexjUNVv0EUHBHDx9anP5pK3baTbVazq7yv+poPrZn9K0pugGSSfCKJ7lqF8p4bPIcYBsFp/ufYO4AAuvY7nnMvD9Jp1XQOyYQt3+dwRLoCFHaK5D/KWYapnPUeLzxm/kWMCAbcrBiqj2G5DOgtIal0RVMOQ6g+f8sPBtE7d9J81Np6QV1Iy5sRHjhsy3XHN1z9R8kkxGeeEFcapKZkqw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AATzP1BQ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=dmitry.torokhov@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AATzP1BQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=dmitry.torokhov@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com [IPv6:2607:f8b0:4864:20::1330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnCcC4Y1Cz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 17:11:06 +1100 (AEDT)
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-389b2887035so2428277eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142265; x=1797747065; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
        b=AATzP1BQcmIYQKveHKIKO1Wx+WMQd0Z7PLGQRFedMiggVvk7pd4/4qQBCfFE2B6ym5
         Ml0f2qIDy0xrK8ipqMo3iS0vrsfXwpC14K/QqzS1bAqY1T7ShdSRoYemCt3/ECwbLjZZ
         b3KPYiKOfs8hMsMthz9WRXI1RQy1E/zy6YYnp2Lgvg0dri8W0a/D+nOvoJQy4WA0xeRI
         VSE7WJ4SSJWSo7mGqodIF4W0JtdEIU1d+bpy2g4V+Q595LpviX/k+WYUX/K4dEzx8M0R
         BujPe2ejO0amJ+ie3ZUIYPvH2pGm96L93Agti/NBzDpM/hvUVLcoYkOvdhnvt7igIF7i
         0spQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142265; x=1797747065;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
        b=wdpddtEVJNhjpThEzJry0U/a6IblgMbpGTIhURW44ocj/jrE4soybq4npaQZzsj2q9
         9g3Nr9Bq2+PFSolieU3p39C6V+l2Kh8AqyV36BZwnA309XabaKZtFnJ4HbNe9CaTHz9U
         loRJFc/KBKZUJK79ycCkM7dQXPvoRA46FMHbiQQ0uJ4/v8ckDht7cKvrKSPJIe+CvxCK
         NQx1MCffoB06vmCFDPwwX88z/Yf/vjju0jYYAOEU/iim6Otz12ji2zcDFn6AEhrl50P7
         JVKUWxz/JFWCasn+AoPLDf1ex/YsEwbzg4H0Wu3u3zNbpiOjsofEHF+r+HijU+7yI/xC
         /MNw==
X-Forwarded-Encrypted: i=1; AL+hErFEQsiwqbTznYjGPBinu1Qpv8F1xxlnLu+8xDt3yqUWeL3cCqkKNg2fAlmHFAX1E8HLNpXnIzDSC+mXj0E=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHx5hJBU++GQ+AzFbdeyHHaH2GpZKufC2cTsVzkW4wpJbfu7Vmy
	nKkAYXXKsaiLXdQEfmaRhQed4uoLkb1elXMweI2EU7kbTvumtQEPCye5
X-Gm-Gg: AZFdTZdd6ndovpdLjecoyIwVyZQlvgFM+xYoSjXVJ6D1cdpCkx/sCU2693W/gpgn88/
	hLo7lkVeyClrjONyT82oeUBBX5lwCzwdRK+6bRFEE5Q7QBZoAGlpPnwJtK9I5cBzw2GgnRYd7NZ
	S0k0pKdsIq3lUsWV4RqwWnBm02A8LzepcSXLVkCsQ45UezwuH6jFknSotN/Ryc4P9B5Saa19Wke
	WHkUVkHgG5ww74EhH1vUZ1gw2GtNq4F1LqrOobl46HlW9JwIF4iWoHwGV8YFH11WbqihyGn2+Kn
	HW83yJLPrUTU2r7sXW1kMWyExrgyrc6LyJKzkQsTB8tLFxUbSz2hS7lrFL4LQ/7psXRLkWd7pOJ
	iDj8HDTMLF8ZBftjm54aMiDwgysQ3lwdlf5N618ogk2oeEa3XCg5zbu63kjghiJ5keIWllCLWat
	SXTPOmBlH6iDdSzoMCmsWsWZyaEkGUq/Mu4+4DSRpBY5sQsSVFz0RBHaACIA1YtyTk1fBTCpOsj
	EOZ7KC4e0NcIi+P55U3cNMIxi9xHccZqJZU542emYR8r8SBIibtpnJvarULn/Y6ggTPOvcmwjZ0
	XUVD1wWEm4kxyIYbjf0vm0jW/R3kEsJzCvqTGwXs2g8pX6qzz34N1nQ0DuX++h/wShFGGJE=
X-Received: by 2002:a05:7300:2215:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-389fc98155amr3236643eec.31.1797142264730;
        Sat, 12 Dec 2026 22:11:04 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm14592975eec.23.2026.12.12.22.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:11:04 -0800 (PST)
Date: Sat, 12 Dec 2026 22:11:00 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Takashi Iwai <tiwai@suse.de>, Len Bao <len.bao@gmx.us>, Ruoyu Wang <ruoyuw560@gmail.com>, 
	=?utf-8?Q?C=C3=A1ssio?= Gabriel <cassiogabrielcontato@gmail.com>, Jude Gyimah <jude.gyimah87@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	Arnd Bergmann <arnd@arndb.de>, Hemanth Selam <hemanth.selam@gmail.com>, 
	Zhao Dongdong <zhaodongdong@kylinos.cn>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, linux-doc@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, cocci@inria.fr, linux-parisc@vger.kernel.org, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>, 
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>, Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and
 framework
Message-ID: <ax4xZnu0cN5CBRJk@google.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
X-Spam-Status: No, score=0.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ethan,

On Sat, Dec 12, 2026 at 02:02:05AM -0800, Ethan Nelson-Moore wrote:
> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.

This is not about availability of converters, nobody is choosing an old
ISA card for their modern computer. It is what is available in an old
box that one might want to play with.

> 
> Numerous sound drivers contain gameport support code, and the kernel
> also contains input drivers for many gameport joysticks.

Unless you are removing sound drivers as well I do not see the reason to
only remove gameport.

> There are also
> a few standalone gameport drivers that are not coupled to a sound
> driver. This adds up to almost 10,000 lines of code that likely sees
> almost no use in the real world.

That is likely true but we usually keep such old drivers anyways and
remove them when either there were extremely limited number of devices
or maintaining becomes significant burden.

> 
> Reduce future maintenance workload and eliminate this dead weight by
> removing all gameport drivers, documentation, and support code from the
> kernel.

So far the maintenance was very minimal. Maybe we should tell the agents
to avoid looking for security issues in those drivers and we can leave
them alone for few more years.

Thanks.

-- 
Dmitry

