Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3089606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 14:17:14 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmpRX5plhz2yYq;
	Sun, 13 Dec 2026 01:17:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797085032;
	cv=none; b=Ptx+2erg3VE4nCsxGo+LIfTjy+0PtC2Fv6FEGVVdP0XFl07WiNoGsMaFRfeGi5LHXisPdEq9fx4zQBkq1DEU104SwQk48+iND0eWFynSFMb+A/5ONjj3DRjVfjQWL8WeU60qxPBWszwBp8lQ9mYbeTAJ5Oo6UEXp5U9fg0GOzhX5nIApeQeojLn7mgMJvOh/LqqpqwpNVJW4TKaCA6OjpVXa+1jJLh/vlWKDjHfNwmTJnR3N+oopOGItansWyb5fY0DxbmWEbdlpVTTl6Ua09wtQ0A80ljVR551AK8JqU1SzsaQMt3lFF9dEjh66FwzJqXzU2Vl3ifA00IW1GQIvBA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797085032; c=relaxed/relaxed;
	bh=W+CfdDazqe8KvUaSF+pcfmnNxqD0GFX/8YQCBPP1fDg=;
	h=Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type; b=otOP9i8rTAnDD3tTpnt+yKtCvLBNVOpTeqJsAa5vogoRl0VS0Iucuc+mVunVn/8Z9am+jIaP3IKu7RKwdGUhvXolMbSjk3Nhc8PrzSDc0lbWqNMfot0ZB38WgIG2foyhJQAG2fmImGO3TFB3gYRiSddZVtZwtbMy+HdmdbxU/Pm5tR/b7Wwt9bSSae/aA94m9S8FUBiiKCULS97Y4/JYFsVlFfYFjgGfsbpg1osriyzJfnhitFoVovqBgFSbZFOX6T2LEBv1bz8a379NYI53aMvuEYsVnAcsOkP/OvY6RWZI73NOmBhz9vJ4kk9eciqH5/laoqxSEpZo+E9SsyTdew==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=suse.de; spf=pass (client-ip=195.135.223.131; helo=smtp-out2.suse.de; envelope-from=tiwai@suse.de; receiver=lists.ozlabs.org) smtp.mailfrom=suse.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=suse.de (client-ip=195.135.223.131; helo=smtp-out2.suse.de; envelope-from=tiwai@suse.de; receiver=lists.ozlabs.org)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmpRW4TKpz2y8W
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 01:17:11 +1100 (AEDT)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 39BBA1F793;
	Sat, 12 Dec 2026 14:17:07 +0000 (UTC)
Authentication-Results: smtp-out2.suse.de;
	none
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CA5D9134B1;
	Sat, 12 Dec 2026 14:17:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id NQ0uJmFXHWulRQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 14:17:05 +0000
Date: Sat, 12 Dec 2026 15:17:05 +0100
Message-ID: <87fqw2wplq.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>,	Randy Dunlap
 <rdunlap@infradead.org>,	Michael Ellerman <mpe@ellerman.id.au>,	Nicholas
 Piggin <npiggin@gmail.com>,	"Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>,	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,	Vladimir Oltean
 <vladimir.oltean@nxp.com>,	Luiz Augusto von Dentz
 <luiz.von.dentz@intel.com>,	Simon Horman <horms@kernel.org>,	Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>,	=?ISO-8859-1?Q?=22Uwe_Kleine-?=
 =?ISO-8859-1?Q?K=F6nig_=28The_Capable_Hub=29=22?=
 <u.kleine-koenig@baylibre.com>,	Dmitry Torokhov
 <dmitry.torokhov@gmail.com>,	Pengpeng Hou <pengpeng@iscas.ac.cn>,	Takashi
 Iwai <tiwai@suse.de>,	Len Bao <len.bao@gmx.us>,	Ruoyu Wang
 <ruoyuw560@gmail.com>,	=?ISO-8859-1?Q?C=E1ssio?= Gabriel
 <cassiogabrielcontato@gmail.com>,	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,	Zhao Dongdong
 <zhaodongdong@kylinos.cn>,	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,	Runyu Xiao
 <runyu.xiao@seu.edu.cn>,	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,	linuxppc-dev@lists.ozlabs.org,	cocci@inria.fr,
	linux-parisc@vger.kernel.org,	Jaroslav Kysela <perex@perex.cz>,	Takashi
 Iwai <tiwai@suse.com>,	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,	Julia Lawall
 <Julia.Lawall@inria.fr>,	Nicolas Palix <nicolas.palix@imag.fr>,	Paolo Abeni
 <pabeni@redhat.com>,	Vinod Koul <vkoul@kernel.org>,	Linus Walleij
 <linusw@kernel.org>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and framework
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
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
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Action: no action
X-Spam-Score: -4.00
X-Spamd-Result: default: False [-4.00 / 50.00];
	REPLY(-4.00)[];
	TAGGED_RCPT(0.00)[]
X-Spam-Level: 
X-Rspamd-Queue-Id: 39BBA1F793
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 11:02:05 +0100,
Ethan Nelson-Moore wrote:
> 
> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.
> 
> Numerous sound drivers contain gameport support code, and the kernel
> also contains input drivers for many gameport joysticks. There are also
> a few standalone gameport drivers that are not coupled to a sound
> driver. This adds up to almost 10,000 lines of code that likely sees
> almost no use in the real world.
> 
> Reduce future maintenance workload and eliminate this dead weight by
> removing all gameport drivers, documentation, and support code from the
> kernel.

I'm not much against such a removal, but the motivation here sounds a
bit doubtful.

Haven those stuff been ever so maintenance burden?
I didn't know, at least for the sound drivers side, they were trivial
and haven't been touched over years.

Then, the only reason to drop is that those hardware are obsolete?
But a bunch of PCI drivers are included in this series, and many of
them are still known to be actively used by users.  That can't be
justified blindly as obsolete.

Again, I'm not against removal, but I'd like to know whether the
action can be seen as significant benefit without regression.

Last but not least, it's really late in the game for 7.5.  Such a
change would be better done earlier.



thanks,

Takashi

