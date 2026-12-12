Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91705606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eGBM0YNp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmjfj6Pkkz3c3l;
	Sat, 12 Dec 2026 21:41:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797072093;
	cv=none; b=PJbsMBDvvuXQZkm6c5zhPyJEVwBH4TWOH7GkrAKCHnabcq29otZCQOQykDEDWgNXC1adUUSyzf0+ZFGnVwrONg8OFKo/zmAN+0pit7LMwAD8Kx5jm3kYoVIInHHsJDj7B6RqAB7UDL/YeIlX8hOYXcQN06thcX3Px4qZ/fR5VO/2O3L3D37NLoDMQOsFJbZMbKZB2h/ByZG0oUkSwNU/5NxGgayrCwqSlrRmdMKbr27DDZ9O80LYkVeGc6CdPjrDaocc5fXi0rqa2tAwtsSnLA99v1O1LAjlbOVcDclk7ejjC2FUs5z7E8K9qd3kkfXZMb56UZzJcj8wg9nhjQGfzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797072093; c=relaxed/relaxed;
	bh=i0IjAxEtC8T/YXQ1Z2vWIDD14ITVrrONyEKIxLb45LE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=iaoG9tFzlIGZrcF/WFmxvh4uKDGfG+RrWLQ7lMtsOTTV3vVs8gniRD2z49f5pWFfXP9mIXNjsdOIreR32rK4B53k1I+MWBKemW4lXH1GD8zbFF9poodH5B5YKCJ8ZH3JYviuHzgfiCork70NwoQqNQTh3NkPxquzaq0UPFnLA0Doxeij1s486LI8M3ZPLFbN60d53LVzjZy3MstDAjder3gDV/QAml34qKb71cDj0aCPLcCfvUt7bi+f1qhJ/fDQMwavfc81LeG8o8PEQXwdMNLeTl1AE9QazPJocZUSIM8bgeogIDINoNJtGKdOe+ETs60p1tM2Qr8Z8czAyNsHvg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eGBM0YNp; dkim-atps=neutral; spf=pass (client-ip=198.175.65.15; helo=mgamail.intel.com; envelope-from=andriy.shevchenko@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eGBM0YNp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=198.175.65.15; helo=mgamail.intel.com; envelope-from=andriy.shevchenko@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmjfg2bz7z3c3g
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:41:29 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797072091; x=1828608091;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=i0IjAxEtC8T/YXQ1Z2vWIDD14ITVrrONyEKIxLb45LE=;
  b=eGBM0YNpmaZQG63cnGmPp+EvnDe2wqYushZI92yqOcfJn8xJONf/EpUW
   WCGPp/+CrwIZdJwCsc0zApYneNpIvy0NFiRa0PX3Rw26lLgqZNpZ/R44O
   pE1aVrKSBzt/CrYGyTxzp+OwVkk7PAteVbhUrLKfWoNC0mSAGkxfryMP3
   tQfARAGDCxTwuQqGWbEKi8iY7QnJOqFgMjPLlCSS6oA6/bRNN5F7P9raX
   VmSFrfg4ms4fgfdkDLL0voGngpJPGbDuNepMvKA80PlsvlQCakvZhp+YG
   MNzbe/rQBlrZ2oBO8svigVSnZO+KzsfiQQwpUP/lfxtet8FHnEhrzHk+8
   w==;
X-CSE-ConnectionGUID: dxxIeYUMSYGwa0jUdSAy6A==
X-CSE-MsgGUID: sgzRc+rKRKCqCrkOndsO/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6100928"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6100928"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:41:24 -0800
X-CSE-ConnectionGUID: 8Pvq2yxmRbyZiI3nrmpmag==
X-CSE-MsgGUID: gBvwwCPOTs6rMhVmJOJOog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="18054595"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:41:16 -0800
Date: Sat, 12 Dec 2026 12:41:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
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
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and
 framework
Message-ID: <ax0kyTI7xO0DvpnX@ashevche-desk.local>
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
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 02:02:05AM -0800, Ethan Nelson-Moore wrote:
> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.

Okay, let's be straight: we kill one more device for retro-computing.

> Numerous sound drivers contain gameport support code, and the kernel
> also contains input drivers for many gameport joysticks. There are also
> a few standalone gameport drivers that are not coupled to a sound
> driver. This adds up to almost 10,000 lines of code that likely sees
> almost no use in the real world.
> 
> Reduce future maintenance workload and eliminate this dead weight by
> removing all gameport drivers, documentation, and support code from the
> kernel.

I'm not fan of this series, TBH, but I'm not one who has a burden on
maintaining this and more important to be responsible for the above mentioned
(and not only) users to make their lives miserable.

-- 
With Best Regards,
Andy Shevchenko



