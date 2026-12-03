Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33990606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 14:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d05TNJQl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgGjq3x4Jz2xLF;
	Fri, 04 Dec 2026 01:10:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796307023;
	cv=none; b=TAkA6ibJUWoVK632EQHdZKuZ33EFtLNH612mA26I0tGYY2aNTWQPotEl8e5qh3tR/TUjK3WTk7xPMyJ6jj6UBMbpdDA5/wGSZoT1Lgn6ZGbOYRBz57fUeSfoosBAQ4DB6tCLo4BupuLST7Ebbk/5LOA1n1spNJoMu2dylnQEI+a9rRvPBjKxiu0d+jnZdAblSof/g6h4qPzXGqvL/90+aeNsgfkzwvovpe/XP5jIfS79eSzRBRuk4XgAGti4x3D1POK2dxceg8FehNlDU9ozxqeGERWev0kLYdQhLvSImskg3gXvW/RuWMdt3Wh/WtrLeZjz8Etj33tz0p/xU7civw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796307023; c=relaxed/relaxed;
	bh=+/M4Nfm3FDBt1FRCsLP8XVITEOVI/HGTkc3qdzZQEEs=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=a77dqdA1fqlEctoLwtnHsdZhjGCJh7MM0sTgQAU9v2znXv6iuuUTcyuMiXGnwrsglev44xBsKAFDpFFfM14/0KMclgb9Nri3PUlbH4B/3gWQBrvtpzi4Nq4XwgJolHYn9ty1Y4HpUa+jmBzIh/lhUUiS2JCGvwOl0y/sI/HxAuwKh9utXNRXNkwOEgLREG5wFxIUYG0tzkb+w1nwdbK/XB6isF+j6XIDnN3RfRiYQies0v8iQ+GgxLFbJ1ljNWmLHbCWkeoaw35scJ+YTMKeCKEzVNotfUfRoBTf6cYregRew5hpXnM1l83GXPCoCXOWbj8Y96nX07+DdJeTkJm2Jw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d05TNJQl; dkim-atps=neutral; spf=pass (client-ip=192.198.163.11; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d05TNJQl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.11; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgGjn292jz2xL4
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 01:10:19 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796307022; x=1827843022;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+/M4Nfm3FDBt1FRCsLP8XVITEOVI/HGTkc3qdzZQEEs=;
  b=d05TNJQlNdrOyVX7+1i7qupS/WW2RUOJewUJXvaTLmlSh3zXZWBo5TNX
   py/eDxdYIjUQJtLwdWYwCmj7N0N0Py5JKoFy5tEhUXBN9IJ/byU1EwOSX
   r6tp5fipz2H7fNdcJhPG+jm5ZCUz9CZaJgFZE3NuiN0MidWtgir+EUy2b
   OmD7exoVix9XHkfVrnQo8GNfiBylTIOsHNmwGLzJw70gzdFi1yBZQeA5Z
   JFPR/RTcNiLmaxEzdf9ekUE3EYfbajNKdrIRWtYcOpERH1zM4wgeYbGd1
   drC8KO3V7BqzCDRzfnUo9S0/EkLXyy3z8Z+LwzlS5Enfy+3x2nzLYSynu
   Q==;
X-CSE-ConnectionGUID: zUS/Gc0FQneHHoy4n+nXAQ==
X-CSE-MsgGUID: daq3tmkkSAysWJD1i73HEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5173837"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5173837"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:10:14 -0800
X-CSE-ConnectionGUID: 4h9/o+f7RhmTgOIKP8fB2A==
X-CSE-MsgGUID: +kijg+vTSyeJPdJTdv+D3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15793440"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 03 Dec 2026 06:10:10 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7Ve-00000001hrV-2Y7D;
	Thu, 03 Dec 2026 14:10:06 +0000
Date: Thu, 3 Dec 2026 22:09:25 +0800
From: kernel test robot <lkp@intel.com>
To: Shivang Upadhyay <shivangu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, maddy@linux.ibm.com, mpe@ellerman.id.au,
	npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
	sshegde@linux.ibm.com, jpoimboe@kernel.org, peterz@infradead.org,
	shivangu@linux.ibm.com, ardb@kernel.org, will@kernel.org,
	sv@linux.ibm.com, joe.lawrence@redhat.com, song@kernel.org,
	mingo@kernel.org, mbenes@suse.cz
Subject: Re: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
Message-ID: <20261203220545.vC9asd9y-lkp@intel.com>
References: <20261202074059.899491-11-shivangu@linux.ibm.com>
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
In-Reply-To: <20261202074059.899491-11-shivangu@linux.ibm.com>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shivang,

kernel test robot noticed the following build errors:

[auto build test ERROR on powerpc/next]
[also build test ERROR on powerpc/fixes linus/master v7.4-rc5 next-20261202]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shivang-Upadhyay/objtool-Make-symbol-offsets-section-relative-in-linked-objects/20261202-131048
base:   https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git next
patch link:    https://lore.kernel.org/r/20261202074059.899491-11-shivangu%40linux.ibm.com
patch subject: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
config: powerpc64-randconfig-1000-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203220545.vC9asd9y-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203220545.vC9asd9y-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203220545.vC9asd9y-lkp@intel.com/

All errors (new ones prefixed by >>):

>> vmlinux.unstripped: error: objtool: p_rela(): can't find starting instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

