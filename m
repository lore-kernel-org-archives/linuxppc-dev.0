Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15568606A320
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 04:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BcFoNyS1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkjgJ0W45z2y8F;
	Wed, 09 Dec 2026 15:35:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796790907;
	cv=none; b=jpG//iAqn3KHEMxcQldhk81L0Z2Pb5ZfJRfn3ev7qH7q4kVDFpwNNsLEp86wYd4sn/0L7Ws2F8tUipSADKqvwfyMYDBu0Eu5Jpo8OTk1U2s+r7hPGc3K+eDT9C+CA8pLj0tzLP5M8ReqrZB6gMtGVJTTeNeDPxqvmae7qaQpS3M3zZjGgg9a1D14ZNTojk5QM2T2pGe4h0Hbo/q1ZohkjqG1m3Kv+r66R4fXDb5kYzpgBo6EymWPum4bPp8v8K++gb0qQC12oWzJgpxgX6Fc9WXz4U8q3hiT8D2p/DY5MVoSgK8PNrJXlfmFGhTAFm2d7VQjB1OHYOwoL7FxV5Q1ug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796790907; c=relaxed/relaxed;
	bh=80wEBGCIu3hwKkOrghTx4D3Y5eQ+aWk7dSveieeqDMM=;
	h=Date:From:To:Cc:Subject:Message-ID; b=MUfy5/faFhFCb0YP4EWPMZ4ACL9Fkx453jxWiprgr8/UFpIDGVK8hDgcN+fk05byd1D8R7oiffLHcsmVOsrdnyglQ0Ffj8ucC8BCZDo7POY5Ht9i8pH26M9DCL0xGJ4gVP9A0z5ymSED9s1rHEaYhZeqh3MgCAJ70wvFAE5kDMqrRh5nxEGToPj7seBhthxIx8WZGqh/DmzXWGZpnrOmbv70qpZBRN3V7S/HpcdpEGRdEXt3k5OAhy993/v5OEvVe+OiFeYdZikbK1s/E+vlPNHiO1Pw5tFO6QY9QhTomN164Ig1RGy5sRcJR5ura171lH+2irP6f75M4H0p4CLpnw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BcFoNyS1; dkim-atps=neutral; spf=pass (client-ip=192.198.163.16; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BcFoNyS1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.16; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkjgD2rhxz2y7W
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 15:35:02 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796790904; x=1828326904;
  h=date:from:to:cc:subject:message-id;
  bh=80wEBGCIu3hwKkOrghTx4D3Y5eQ+aWk7dSveieeqDMM=;
  b=BcFoNyS1Ao/lofzvTSdVHWWDE8EsQ1sxbDQLuU2NEfeZHJb2KUg7lHun
   +XH/tp6qevgPQYxWm01SG6Q4IuEVdR3UhXJb52hr/VhXo0TOt3QYdEU0B
   1pThAta1Rrn9e5FrFZEvEuSEbczSx3vumV3Uk1q/6iY5A+SlRl2ferzvm
   ZmPgYVUKmZQo/Ue0JY+KSX+D8huFF157QPxDjxqfY0GiKMHhu0Xb+cFe4
   4JkfcgcKMJSH3qOqlOyB+Es4QCGD6gsYrYUOutslOnp1zdokOrdyWN/sm
   /3BCKad8xhPXqsCuqUsvBVfO9DiXJ9pwPdTYC9vpLwJZEkGJj8sbyvXiP
   Q==;
X-CSE-ConnectionGUID: VtJ8kA0USI26QkoatdnO1Q==
X-CSE-MsgGUID: D6mb+0NlQJSGyAOU6xlCRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5759724"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5759724"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:34:58 -0800
X-CSE-ConnectionGUID: SpNPZX/hTN+xT2eZUBJghQ==
X-CSE-MsgGUID: nImD4vSVRvW8Mbh6sl3DTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14947577"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 08 Dec 2026 20:34:56 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb9OH-000000001lP-3ZW1;
	Wed, 09 Dec 2026 04:34:53 +0000
Date: Wed, 09 Dec 2026 12:34:05 +0800
From: kernel test robot <lkp@intel.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: [powerpc:next-test] BUILD SUCCESS
 80bdafc64130aabf2436d97b9cec31481a439aca
Message-ID: <20261209123405.xKGLDIzC-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git next-test
branch HEAD: 80bdafc64130aabf2436d97b9cec31481a439aca  powerpc: fix kernel-doc warning

elapsed time: 771m

configs tested: 581
configs skipped: 288

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                randconfig-r2102-20261208    clang-24   cocci
alpha                randconfig-r2102-20261208    gcc-10.5.0 cocci
alpha                randconfig-r2103-20261208    gcc-12.5.0 cocci
alpha                randconfig-r2108-20261208    gcc-16.2.0 cocci
alpha                randconfig-r2110-20261208    gcc-16.2.0 cocci
alpha                randconfig-r2301-20261208    gcc-12.5.0 sparse
alpha                randconfig-r2305-20261208    gcc-12.5.0 sparse
alpha                randconfig-r2306-20261208    gcc-14.4.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                             hsdk_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                  randconfig-r2100-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2105-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2106-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2111-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2302-20261208    gcc-12.5.0 sparse
arc                  randconfig-r2302-20261208    gcc-8.5.0  sparse
arc                  randconfig-r2305-20261208    gcc-8.5.0  sparse
arc                            tb10x_defconfig    clang-19
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                      am200epdkit_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                             mmp2_defconfig    clang-19
arm                           moxart_defconfig    clang-19
arm                        multi_v4t_defconfig    clang-19
arm                          mv78xx0_defconfig    gcc-16.2.0
arm                         mvebu_v5_defconfig    gcc-16.2.0
arm                         mvebu_v7_defconfig    gcc-16.2.0
arm                          orion5x_defconfig    clang-21
arm                           pxa910_defconfig    clang-24
arm                              pxa_defconfig    clang-24
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261208    gcc-12.5.0 cocci
arm                  randconfig-r2103-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261208    gcc-9.5.0  cocci
arm                  randconfig-r2107-20261208    clang-18   cocci
arm                  randconfig-r2107-20261208    clang-21   cocci
arm                  randconfig-r2107-20261208    clang-24   cocci
arm                  randconfig-r2107-20261208    gcc-9.5.0  cocci
arm                  randconfig-r2110-20261208    gcc-9.5.0  cocci
arm                  randconfig-r2111-20261208    gcc-11.5.0 cocci
arm                  randconfig-r2111-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2303-20261208    gcc-8.5.0  sparse
arm                  randconfig-r2308-20261208    clang-24   sparse
arm                  randconfig-r2309-20261208    clang-17   sparse
arm                         realview_defconfig    clang-17
arm                         spear3xx_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                randconfig-r2101-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2107-20261208    clang-24   cocci
arm64                randconfig-r2109-20261208    clang-24   cocci
arm64                randconfig-r2109-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2300-20261208    gcc-8.5.0  sparse
arm64                randconfig-r2301-20261208    gcc-12.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-19
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2001-20261208    clang-19
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                 randconfig-r2100-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2103-20261208    gcc-14     cocci
csky                 randconfig-r2105-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2107-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2109-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2302-20261208    gcc-8.5.0  sparse
csky                 randconfig-r2303-20261208    gcc-8.5.0  sparse
csky                 randconfig-r2308-20261208    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261208    gcc-13.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-19
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2001-20261208    clang-19
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon              randconfig-r2101-20261208    clang-24   cocci
hexagon              randconfig-r2103-20261208    clang-24   cocci
hexagon              randconfig-r2103-20261208    gcc-12.5.0 cocci
hexagon              randconfig-r2105-20261208    gcc-13.5.0 cocci
hexagon              randconfig-r2105-20261208    gcc-8.5.0  cocci
hexagon              randconfig-r2106-20261208    gcc-11.5.0 cocci
hexagon              randconfig-r2110-20261208    clang-24   cocci
hexagon              randconfig-r2300-20261208    gcc-8.5.0  sparse
hexagon              randconfig-r2301-20261208    gcc-8.5.0  sparse
hexagon              randconfig-r2307-20261208    gcc-14.4.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2100-20261208    clang-23   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2101-20261208    clang-23   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2102-20261208    clang-23   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2103-20261208    clang-23   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2104-20261208    clang-23   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2105-20261208    clang-23   cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2200-20261208    clang-23   smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                 randconfig-r2101-20261208    gcc-12.5.0 cocci
i386                 randconfig-r2300-20261208    gcc-12.5.0 sparse
i386                 randconfig-r2304-20261208    gcc-12.5.0 sparse
i386                 randconfig-r2305-20261208    gcc-8.5.0  sparse
i386                 randconfig-r2309-20261208    gcc-13.5.0 sparse
i386                 randconfig-r2311-20261208    clang-24   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch                 loongson32_defconfig    gcc-16.2.0
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2200-20261208    clang-18   smatch
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch            randconfig-r2107-20261208    gcc-16.2.0 cocci
loongarch            randconfig-r2108-20261208    gcc-11.5.0 cocci
loongarch            randconfig-r2109-20261208    clang-18   cocci
loongarch            randconfig-r2109-20261208    gcc-16.2.0 cocci
loongarch            randconfig-r2110-20261208    clang-21   cocci
loongarch            randconfig-r2307-20261208    clang-24   sparse
loongarch            randconfig-r2308-20261208    clang-17   sparse
loongarch            randconfig-r2310-20261208    clang-17   sparse
loongarch            randconfig-r2310-20261208    gcc-11.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           amiga_defconfig    gcc-16.2.0
m68k                          apollo_defconfig    clang-19
m68k                          apollo_defconfig    clang-24
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                         m5272c3_defconfig    clang-19
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                 randconfig-r2100-20261208    clang-24   cocci
m68k                 randconfig-r2100-20261208    gcc-12.5.0 cocci
m68k                 randconfig-r2103-20261208    gcc-13.5.0 cocci
m68k                 randconfig-r2105-20261208    clang-24   cocci
m68k                 randconfig-r2106-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2107-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261208    clang-18   cocci
m68k                 randconfig-r2108-20261208    clang-21   cocci
m68k                 randconfig-r2109-20261208    gcc-9.5.0  cocci
m68k                 randconfig-r2301-20261208    gcc-8.5.0  sparse
m68k                 randconfig-r2303-20261208    gcc-8.5.0  sparse
m68k                 randconfig-r2308-20261208    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze           randconfig-r2102-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2300-20261208    gcc-8.5.0  sparse
microblaze           randconfig-r2303-20261208    gcc-12.5.0 sparse
microblaze           randconfig-r2305-20261208    gcc-14     sparse
microblaze           randconfig-r2307-20261208    clang-24   sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                      decstation_defconfig    gcc-16.2.0
mips                           eyeq6_defconfig    clang-21
mips                            ip28_defconfig    gcc-16.2.0
mips                      loongson2k_defconfig    clang-19
mips                 malta_qemu_32r6_defconfig    gcc-16.2.0
mips                         maltaup_defconfig    clang-21
mips                     maltaup_xpa_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                 randconfig-r2101-20261208    gcc-12.5.0 cocci
mips                 randconfig-r2302-20261208    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261208    gcc-13.5.0 sparse
mips                 randconfig-r2311-20261208    gcc-13.5.0 sparse
mips                           rm200_defconfig    gcc-16.2.0
nios2                             alldefconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                randconfig-r2101-20261208    gcc-12.5.0 cocci
nios2                randconfig-r2104-20261208    gcc-12.5.0 cocci
nios2                randconfig-r2108-20261208    gcc-16.2.0 cocci
nios2                randconfig-r2110-20261208    gcc-11.5.0 cocci
nios2                randconfig-r2111-20261208    gcc-9.5.0  cocci
nios2                randconfig-r2302-20261208    gcc-11.5.0 sparse
nios2                randconfig-r2306-20261208    clang-24   sparse
nios2                randconfig-r2309-20261208    clang-24   sparse
nios2                randconfig-r2311-20261208    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc          de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc             randconfig-r2102-20261208    gcc-13.5.0 cocci
openrisc             randconfig-r2103-20261208    gcc-10.5.0 cocci
openrisc             randconfig-r2103-20261208    gcc-12.5.0 cocci
openrisc             randconfig-r2110-20261208    gcc-16.2.0 cocci
openrisc             randconfig-r2305-20261208    gcc-12.5.0 sparse
openrisc             randconfig-r2309-20261208    gcc-11.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc               randconfig-r2101-20261208    gcc-13.5.0 cocci
parisc               randconfig-r2106-20261208    clang-21   cocci
parisc               randconfig-r2106-20261208    gcc-16.2.0 cocci
parisc               randconfig-r2108-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2109-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2304-20261208    gcc-11.5.0 sparse
parisc               randconfig-r2306-20261208    clang-24   sparse
parisc               randconfig-r2306-20261208    gcc-16.2.0 sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                    currituck_defconfig    gcc-16.2.0
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                         fsp2_defconfig    gcc-16.2.0
powerpc                    lite5200b_defconfig    gcc-16.2.0
powerpc                      mpc5200_defconfig    clang-24
powerpc                  mpc837x_rdb_defconfig    gcc-16.2.0
powerpc                   mpc885_ads_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    clang-21
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc              randconfig-r2100-20261208    gcc-12.5.0 cocci
powerpc              randconfig-r2100-20261208    gcc-13.5.0 cocci
powerpc              randconfig-r2104-20261208    clang-24   cocci
powerpc              randconfig-r2107-20261208    gcc-16.2.0 cocci
powerpc              randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2111-20261208    clang-21   cocci
powerpc              randconfig-r2111-20261208    clang-24   cocci
powerpc              randconfig-r2304-20261208    gcc-8.5.0  sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      taishan_defconfig    clang-19
powerpc                      tqm8541_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2101-20261208    gcc-14     cocci
powerpc64            randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2301-20261208    gcc-11.5.0 sparse
powerpc64            randconfig-r2301-20261208    gcc-14     sparse
powerpc64            randconfig-r2301-20261208    gcc-8.5.0  sparse
powerpc64            randconfig-r2304-20261208    gcc-14     sparse
powerpc64            randconfig-r2309-20261208    gcc-13.5.0 sparse
powerpc64            randconfig-r2310-20261208    clang-24   sparse
powerpc64            randconfig-r2310-20261208    gcc-14.4.0 sparse
riscv                             alldefconfig    gcc-16.2.0
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-17
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2001-20261208    clang-17
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2002-20261208    clang-17
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2004-20261208    clang-17
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2005-20261208    clang-17
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                randconfig-r2108-20261208    clang-24   cocci
riscv                randconfig-r2109-20261208    gcc-11.5.0 cocci
riscv                randconfig-r2110-20261208    clang-24   cocci
riscv                randconfig-r2111-20261208    gcc-16.2.0 cocci
riscv                randconfig-r2300-20261208    gcc-12.5.0 sparse
riscv                randconfig-r2303-20261208    gcc-12.5.0 sparse
riscv                randconfig-r2306-20261208    gcc-13.5.0 sparse
riscv                randconfig-r2308-20261208    gcc-14.4.0 sparse
riscv                randconfig-r2310-20261208    gcc-13.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-21
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2000-20261208    clang-24
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2001-20261208    clang-24
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2002-20261208    clang-24
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2003-20261208    clang-24
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2004-20261208    clang-24
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2005-20261208    clang-24
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2200-20261208    clang-17   smatch
s390                  randconfig-2200-20261208    clang-24   smatch
s390                 randconfig-r2105-20261208    gcc-12.5.0 cocci
s390                 randconfig-r2107-20261208    gcc-11.5.0 cocci
s390                 randconfig-r2109-20261208    gcc-16.2.0 cocci
s390                 randconfig-r2302-20261208    gcc-12.5.0 sparse
s390                 randconfig-r2303-20261208    gcc-11.5.0 sparse
s390                 randconfig-r2309-20261208    clang-24   sparse
s390                 randconfig-r2309-20261208    gcc-14.4.0 sparse
sh                                alldefconfig    gcc-16.2.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7705_defconfig    gcc-16.2.0
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                   randconfig-r2101-20261208    gcc-10.5.0 cocci
sh                   randconfig-r2102-20261208    gcc-14     cocci
sh                   randconfig-r2104-20261208    gcc-10.5.0 cocci
sh                   randconfig-r2106-20261208    clang-18   cocci
sh                   randconfig-r2109-20261208    clang-21   cocci
sh                   randconfig-r2111-20261208    clang-24   cocci
sh                   randconfig-r2111-20261208    gcc-16.2.0 cocci
sh                   randconfig-r2302-20261208    gcc-14     sparse
sh                   randconfig-r2306-20261208    clang-17   sparse
sh                   randconfig-r2306-20261208    gcc-13.5.0 sparse
sh                           rsk7203_defconfig    clang-21
sh                            se7206_defconfig    gcc-16.2.0
sh                            se7780_defconfig    clang-21
sh                   sh7785lcr_32bit_defconfig    clang-21
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                randconfig-r2104-20261208    gcc-13.5.0 cocci
sparc                randconfig-r2104-20261208    gcc-14     cocci
sparc                randconfig-r2105-20261208    gcc-12.5.0 cocci
sparc                randconfig-r2110-20261208    clang-18   cocci
sparc                randconfig-r2307-20261208    gcc-11.5.0 sparse
sparc                randconfig-r2309-20261208    gcc-16.2.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64              randconfig-r2104-20261208    gcc-12.5.0 cocci
sparc64              randconfig-r2108-20261208    gcc-9.5.0  cocci
sparc64              randconfig-r2111-20261208    gcc-16.2.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                   randconfig-r2100-20261208    gcc-12.5.0 cocci
um                   randconfig-r2100-20261208    gcc-14     cocci
um                   randconfig-r2101-20261208    gcc-8.5.0  cocci
um                   randconfig-r2102-20261208    gcc-8.5.0  cocci
um                   randconfig-r2104-20261208    gcc-12.5.0 cocci
um                   randconfig-r2104-20261208    gcc-8.5.0  cocci
um                   randconfig-r2105-20261208    gcc-10.5.0 cocci
um                   randconfig-r2106-20261208    gcc-8.5.0  cocci
um                   randconfig-r2107-20261208    gcc-16.2.0 cocci
um                   randconfig-r2108-20261208    clang-24   cocci
um                   randconfig-r2300-20261208    gcc-14     sparse
um                   randconfig-r2305-20261208    gcc-11.5.0 sparse
um                   randconfig-r2310-20261208    clang-24   sparse
um                   randconfig-r2311-20261208    clang-17   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261209    clang-22
x86_64      buildonly-randconfig-1001-20261209    clang-22
x86_64      buildonly-randconfig-1002-20261209    clang-22
x86_64      buildonly-randconfig-1003-20261209    clang-22
x86_64      buildonly-randconfig-1004-20261209    clang-22
x86_64      buildonly-randconfig-1005-20261209    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2006-20261208    clang-23
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2007-20261208    clang-23
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2008-20261208    clang-23
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2009-20261208    clang-23
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2010-20261208    clang-23
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2011-20261208    clang-23
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64               randconfig-r2105-20261208    gcc-14     cocci
x86_64               randconfig-r2106-20261208    clang-24   cocci
x86_64               randconfig-r2106-20261208    gcc-16.2.0 cocci
x86_64               randconfig-r2111-20261208    clang-18   cocci
x86_64               randconfig-r2300-20261208    gcc-11.5.0 sparse
x86_64               randconfig-r2311-20261208    gcc-14.4.0 sparse
x86_64               randconfig-r2311-20261208    gcc-16.2.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    clang-23
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    clang-23
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    clang-23
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   nommu_kc705_defconfig    clang-17
xtensa                randconfig-2000-20261208    clang-19
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2001-20261208    clang-19
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa               randconfig-r2102-20261208    gcc-12.5.0 cocci
xtensa               randconfig-r2103-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2106-20261208    clang-24   cocci
xtensa               randconfig-r2108-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2109-20261208    clang-24   cocci
xtensa               randconfig-r2304-20261208    gcc-8.5.0  sparse
xtensa               randconfig-r2306-20261208    gcc-11.5.0 sparse
xtensa               randconfig-r2307-20261208    clang-17   sparse
xtensa               randconfig-r2307-20261208    gcc-13.5.0 sparse
xtensa               randconfig-r2308-20261208    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

