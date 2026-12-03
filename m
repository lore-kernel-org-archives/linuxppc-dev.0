Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214E2606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vk/0p/mg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgFzT4T9xz2xKx;
	Fri, 04 Dec 2026 00:37:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305029;
	cv=none; b=HeeONsK771wgrIjxpdKhOB9mG7ua4EUwFjtDvpaYuwZWxv2ycwStE7rpB5ofBjxqllJnkhsi05PgGSw61MzUagVCe+IzHhY8xd84jDcP9pR6Wr6Ro2WnggJQ/dWp8hdvTtWmD62q3iJ4ymmKcpZ9Xxhcox75bCDvP7G/dDqKNamAlmRccH1gP5LruX111jlnrwafyG8Clgw1GoWmZ/nYXo2mAsJN5ZLF3rUQibVb3rlgF7xJex54YQ99boeT/NDzBEtRa+seobzhb8haFMplOcJGtzMs052feMy4o6GSPzpoW4lfIMKs6G1pvbFPfyEvHANJ/29LH4Jc/+FjBOPiXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305029; c=relaxed/relaxed;
	bh=qIb3ry0mi6dRtfDQbBKV2PUhfM/TZRQTma2yGw9doBY=;
	h=Date:From:To:Cc:Subject:Message-ID; b=mG/yDwmseFias5BawWyswV0M38cZ8NOjPy4CNMFLsJHhooxb9iOGmcFetLGDYtrpQT3gv1EpmAdSjNJzTfgHp0blS6uSLOmxk+CWrMjWTUNm0AuLST36BsF+Ee8ogfPV9WXRz9aKMf5HtI7UrVOgWtfNUtWR6DGhJdAHmKoQvk1D+7O4qLIHXsdnS4wbaQIxVvKbAPwaUKVpi+pHzbu/ICb++UquDRhY1qdcRmki2g1ub3QNN2Ri/HJPe02P9kdqUtnZrDalmy7e2+24m7soL+bji6LPvvnF2bUlr6WKczCTLNvnSOYgMILnFVphdrzvrHB4ERWhi2fMb/C9NKMI1Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vk/0p/mg; dkim-atps=neutral; spf=pass (client-ip=192.198.163.10; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vk/0p/mg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.10; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgFzQ0wqZz2xJT
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:37:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305026; x=1827841026;
  h=date:from:to:cc:subject:message-id;
  bh=qIb3ry0mi6dRtfDQbBKV2PUhfM/TZRQTma2yGw9doBY=;
  b=Vk/0p/mg+joHwUvpo51B/CCPdqdZmaFkAVTkOSQaZ+73ny+xofNSPDIM
   KotJIE8SUEfMx2/BXzxyxuUZJnURgiZixxbMPXhSpy4zYNnpnAVCQyAAn
   Eq0IFYNjdImYkhn5+Nynn+zosSMh1UOrqj+26Kx23+5yOv2oat1cKUGGY
   im2cHQAPSZW48SRq/WdqmeQ4G1NoS9rpakPKMSbyG9wDcgrNoVZKcAk/3
   y4h2oOoou0buSoXgp5LSSKlsisUa4EV/hDxfSQv9Pv0WjaQevhYxXSz+p
   2RgrI2ambqBgYcnKFg+9Hrqsr86JH9BlxWZigzgNcIPRk1JkwnZsutMo4
   Q==;
X-CSE-ConnectionGUID: u5J37PXnSHS5GLe7bD9YPA==
X-CSE-MsgGUID: UP8mrb14T9S+yOUkYR73GQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5152357"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5152357"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:37:01 -0800
X-CSE-ConnectionGUID: AlRHCv+9SG+BKQIe2ELItg==
X-CSE-MsgGUID: +QO6udboTpO64GRMaPLmpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14016296"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 05:37:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ6zZ-00000001hkR-3Od3;
	Thu, 03 Dec 2026 13:36:57 +0000
Date: Thu, 03 Dec 2026 21:36:37 +0800
From: kernel test robot <lkp@intel.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: [powerpc:next-test] BUILD SUCCESS
 4de38631437e16bc20879135fe09902fec1e9d59
Message-ID: <20261203213637.QZbkMoFg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
branch HEAD: 4de38631437e16bc20879135fe09902fec1e9d59  KVM: PPC: use assign_bit() where applicable

elapsed time: 772m

configs tested: 499
configs skipped: 274

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261202    gcc-11.5.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261202    gcc-11.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261202    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261202    gcc-8.5.0  cocci
alpha                randconfig-r2103-20261203    gcc-8.5.0  cocci
alpha                randconfig-r2111-20261203    gcc-11.5.0 cocci
alpha                randconfig-r2111-20261203    gcc-16.2.0 cocci
alpha                randconfig-r2300-20261203    gcc-12.5.0 sparse
alpha                randconfig-r2303-20261203    gcc-12.5.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261202    gcc-8.5.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261202    gcc-8.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261202    gcc-8.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261202    gcc-8.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261202    gcc-8.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261202    gcc-8.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261202    gcc-8.5.0  smatch
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2101-20261203    clang-19   cocci
arc                  randconfig-r2103-20261203    clang-19   cocci
arc                  randconfig-r2106-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2108-20261202    gcc-13.5.0 cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                          orion5x_defconfig    clang-21
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261202    gcc-13.5.0
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2001-20261202    gcc-13.5.0
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2002-20261202    gcc-13.5.0
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2200-20261202    gcc-8.5.0  smatch
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2100-20261203    gcc-8.5.0  cocci
arm                  randconfig-r2104-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2300-20261202    clang-24   sparse
arm                  randconfig-r2310-20261203    gcc-14     sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261202    gcc-13.5.0
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2001-20261202    gcc-13.5.0
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2002-20261202    gcc-13.5.0
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2200-20261202    clang-19   smatch
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                randconfig-r2101-20261203    gcc-8.5.0  cocci
arm64                randconfig-r2107-20261203    gcc-16.2.0 cocci
arm64                randconfig-r2109-20261202    gcc-8.5.0  cocci
arm64                randconfig-r2110-20261202    clang-17   cocci
arm64                randconfig-r2304-20261203    gcc-12.5.0 sparse
arm64                randconfig-r2309-20261203    gcc-16.2.0 sparse
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2200-20261202    gcc-16.2.0 smatch
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2101-20261202    gcc-14.4.0 cocci
csky                 randconfig-r2104-20261202    gcc-14.4.0 cocci
csky                 randconfig-r2105-20261202    gcc-8.5.0  cocci
csky                 randconfig-r2109-20261202    gcc-9.5.0  cocci
csky                 randconfig-r2111-20261202    gcc-13.5.0 cocci
csky                 randconfig-r2111-20261202    gcc-9.5.0  cocci
csky                 randconfig-r2303-20261202    clang-24   sparse
csky                 randconfig-r2310-20261202    gcc-9.5.0  sparse
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261203    gcc-11.5.0
hexagon               randconfig-1001-20261203    gcc-11.5.0
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2200-20261202    clang-17   smatch
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2102-20261202    gcc-8.5.0  cocci
hexagon              randconfig-r2107-20261203    gcc-14     cocci
hexagon              randconfig-r2301-20261203    gcc-12.5.0 sparse
hexagon              randconfig-r2305-20261203    gcc-12.5.0 sparse
hexagon              randconfig-r2309-20261202    gcc-9.5.0  sparse
i386                               allnoconfig    gcc-16.2.0
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1005-20261203    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261202    gcc-14
i386                  randconfig-2000-20261203    gcc-14
i386                  randconfig-2001-20261202    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2002-20261202    gcc-14
i386                  randconfig-2002-20261203    gcc-14
i386                  randconfig-2003-20261202    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2004-20261202    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2005-20261202    gcc-14
i386                  randconfig-2005-20261203    gcc-14
i386                  randconfig-2100-20261202    clang-22   cocci
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2101-20261202    clang-22   cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2102-20261202    clang-22   cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2103-20261202    clang-22   cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2104-20261202    clang-22   cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2105-20261202    clang-22   cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2200-20261202    clang-22   smatch
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
i386                 randconfig-r2105-20261202    gcc-8.5.0  cocci
i386                 randconfig-r2108-20261203    gcc-11.5.0 cocci
i386                 randconfig-r2110-20261203    gcc-16.2.0 cocci
i386                 randconfig-r2111-20261203    gcc-13.5.0 cocci
i386                 randconfig-r2301-20261202    clang-24   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261203    gcc-11.5.0
loongarch             randconfig-1001-20261203    gcc-11.5.0
loongarch             randconfig-2000-20261202    clang-24
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261202    clang-24
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2200-20261202    clang-18   smatch
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2102-20261203    clang-19   cocci
loongarch            randconfig-r2105-20261202    gcc-14.4.0 cocci
loongarch            randconfig-r2106-20261203    gcc-16.2.0 cocci
loongarch            randconfig-r2108-20261203    gcc-9.5.0  cocci
loongarch            randconfig-r2305-20261202    clang-24   sparse
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    gcc-11.5.0
m68k                  randconfig-2000-20261202    gcc-11.5.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261202    gcc-11.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261202    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                 randconfig-r2103-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2103-20261203    gcc-15.3.0 cocci
m68k                 randconfig-r2104-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2106-20261202    gcc-9.5.0  cocci
m68k                 randconfig-r2108-20261202    gcc-9.5.0  cocci
m68k                 randconfig-r2307-20261203    gcc-16.2.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261202    gcc-11.5.0
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261202    gcc-11.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze           randconfig-r2306-20261202    gcc-9.5.0  sparse
microblaze           randconfig-r2306-20261203    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-11.5.0
mips                         bcm63xx_defconfig    gcc-11.5.0
mips                            ci20_defconfig    clang-21
mips                      cu1000-neo_defconfig    clang-21
mips                            ip30_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261202    gcc-13.5.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261202    gcc-13.5.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261202    gcc-13.5.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261202    gcc-8.5.0  smatch
mips                  randconfig-2200-20261203    clang-17   smatch
mips                 randconfig-r2102-20261203    clang-22   cocci
mips                 randconfig-r2108-20261203    gcc-14     cocci
mips                 randconfig-r2109-20261203    gcc-13.5.0 cocci
mips                 randconfig-r2300-20261202    clang-18   sparse
mips                 randconfig-r2303-20261202    clang-24   sparse
mips                 randconfig-r2304-20261202    clang-24   sparse
mips                 randconfig-r2306-20261203    gcc-14     sparse
mips                           rm200_defconfig    clang-21
nios2                             alldefconfig    gcc-11.5.0
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261203    gcc-11.5.0
nios2                 randconfig-1001-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261202    clang-24
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261202    clang-24
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2200-20261202    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                randconfig-r2100-20261203    clang-19   cocci
nios2                randconfig-r2102-20261203    gcc-8.5.0  cocci
nios2                randconfig-r2107-20261202    clang-17   cocci
nios2                randconfig-r2109-20261202    clang-17   cocci
nios2                randconfig-r2109-20261203    gcc-16.2.0 cocci
nios2                randconfig-r2110-20261203    gcc-9.5.0  cocci
nios2                randconfig-r2301-20261202    clang-18   sparse
nios2                randconfig-r2304-20261202    clang-24   sparse
nios2                randconfig-r2305-20261202    clang-18   sparse
nios2                randconfig-r2308-20261202    clang-22   sparse
nios2                randconfig-r2308-20261203    gcc-14     sparse
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261202    gcc-13.5.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261202    gcc-13.5.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261202    gcc-13.5.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261202    gcc-15.3.0 smatch
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261203    gcc-15.3.0 cocci
openrisc             randconfig-r2109-20261202    gcc-13.5.0 cocci
openrisc             randconfig-r2110-20261203    gcc-14     cocci
openrisc             randconfig-r2301-20261202    clang-24   sparse
openrisc             randconfig-r2306-20261203    gcc-14     sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-2000-20261202    clang-24
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2001-20261202    clang-24
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2200-20261202    gcc-9.5.0  smatch
parisc                randconfig-2200-20261203    gcc-16.2.0 smatch
parisc               randconfig-r2105-20261202    gcc-14     cocci
parisc               randconfig-r2108-20261202    gcc-8.5.0  cocci
parisc               randconfig-r2302-20261203    gcc-12.5.0 sparse
parisc               randconfig-r2307-20261202    gcc-9.5.0  sparse
parisc               randconfig-r2307-20261203    gcc-10.5.0 sparse
parisc               randconfig-r2307-20261203    gcc-14     sparse
parisc               randconfig-r2308-20261203    gcc-10.5.0 sparse
parisc               randconfig-r2311-20261203    gcc-14     sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                  linkstation_defconfig    gcc-11.5.0
powerpc                  mpc8313_rdb_defconfig    gcc-11.5.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261202    gcc-8.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261202    gcc-8.5.0
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261202    gcc-8.5.0
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2200-20261202    clang-18   smatch
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc              randconfig-r2100-20261203    clang-22   cocci
powerpc              randconfig-r2102-20261202    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2310-20261203    gcc-10.5.0 sparse
powerpc                     socrates_defconfig    clang-21
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261202    gcc-8.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261202    gcc-8.5.0
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261202    gcc-8.5.0
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2200-20261202    clang-17   smatch
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64            randconfig-r2101-20261203    clang-22   cocci
powerpc64            randconfig-r2105-20261203    gcc-15.3.0 cocci
powerpc64            randconfig-r2108-20261202    clang-17   cocci
powerpc64            randconfig-r2109-20261203    gcc-11.5.0 cocci
powerpc64            randconfig-r2111-20261203    gcc-14     cocci
powerpc64            randconfig-r2111-20261203    gcc-9.5.0  cocci
powerpc64            randconfig-r2302-20261202    clang-24   sparse
powerpc64            randconfig-r2303-20261202    clang-18   sparse
powerpc64            randconfig-r2304-20261202    clang-18   sparse
powerpc64            randconfig-r2309-20261203    gcc-10.5.0 sparse
powerpc64            randconfig-r2310-20261203    gcc-16.2.0 sparse
powerpc64            randconfig-r2311-20261203    gcc-10.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261203    gcc-13.5.0
riscv                 randconfig-1001-20261203    gcc-13.5.0
riscv                 randconfig-2000-20261202    clang-24
riscv                 randconfig-2000-20261203    clang-22
riscv                 randconfig-2001-20261202    clang-24
riscv                 randconfig-2001-20261203    clang-22
riscv                 randconfig-2002-20261202    clang-24
riscv                 randconfig-2002-20261203    clang-22
riscv                 randconfig-2003-20261202    clang-24
riscv                 randconfig-2003-20261203    clang-22
riscv                 randconfig-2004-20261202    clang-24
riscv                 randconfig-2004-20261203    clang-22
riscv                 randconfig-2005-20261202    clang-24
riscv                 randconfig-2005-20261203    clang-22
riscv                 randconfig-2200-20261202    gcc-14.4.0 smatch
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
riscv                randconfig-r2107-20261202    gcc-9.5.0  cocci
riscv                randconfig-r2107-20261203    gcc-11.5.0 cocci
riscv                randconfig-r2302-20261202    clang-18   sparse
riscv                randconfig-r2307-20261202    clang-22   sparse
riscv                randconfig-r2308-20261203    gcc-16.2.0 sparse
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261203    gcc-13.5.0
s390                  randconfig-1001-20261203    gcc-13.5.0
s390                  randconfig-2000-20261202    clang-21
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2001-20261202    clang-21
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2002-20261202    clang-21
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2003-20261202    clang-21
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2004-20261202    clang-21
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2005-20261202    clang-21
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2102-20261203    gcc-15.3.0 cocci
s390                 randconfig-r2104-20261203    clang-19   cocci
s390                 randconfig-r2106-20261203    gcc-14     cocci
s390                 randconfig-r2107-20261202    gcc-13.5.0 cocci
s390                 randconfig-r2300-20261202    clang-24   sparse
s390                 randconfig-r2305-20261202    clang-24   sparse
sh                                 allnoconfig    clang-24
sh                         edosk7760_defconfig    clang-21
sh                    randconfig-1000-20261203    gcc-13.5.0
sh                    randconfig-1001-20261203    gcc-13.5.0
sh                    randconfig-2000-20261202    gcc-16.2.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2001-20261202    gcc-16.2.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2002-20261202    gcc-16.2.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2003-20261202    gcc-16.2.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2004-20261202    gcc-16.2.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2005-20261202    gcc-16.2.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2200-20261202    gcc-15.3.0 smatch
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                   randconfig-r2111-20261202    gcc-8.5.0  cocci
sh                   randconfig-r2311-20261202    clang-22   sparse
sh                            se7206_defconfig    gcc-11.5.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261202    gcc-14
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2001-20261202    gcc-14
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2200-20261202    gcc-11.5.0 smatch
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                randconfig-r2102-20261202    gcc-14     cocci
sparc                randconfig-r2105-20261203    clang-22   cocci
sparc                randconfig-r2106-20261202    clang-17   cocci
sparc                randconfig-r2106-20261202    gcc-13.5.0 cocci
sparc                randconfig-r2107-20261203    gcc-9.5.0  cocci
sparc                randconfig-r2108-20261203    gcc-16.2.0 cocci
sparc                randconfig-r2110-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2302-20261202    clang-24   sparse
sparc                randconfig-r2306-20261202    clang-22   sparse
sparc                randconfig-r2310-20261203    gcc-14     sparse
sparc64               randconfig-2000-20261202    gcc-14
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2001-20261202    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64              randconfig-r2100-20261202    gcc-14.4.0 cocci
sparc64              randconfig-r2106-20261203    gcc-11.5.0 cocci
sparc64              randconfig-r2106-20261203    gcc-9.5.0  cocci
sparc64              randconfig-r2107-20261202    gcc-8.5.0  cocci
sparc64              randconfig-r2108-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2110-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2111-20261202    clang-17   cocci
sparc64              randconfig-r2306-20261203    gcc-16.2.0 sparse
sparc64              randconfig-r2309-20261203    gcc-14     sparse
um                                 allnoconfig    clang-24
um                    randconfig-2000-20261202    gcc-14
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2001-20261202    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2200-20261202    gcc-12     smatch
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2100-20261202    gcc-14     cocci
um                   randconfig-r2102-20261202    gcc-14.4.0 cocci
um                   randconfig-r2109-20261203    gcc-14     cocci
um                   randconfig-r2109-20261203    gcc-9.5.0  cocci
um                   randconfig-r2110-20261202    gcc-13.5.0 cocci
um                   randconfig-r2308-20261203    gcc-14     sparse
um                   randconfig-r2309-20261202    clang-22   sparse
x86_64                             allnoconfig    clang-24
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261202    clang-22
x86_64                randconfig-2000-20261203    gcc-14
x86_64                randconfig-2001-20261202    clang-22
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2002-20261202    clang-22
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2003-20261202    clang-22
x86_64                randconfig-2003-20261203    gcc-14
x86_64                randconfig-2004-20261202    clang-22
x86_64                randconfig-2004-20261203    gcc-14
x86_64                randconfig-2005-20261202    clang-22
x86_64                randconfig-2005-20261203    gcc-14
x86_64                randconfig-2100-20261202    clang-22   cocci
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2101-20261202    clang-22   cocci
x86_64                randconfig-2101-20261203    clang-22   cocci
x86_64                randconfig-2102-20261202    clang-22   cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2103-20261202    clang-22   cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2104-20261202    clang-22   cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2105-20261202    clang-22   cocci
x86_64                randconfig-2105-20261203    clang-22   cocci
x86_64                randconfig-2200-20261202    clang-22   smatch
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261203    gcc-14     sparse
x86_64                randconfig-2301-20261203    gcc-14     sparse
x86_64                randconfig-2302-20261203    gcc-14     sparse
x86_64               randconfig-r2103-20261202    gcc-14.4.0 cocci
x86_64               randconfig-r2103-20261202    gcc-8.5.0  cocci
x86_64               randconfig-r2103-20261203    clang-22   cocci
x86_64               randconfig-r2104-20261202    gcc-14     cocci
x86_64               randconfig-r2104-20261203    clang-22   cocci
x86_64               randconfig-r2104-20261203    gcc-15.3.0 cocci
x86_64               randconfig-r2107-20261203    gcc-13.5.0 cocci
x86_64               randconfig-r2110-20261203    gcc-11.5.0 cocci
x86_64               randconfig-r2307-20261203    gcc-14     sparse
x86_64               randconfig-r2308-20261202    gcc-9.5.0  sparse
x86_64               randconfig-r2310-20261202    clang-22   sparse
x86_64               randconfig-r2311-20261203    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2200-20261202    gcc-9.5.0  smatch
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2101-20261202    gcc-14     cocci
xtensa               randconfig-r2101-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2101-20261203    gcc-15.3.0 cocci
xtensa               randconfig-r2103-20261202    gcc-14     cocci
xtensa               randconfig-r2105-20261203    clang-19   cocci
xtensa               randconfig-r2105-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2110-20261202    gcc-9.5.0  cocci
xtensa               randconfig-r2309-20261203    gcc-14     sparse
xtensa               randconfig-r2311-20261202    gcc-9.5.0  sparse
xtensa               randconfig-r2311-20261203    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

