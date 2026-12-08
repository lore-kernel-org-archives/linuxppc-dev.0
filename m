Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855BC606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 03:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxD249a4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk49k6M3Mz2y71;
	Tue, 08 Dec 2026 14:25:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796700346;
	cv=none; b=njGk3On+bu1zRQD9lEXmZSAioESI/SYUBs8QyplFzJ3PqtguInQ4tZSSyTxDzDm38uTeJSPKvgnm9Dvnp3lzCqHtsKoLIFIjVQYXP0NEU4hwZ7BfNfpLVWj3D6+VltByObyJ1FEgvQGhhAsJFIjhmNC58tuyOucQyNWQQYt4kehINg42JdLyAPhrqu4Ve/ONJfddhs8NVRc6TAQzoa+RikQZnT6JwnYvtmR4hLev3ttddKUIn4gUQwtWXztKFL9k7Zo0lsYigG/yLT3PgqvC0Rz9fl6ZxarfE6aWurHOS2jLP6KIJ6SxhCQ3jGdTQ7CLSzgoXf6qmnLZeCbmn8EGyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796700346; c=relaxed/relaxed;
	bh=TbfibVzqmPMqBgs8qwAE7rO/zq+Id6ldx/Rb11ut5O0=;
	h=Date:From:To:Cc:Subject:Message-ID; b=TAzWJJlZ8aPVx95ay2TVbSLu7QnJPGDA14+UpTrA3qCxi/iUp/dTnyN8Jc0R5Xc8X0YIqKLNRF4Ms2g8x/0VqKml73xmoLxIB98GSN+CsHkJ3bgnfw7hjutcz9fH15UwnYQ8B9/SMcBu4+A1QtQJhDWXcY49MKVHbuyvhmSadTXGF3ipc4f2brQlPxtqMjpxc2aEzXzR7sykNfDQcFn/Kd1J8NrFzOMQRCkN4/6usEVwnrv919bPnwl1SE+s000nQfK3vNx3v93CJ1Le0Cy13fYtB09wZXyDpuJgf66GvvuZ5qJClWrRANQTJsr5JS9o0w/SOYB0OtGdF2T3/RYuUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxD249a4; dkim-atps=neutral; spf=pass (client-ip=192.198.163.16; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxD249a4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.16; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk49h21KRz2y2B
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 14:25:42 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796700345; x=1828236345;
  h=date:from:to:cc:subject:message-id;
  bh=TbfibVzqmPMqBgs8qwAE7rO/zq+Id6ldx/Rb11ut5O0=;
  b=fxD249a4MNLNn/nbYCOpQ5zlFDu7PerdrxhgTawDHWvl3J6lgaxw9c00
   0gLl00rmZN5hw9jC07ZMLFzWQ6P1+N3/uSaPlUNh80LDB9NsqAjymJkUG
   PuhiTd/kGVuYiLLx5fAvtH+TNtENKGPrkNvWUl8NByl+dH+9fn11edQdt
   n8Ri0pwi7hkm4Lvsh5FC7Ny71zIFUULczJqyz7wA5t+2Y3YnlKKbXupqi
   3f3bEv56uizl6+dbsnD+8uIe2MCjx01cEwdBCFMeQz6Yr0solt4W9TYJs
   01qQ40PiEo9eDUK+mqi4f1w5viy4Gtgk6EH/K6YaEN8AuusE2THsyKxwZ
   Q==;
X-CSE-ConnectionGUID: SvxIbBaGTUa0acRXsflVmQ==
X-CSE-MsgGUID: H4onBMOqStyy8+nd561GwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5641954"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5641954"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:25:40 -0800
X-CSE-ConnectionGUID: bvPUZoghQdm7r4zazMo09w==
X-CSE-MsgGUID: FXsjecMVSwOjHkSdYMvBYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16598299"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 07 Dec 2026 19:25:34 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xalpb-00000001r2T-0ijH;
	Tue, 08 Dec 2026 03:25:31 +0000
Date: Tue, 08 Dec 2026 11:24:57 +0800
From: kernel test robot <lkp@intel.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: [powerpc:merge] BUILD SUCCESS
 a0d7b56e609eef26d15c28290b262bb4a855662c
Message-ID: <20261208112457.sm1uILYk-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git merge
branch HEAD: a0d7b56e609eef26d15c28290b262bb4a855662c  Automatic merge of 'next' into merge (2026-12-07 11:36)

elapsed time: 1074m

configs tested: 500
configs skipped: 22

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261207    gcc-10.5.0
alpha                 randconfig-2001-20261207    gcc-10.5.0
alpha                 randconfig-2200-20261207    gcc-10.5.0 smatch
alpha                randconfig-r2101-20261207    clang-22   cocci
alpha                randconfig-r2102-20261207    gcc-15.3.0 cocci
alpha                randconfig-r2106-20261207    clang-24   cocci
alpha                randconfig-r2109-20261207    gcc-14     cocci
alpha                randconfig-r2109-20261207    gcc-14.4.0 cocci
alpha                randconfig-r2300-20261207    clang-21   sparse
alpha                randconfig-r2306-20261207    gcc-16.2.0 sparse
alpha                randconfig-r2308-20261207    gcc-8.5.0  sparse
alpha                randconfig-r2309-20261207    gcc-16.2.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261207    gcc-12.5.0
arc                   randconfig-2001-20261207    gcc-12.5.0
arc                   randconfig-2002-20261207    gcc-12.5.0
arc                   randconfig-2003-20261207    gcc-12.5.0
arc                   randconfig-2004-20261207    gcc-12.5.0
arc                   randconfig-2005-20261207    gcc-12.5.0
arc                   randconfig-2006-20261207    gcc-16.2.0
arc                   randconfig-2007-20261207    gcc-16.2.0
arc                   randconfig-2200-20261207    gcc-8.5.0  smatch
arc                  randconfig-r2105-20261207    clang-17   cocci
arc                  randconfig-r2105-20261207    clang-20   cocci
arc                  randconfig-r2106-20261207    gcc-8.5.0  cocci
arc                  randconfig-r2108-20261207    gcc-8.5.0  cocci
arc                  randconfig-r2302-20261207    clang-21   sparse
arc                  randconfig-r2302-20261207    clang-24   sparse
arc                  randconfig-r2310-20261207    gcc-8.5.0  sparse
arc                            tb10x_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-2000-20261207    clang-24
arm                   randconfig-2001-20261207    clang-24
arm                   randconfig-2002-20261207    clang-24
arm                   randconfig-2003-20261207    gcc-16.2.0
arm                   randconfig-2004-20261207    gcc-16.2.0
arm                   randconfig-2005-20261207    gcc-16.2.0
arm                   randconfig-2006-20261207    gcc-16.2.0
arm                   randconfig-2200-20261207    clang-24   smatch
arm                  randconfig-r2101-20261207    clang-17   cocci
arm                  randconfig-r2102-20261207    gcc-16.2.0 cocci
arm                  randconfig-r2104-20261207    clang-17   cocci
arm                  randconfig-r2106-20261207    gcc-11.5.0 cocci
arm                  randconfig-r2107-20261207    gcc-8.5.0  cocci
arm                  randconfig-r2109-20261207    gcc-8.5.0  cocci
arm                  randconfig-r2306-20261207    clang-17   sparse
arm                         realview_defconfig    gcc-16.2.0
arm                            tegra_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261207    gcc-10.5.0
arm64                 randconfig-1001-20261207    gcc-10.5.0
arm64                 randconfig-1002-20261207    gcc-10.5.0
arm64                 randconfig-1003-20261207    gcc-10.5.0
arm64                 randconfig-2000-20261207    clang-24
arm64                 randconfig-2001-20261207    clang-24
arm64                 randconfig-2002-20261207    clang-24
arm64                 randconfig-2003-20261207    gcc-8.5.0
arm64                 randconfig-2004-20261207    gcc-8.5.0
arm64                 randconfig-2005-20261207    gcc-8.5.0
arm64                 randconfig-2006-20261207    gcc-8.5.0
arm64                 randconfig-2200-20261207    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261207    gcc-15.3.0 cocci
arm64                randconfig-r2104-20261207    clang-20   cocci
arm64                randconfig-r2104-20261207    gcc-8.5.0  cocci
arm64                randconfig-r2106-20261207    gcc-15.3.0 cocci
arm64                randconfig-r2109-20261207    clang-24   cocci
arm64                randconfig-r2110-20261207    gcc-8.5.0  cocci
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261207    gcc-10.5.0
csky                  randconfig-1001-20261207    gcc-10.5.0
csky                  randconfig-2000-20261207    clang-17
csky                  randconfig-2001-20261207    clang-17
csky                  randconfig-2002-20261207    gcc-8.5.0
csky                  randconfig-2003-20261207    gcc-8.5.0
csky                  randconfig-2200-20261207    gcc-14.4.0 smatch
csky                 randconfig-r2100-20261207    gcc-13.5.0 cocci
csky                 randconfig-r2104-20261207    gcc-13.5.0 cocci
csky                 randconfig-r2107-20261207    gcc-11.5.0 cocci
csky                 randconfig-r2109-20261207    clang-24   cocci
csky                 randconfig-r2109-20261207    gcc-15.3.0 cocci
csky                 randconfig-r2111-20261207    clang-24   cocci
csky                 randconfig-r2301-20261207    gcc-14     sparse
csky                 randconfig-r2305-20261207    clang-19   sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261207    clang-17
hexagon               randconfig-2001-20261207    clang-17
hexagon               randconfig-2002-20261207    gcc-8.5.0
hexagon               randconfig-2003-20261207    gcc-8.5.0
hexagon               randconfig-2200-20261207    clang-17   smatch
hexagon              randconfig-r2100-20261207    gcc-15.3.0 cocci
hexagon              randconfig-r2103-20261207    gcc-13.5.0 cocci
hexagon              randconfig-r2108-20261207    gcc-16.2.0 cocci
hexagon              randconfig-r2304-20261207    clang-21   sparse
hexagon              randconfig-r2310-20261207    clang-17   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261207    gcc-14
i386                  randconfig-2000-20261207    gcc-14
i386                  randconfig-2001-20261207    gcc-14
i386                  randconfig-2002-20261207    gcc-14
i386                  randconfig-2003-20261207    gcc-14
i386                  randconfig-2004-20261207    gcc-14
i386                  randconfig-2005-20261207    gcc-14
i386                  randconfig-2006-20261207    gcc-14
i386                  randconfig-2007-20261207    gcc-14
i386                  randconfig-2008-20261207    gcc-14
i386                  randconfig-2009-20261207    gcc-14
i386                  randconfig-2010-20261207    gcc-14
i386                  randconfig-2011-20261207    gcc-14
i386                  randconfig-2012-20261207    gcc-14
i386                  randconfig-2100-20261207    clang-22   cocci
i386                  randconfig-2101-20261207    clang-22   cocci
i386                  randconfig-2102-20261207    clang-22   cocci
i386                  randconfig-2103-20261207    clang-22   cocci
i386                  randconfig-2104-20261207    clang-22   cocci
i386                  randconfig-2105-20261207    clang-22   cocci
i386                  randconfig-2200-20261207    clang-22   smatch
i386                  randconfig-2300-20261207    clang-22   sparse
i386                  randconfig-2301-20261207    clang-22   sparse
i386                  randconfig-2302-20261207    clang-22   sparse
i386                 randconfig-r2100-20261207    gcc-16.2.0 cocci
i386                 randconfig-r2104-20261207    gcc-16.2.0 cocci
i386                 randconfig-r2106-20261207    gcc-16.2.0 cocci
i386                 randconfig-r2107-20261207    clang-24   cocci
i386                 randconfig-r2107-20261207    gcc-15.3.0 cocci
i386                 randconfig-r2109-20261207    clang-22   cocci
i386                 randconfig-r2311-20261207    gcc-11.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261207    gcc-16.2.0
loongarch             randconfig-2001-20261207    gcc-16.2.0
loongarch             randconfig-2002-20261207    gcc-8.5.0
loongarch             randconfig-2003-20261207    gcc-8.5.0
loongarch             randconfig-2200-20261207    clang-24   smatch
loongarch            randconfig-r2100-20261207    clang-20   cocci
loongarch            randconfig-r2101-20261207    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261207    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261207    gcc-8.5.0  cocci
loongarch            randconfig-r2107-20261207    gcc-16.2.0 cocci
loongarch            randconfig-r2108-20261207    clang-24   cocci
loongarch            randconfig-r2300-20261207    gcc-14     sparse
loongarch            randconfig-r2302-20261207    gcc-14     sparse
loongarch            randconfig-r2310-20261207    gcc-8.5.0  sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261207    gcc-10.5.0
m68k                  randconfig-2001-20261207    gcc-10.5.0
m68k                  randconfig-2200-20261207    gcc-11.5.0 smatch
m68k                 randconfig-r2102-20261207    clang-20   cocci
m68k                 randconfig-r2103-20261207    gcc-16.2.0 cocci
m68k                 randconfig-r2104-20261207    clang-22   cocci
m68k                 randconfig-r2111-20261207    gcc-14     cocci
m68k                 randconfig-r2111-20261207    gcc-8.5.0  cocci
m68k                 randconfig-r2306-20261207    gcc-8.5.0  sparse
m68k                 randconfig-r2309-20261207    gcc-8.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261207    gcc-10.5.0
microblaze            randconfig-2001-20261207    gcc-10.5.0
microblaze            randconfig-2200-20261207    gcc-14.4.0 smatch
microblaze           randconfig-r2101-20261207    gcc-8.5.0  cocci
microblaze           randconfig-r2106-20261207    clang-22   cocci
microblaze           randconfig-r2106-20261207    gcc-14     cocci
microblaze           randconfig-r2106-20261207    gcc-8.5.0  cocci
microblaze           randconfig-r2109-20261207    gcc-8.5.0  cocci
microblaze           randconfig-r2110-20261207    gcc-8.5.0  cocci
microblaze           randconfig-r2300-20261207    clang-24   sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261207    gcc-16.2.0
mips                  randconfig-2001-20261207    gcc-16.2.0
mips                  randconfig-2002-20261207    gcc-16.2.0
mips                  randconfig-2200-20261207    gcc-8.5.0  smatch
mips                 randconfig-r2102-20261207    gcc-16.2.0 cocci
mips                 randconfig-r2103-20261207    gcc-16.2.0 cocci
mips                 randconfig-r2104-20261207    gcc-15.3.0 cocci
mips                 randconfig-r2105-20261207    gcc-16.2.0 cocci
mips                 randconfig-r2108-20261207    gcc-15.3.0 cocci
mips                 randconfig-r2301-20261207    clang-21   sparse
mips                 randconfig-r2309-20261207    gcc-8.5.0  sparse
mips                 randconfig-r2311-20261207    gcc-8.5.0  sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261207    gcc-16.2.0
nios2                 randconfig-2001-20261207    gcc-16.2.0
nios2                 randconfig-2002-20261207    gcc-8.5.0
nios2                 randconfig-2003-20261207    gcc-8.5.0
nios2                 randconfig-2200-20261207    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261207    gcc-13.5.0 cocci
nios2                randconfig-r2101-20261207    gcc-15.3.0 cocci
nios2                randconfig-r2107-20261207    clang-22   cocci
nios2                randconfig-r2107-20261207    gcc-14.4.0 cocci
nios2                randconfig-r2110-20261207    gcc-11.5.0 cocci
nios2                randconfig-r2110-20261207    gcc-16.2.0 cocci
nios2                randconfig-r2303-20261207    gcc-14     sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261207    gcc-16.2.0
openrisc              randconfig-2001-20261207    gcc-16.2.0
openrisc              randconfig-2002-20261207    gcc-16.2.0
openrisc              randconfig-2200-20261207    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261207    gcc-16.2.0 cocci
openrisc             randconfig-r2102-20261207    gcc-8.5.0  cocci
openrisc             randconfig-r2103-20261207    clang-22   cocci
openrisc             randconfig-r2103-20261207    gcc-8.5.0  cocci
openrisc             randconfig-r2104-20261207    gcc-16.2.0 cocci
openrisc             randconfig-r2110-20261207    gcc-8.5.0  cocci
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261207    gcc-16.2.0
parisc                randconfig-2001-20261207    gcc-16.2.0
parisc                randconfig-2002-20261207    gcc-14.4.0
parisc                randconfig-2003-20261207    gcc-14.4.0
parisc                randconfig-2200-20261207    gcc-16.2.0 smatch
parisc               randconfig-r2100-20261207    gcc-15.3.0 cocci
parisc               randconfig-r2109-20261207    gcc-11.5.0 cocci
parisc               randconfig-r2306-20261207    gcc-8.5.0  sparse
parisc               randconfig-r2307-20261207    gcc-16.2.0 sparse
parisc64                             defconfig    clang-24
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       chrp32_defconfig    gcc-16.2.0
powerpc                       ep88xc_defconfig    gcc-16.2.0
powerpc                   iss476-smp_defconfig    gcc-16.2.0
powerpc                  mpc836x_rdk_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261207    gcc-8.5.0
powerpc               randconfig-2001-20261207    gcc-8.5.0
powerpc               randconfig-2002-20261207    gcc-8.5.0
powerpc               randconfig-2003-20261207    gcc-14.4.0
powerpc               randconfig-2004-20261207    gcc-14.4.0
powerpc               randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc              randconfig-r2101-20261207    clang-20   cocci
powerpc              randconfig-r2108-20261207    clang-22   cocci
powerpc              randconfig-r2110-20261207    gcc-14     cocci
powerpc              randconfig-r2111-20261207    gcc-11.5.0 cocci
powerpc              randconfig-r2307-20261207    gcc-8.5.0  sparse
powerpc              randconfig-r2308-20261207    gcc-8.5.0  sparse
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc                          wii_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261207    gcc-8.5.0
powerpc64             randconfig-2001-20261207    gcc-8.5.0
powerpc64             randconfig-2002-20261207    gcc-8.5.0
powerpc64             randconfig-2003-20261207    gcc-14.4.0
powerpc64             randconfig-2004-20261207    gcc-14.4.0
powerpc64             randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64            randconfig-r2101-20261207    gcc-15.3.0 cocci
powerpc64            randconfig-r2102-20261207    gcc-13.5.0 cocci
powerpc64            randconfig-r2105-20261207    gcc-15.3.0 cocci
powerpc64            randconfig-r2110-20261207    clang-24   cocci
powerpc64            randconfig-r2111-20261207    clang-24   cocci
powerpc64            randconfig-r2300-20261207    clang-19   sparse
powerpc64            randconfig-r2310-20261207    gcc-11.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261207    gcc-13.5.0
riscv                 randconfig-1001-20261207    gcc-13.5.0
riscv                 randconfig-2000-20261207    gcc-13.5.0
riscv                 randconfig-2001-20261207    gcc-13.5.0
riscv                 randconfig-2002-20261207    gcc-13.5.0
riscv                 randconfig-2003-20261207    gcc-13.5.0
riscv                 randconfig-2004-20261207    gcc-13.5.0
riscv                 randconfig-2005-20261207    gcc-13.5.0
riscv                 randconfig-2006-20261207    gcc-16.2.0
riscv                 randconfig-2007-20261207    gcc-16.2.0
riscv                 randconfig-2200-20261207    gcc-8.5.0  smatch
riscv                randconfig-r2102-20261207    gcc-16.2.0 cocci
riscv                randconfig-r2107-20261207    gcc-16.2.0 cocci
riscv                randconfig-r2110-20261207    gcc-14.4.0 cocci
riscv                randconfig-r2304-20261207    clang-19   sparse
riscv                         rzfive_defconfig    gcc-16.2.0
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261207    gcc-13.5.0
s390                  randconfig-1001-20261207    gcc-13.5.0
s390                  randconfig-2000-20261207    gcc-8.5.0
s390                  randconfig-2001-20261207    gcc-8.5.0
s390                  randconfig-2002-20261207    gcc-8.5.0
s390                  randconfig-2003-20261207    gcc-8.5.0
s390                  randconfig-2004-20261207    gcc-8.5.0
s390                  randconfig-2005-20261207    gcc-8.5.0
s390                  randconfig-2006-20261207    gcc-16.2.0
s390                  randconfig-2007-20261207    gcc-16.2.0
s390                  randconfig-2200-20261207    gcc-11.5.0 smatch
s390                 randconfig-r2100-20261207    gcc-8.5.0  cocci
s390                 randconfig-r2106-20261207    gcc-14.4.0 cocci
s390                 randconfig-r2108-20261207    clang-24   cocci
s390                 randconfig-r2108-20261207    gcc-11.5.0 cocci
s390                 randconfig-r2108-20261207    gcc-14     cocci
s390                 randconfig-r2305-20261207    clang-21   sparse
s390                 randconfig-r2307-20261207    clang-17   sparse
s390                 randconfig-r2308-20261207    gcc-11.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                  kfr2r09-romimage_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261207    gcc-13.5.0
sh                    randconfig-1001-20261207    gcc-13.5.0
sh                    randconfig-2000-20261207    gcc-16.2.0
sh                    randconfig-2001-20261207    gcc-16.2.0
sh                    randconfig-2002-20261207    gcc-16.2.0
sh                    randconfig-2003-20261207    gcc-16.2.0
sh                    randconfig-2004-20261207    gcc-16.2.0
sh                    randconfig-2005-20261207    gcc-16.2.0
sh                    randconfig-2006-20261207    gcc-16.2.0
sh                    randconfig-2007-20261207    gcc-16.2.0
sh                    randconfig-2200-20261207    gcc-10.5.0 smatch
sh                   randconfig-r2100-20261207    clang-17   cocci
sh                   randconfig-r2100-20261207    clang-22   cocci
sh                   randconfig-r2100-20261207    gcc-8.5.0  cocci
sh                   randconfig-r2103-20261207    gcc-16.2.0 cocci
sh                   randconfig-r2104-20261207    gcc-8.5.0  cocci
sh                   randconfig-r2108-20261207    gcc-14.4.0 cocci
sh                   randconfig-r2111-20261207    clang-22   cocci
sh                   randconfig-r2111-20261207    gcc-14.4.0 cocci
sh                   randconfig-r2111-20261207    gcc-15.3.0 cocci
sh                   randconfig-r2302-20261207    clang-19   sparse
sh                   randconfig-r2305-20261207    gcc-14     sparse
sh                   randconfig-r2308-20261207    clang-17   sparse
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc                 randconfig-2000-20261207    gcc-14
sparc                 randconfig-2001-20261207    gcc-14
sparc                 randconfig-2002-20261207    gcc-16.2.0
sparc                 randconfig-2003-20261207    gcc-16.2.0
sparc                 randconfig-2200-20261207    gcc-14.4.0 smatch
sparc                randconfig-r2102-20261207    gcc-15.3.0 cocci
sparc                randconfig-r2102-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2103-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2105-20261207    gcc-13.5.0 cocci
sparc                randconfig-r2105-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2106-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2108-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2110-20261207    clang-24   cocci
sparc                randconfig-r2110-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2111-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2310-20261207    gcc-16.2.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261207    clang-17
sparc64               randconfig-2000-20261207    gcc-14
sparc64               randconfig-2001-20261207    gcc-14
sparc64               randconfig-2002-20261207    gcc-16.2.0
sparc64               randconfig-2003-20261207    gcc-16.2.0
sparc64               randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64              randconfig-r2101-20261207    gcc-8.5.0  cocci
sparc64              randconfig-r2102-20261207    clang-17   cocci
sparc64              randconfig-r2103-20261207    clang-20   cocci
sparc64              randconfig-r2105-20261207    gcc-15.3.0 cocci
sparc64              randconfig-r2106-20261207    clang-24   cocci
sparc64              randconfig-r2107-20261207    clang-24   cocci
sparc64              randconfig-r2107-20261207    gcc-8.5.0  cocci
sparc64              randconfig-r2110-20261207    gcc-15.3.0 cocci
sparc64              randconfig-r2301-20261207    clang-24   sparse
sparc64              randconfig-r2305-20261207    clang-24   sparse
sparc64              randconfig-r2311-20261207    clang-17   sparse
um                                alldefconfig    gcc-16.2.0
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261207    clang-17
um                    randconfig-2000-20261207    gcc-14
um                    randconfig-2001-20261207    gcc-14
um                    randconfig-2002-20261207    gcc-16.2.0
um                    randconfig-2003-20261207    gcc-16.2.0
um                    randconfig-2200-20261207    clang-24   smatch
um                   randconfig-r2100-20261207    gcc-16.2.0 cocci
um                   randconfig-r2101-20261207    gcc-16.2.0 cocci
um                   randconfig-r2103-20261207    clang-17   cocci
um                   randconfig-r2103-20261207    gcc-15.3.0 cocci
um                   randconfig-r2109-20261207    gcc-16.2.0 cocci
um                   randconfig-r2111-20261207    gcc-8.5.0  cocci
um                   randconfig-r2304-20261207    gcc-14     sparse
um                   randconfig-r2309-20261207    clang-17   sparse
um                   randconfig-r2311-20261207    gcc-8.5.0  sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261207    clang-22
x86_64      buildonly-randconfig-1000-20261208    gcc-14
x86_64      buildonly-randconfig-1001-20261207    clang-22
x86_64      buildonly-randconfig-1001-20261208    gcc-14
x86_64      buildonly-randconfig-1002-20261207    clang-22
x86_64      buildonly-randconfig-1002-20261208    gcc-14
x86_64      buildonly-randconfig-1003-20261207    clang-22
x86_64      buildonly-randconfig-1003-20261208    gcc-14
x86_64      buildonly-randconfig-1004-20261207    clang-22
x86_64      buildonly-randconfig-1004-20261208    gcc-14
x86_64      buildonly-randconfig-1005-20261207    clang-22
x86_64      buildonly-randconfig-1005-20261208    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261207    gcc-14
x86_64                randconfig-2001-20261207    gcc-14
x86_64                randconfig-2002-20261207    gcc-14
x86_64                randconfig-2003-20261207    gcc-14
x86_64                randconfig-2004-20261207    gcc-14
x86_64                randconfig-2005-20261207    gcc-14
x86_64                randconfig-2006-20261207    gcc-12
x86_64                randconfig-2007-20261207    gcc-12
x86_64                randconfig-2008-20261207    gcc-12
x86_64                randconfig-2009-20261207    gcc-12
x86_64                randconfig-2010-20261207    gcc-12
x86_64                randconfig-2011-20261207    gcc-12
x86_64                randconfig-2100-20261207    gcc-13     cocci
x86_64                randconfig-2101-20261207    gcc-13     cocci
x86_64                randconfig-2102-20261207    gcc-13     cocci
x86_64                randconfig-2103-20261207    gcc-13     cocci
x86_64                randconfig-2104-20261207    gcc-13     cocci
x86_64                randconfig-2105-20261207    gcc-13     cocci
x86_64                randconfig-2200-20261207    gcc-14     smatch
x86_64                randconfig-2300-20261207    clang-22   sparse
x86_64                randconfig-2301-20261207    clang-22   sparse
x86_64                randconfig-2302-20261207    clang-22   sparse
x86_64               randconfig-r2102-20261207    clang-22   cocci
x86_64               randconfig-r2105-20261207    gcc-8.5.0  cocci
x86_64               randconfig-r2106-20261207    gcc-8.5.0  cocci
x86_64               randconfig-r2107-20261207    gcc-14     cocci
x86_64               randconfig-r2109-20261207    gcc-16.2.0 cocci
x86_64               randconfig-r2110-20261207    clang-22   cocci
x86_64               randconfig-r2111-20261207    gcc-16.2.0 cocci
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
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261207    clang-17
xtensa                randconfig-2000-20261207    clang-17
xtensa                randconfig-2001-20261207    clang-17
xtensa                randconfig-2002-20261207    gcc-16.2.0
xtensa                randconfig-2003-20261207    gcc-16.2.0
xtensa                randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa               randconfig-r2101-20261207    gcc-16.2.0 cocci
xtensa               randconfig-r2108-20261207    gcc-16.2.0 cocci
xtensa               randconfig-r2108-20261207    gcc-8.5.0  cocci
xtensa               randconfig-r2307-20261207    gcc-11.5.0 sparse
xtensa               randconfig-r2307-20261207    gcc-8.5.0  sparse
xtensa               randconfig-r2311-20261207    gcc-16.2.0 sparse
xtensa                     xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

