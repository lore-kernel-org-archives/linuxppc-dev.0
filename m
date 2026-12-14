Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BCC606BB46
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 11:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cZWTyMKq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnyB83gLdz2xr2;
	Mon, 14 Dec 2026 22:09:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797246576;
	cv=none; b=anO8FMOxAzEzBmHHDPFON9PLnD1Oggcfc3Q1Qc7PjigwzHDBRY9cSUcTvf+kOelEpG32hKWcs2CcqjS4rVCSwrlqtwLloedEr/Pxd8xnBeBYsVBQZ5SGdyQj+9GLeVxUpo5rimgWddmtd/VdJPCKgJKqtsm0AfkzGASuFVtzXJw9ZQfXgr+30euSuwA0WDxDm+WZxoAhHmXJaMQX4sosSkEzlrwNiLbhA9PTZaobbA1AVsAccaabDNGPfquMWbhTijNyZs+ihVF8F+4qXo6t+ZE2wtIWaeh9gN1/4mWxkW/5luNDKkGcrDKHb4sjqu2dIh+7jTHTRla8XOO0KKYhFg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797246576; c=relaxed/relaxed;
	bh=i9X2d62EBu3pn/dwXPjO9sJRilN8s03VSmmGdGOC3u4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=NfxTo67s9D/8hNb5tMWEIEqFoblxch6o2qY2x/iXpmOa5pV+yTHdHH3pB+ZmVO4F/u6FVc1aG6LByIpl4c0CSzjSWulFo8ET6xscyzAtzGxa+QG57k35QgoubgRxz3koXZO/KJbEqU+I1zQ1tU53nyt6iQrJ6LdjZowfNulOJtnTPs1JPXZNZnrOxRszmH+1g3aKc9uEJzp7BBFbqHZL1t8M8kuCxtP0xSWelNUemXj/57in2xcobSm7SAn8zBic/zfGwleB0YmqZPvsxSsZAMjZpTGgOqG8sjHlAC54pYwM7v0Qgbkq0w0EWbiDPnglDoQj646YJt9K2pvL3VObdg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cZWTyMKq; dkim-atps=neutral; spf=pass (client-ip=192.198.163.17; helo=mgamail.intel.com; envelope-from=andriy.shevchenko@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cZWTyMKq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.17; helo=mgamail.intel.com; envelope-from=andriy.shevchenko@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnyB635kRz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 22:09:33 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246574; x=1828782574;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=i9X2d62EBu3pn/dwXPjO9sJRilN8s03VSmmGdGOC3u4=;
  b=cZWTyMKq/BHNjI0HN8cBLZDBRf0UD0oErt7hE0lVmKJkQRnGDcV+YJk9
   VewLekvGxEa4Gc1T05zaCqNMsrbVV2PODoCNKV+1FURo9RHHGY8LJIyo+
   dRwfZy9FLCS3ih4nJ9LA+4zvSoP2GdS1lsoPGYB/74D9BE05TKjkKvccd
   jyZ2JG3dQQXl4ZjviWueCr4n6lBv98VzYsz7adGOIUumZOwLobp/s2RUY
   /RIVs+SU1WtPmP+oI0oljzQQiWV7uzN67sk4PTcXwqogu4a0GeuRt6y3q
   Iywk2FIMq2ZEm2dltalGdw01siWzQz1icaC8QYcqQX70lIjhB279rrf3s
   A==;
X-CSE-ConnectionGUID: zSevXNapRtC6qdQWOB61hg==
X-CSE-MsgGUID: OHRd7/LwS+GIoxZxjoGmqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6282631"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6282631"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:09:29 -0800
X-CSE-ConnectionGUID: IezxYk9wSvmrZwoAS63rAw==
X-CSE-MsgGUID: qzhyNcHaQiapFZJsDfMcKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18332901"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:09:20 -0800
Date: Mon, 14 Dec 2026 13:09:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>, Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>, Ruoyu Wang <ruoyuw560@gmail.com>,
	=?iso-8859-1?Q?C=E1ssio?= Gabriel <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>, linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr, linux-parisc@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and
 framework
Message-ID: <ax_OXWKbQ1Shu9C6@ashevche-desk.local>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
 <CAD++jLnKsVYxCqiFr9pPkbHub0Z5fdfK29K-ypMPf78289HmNg@mail.gmail.com>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLnKsVYxCqiFr9pPkbHub0Z5fdfK29K-ypMPf78289HmNg@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:49:52PM +0100, Linus Walleij wrote:
> On Sat, Dec 12, 2026 at 11:03 AM Ethan Nelson-Moore
> <enelsonmoore@gmail.com> wrote:
> 
> > The gameport is an ISA-era analog controller/joystick port which last
> > appeared on sound cards in the early 2000s. Its analog nature causes
> > issues with accuracy and calibration which were bothersome even in its
> > heyday, and it is unlikely that many people are choosing to use it over
> > a modern controller. Furthermore, gameport to USB adapters are
> > available which do not require specialized drivers.
> 
> I have one of those USB adapters that I used with a Wingman Extreme
> joystick for MAME.
> 
> It *still* requires very tiresome calibration every time I use it...
> 
> So the above seems to give the impression that a USB adapter
> solves some problems related to "analog" joysticks, they don't
> really, the only problem they solve is to make it a HID USB
> device class problem.
> 
> But that is indeed nicer than trying to use a gameport.

FWIW, I have under my table my nice Intel HX Pentium-I Dual CPU machine which
has among others floppy drive and game port :-) And yes, I just was lucky to
buy 256Mb of RAM before the AI rush started, so I'm able to boot a new kernels
on it.

-- 
With Best Regards,
Andy Shevchenko



