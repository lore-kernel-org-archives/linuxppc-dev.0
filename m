Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2062606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 00:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V55k5/hb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnh2J0TMmz3bjc;
	Mon, 14 Dec 2026 11:31:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797208311;
	cv=none; b=BVx5AiDtLoNdduD80LlgeJoOm9hNfIui4ytOKTXO4oCoaTo5b9+4JtUkJ1FUgTn2TB56M3gkz1aHCRDJzgXUPO4o6qlLW/pcjrj71zGMqgBwRKWPOPlWdRm8DiHCbOwqjHiohmNC1quIiqGrknbEpiw7LQVT5lMdTDPGv3CfGKGCXCUcrrfyg86vJgbAldjtV3iWjdGXxM6FgT+Oqsn2NXzo9HTO0t7IyTEboqOcQYRZEYNV0a3sxOPN/jxFUoezI/drdnK0R4IeKR2ifcP9NhEPQklRmJFNNJV69RdiOruRmSRXdVevmsJ+VLT3d911nidyiXLzkgL7ITjEAyxbyA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797208311; c=relaxed/relaxed;
	bh=sQwB0xdcewpmK5neIpmWs7x3PoUGsmfzAMa38T22C/g=;
	h=Date:From:To:Cc:Subject:Message-ID; b=Zt/ENZZqWm7mlhXSFO6SYfHwuqgAKwXELkDkOh+WbDDH/MgPlASuc0fx+VaulxoIFdzcx5D27GkpihrW3SKbwhuWD4q93SDMxyyS9/k0BT8fTkD4i53dtc7OaB0Pb/1EuN9/pb0Cjy9zT+vzZAH4xEPswYFKz8qw0EOMcEfS8sKJiMbIRKb+2ZAFGkeR0WDehGFGsqWH1l2C+k2obnzNQ4Pr3ReRJL/WGxtJOdy6vesP4+QeTftbKeMGOkZiJo+YWPYTy9HLLOIrm1EYTHW/B+kGjr7Ws/agWzTb350ITZYmOg+cNBYmm3Po5tOCS2GA8SQWQNUW8BWhd4HKALxc4g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V55k5/hb; dkim-atps=neutral; spf=pass (client-ip=192.198.163.19; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V55k5/hb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.19; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnh2D1HQYz2ySS
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 11:31:45 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797208308; x=1828744308;
  h=date:from:to:cc:subject:message-id;
  bh=sQwB0xdcewpmK5neIpmWs7x3PoUGsmfzAMa38T22C/g=;
  b=V55k5/hbT7y6eP9NuxEmgfHhCgrzyb0OS6PAPIPDINGP5X2BaW/T1LrA
   IxjqPjxM87UL1++oz6Iyv9ju/mR3twjzIJtQDfq7z1jYDc9BIn8nYRtoB
   7hSMTJrEAsulthMkIcEM6s0yhYc5QmE75M1Ezk9n6pQGXwc2DgyDTMxHU
   1OL+Hj+8Qh6tsbGCvMRCpEQCxPnd8VZfEkH4ZSuU3yU5iWcQPmGkTorfW
   lEWAGFfqUt9DZW+gL85Ej0yDH9RpfRGgwj/UwhJkNKB0WVRPl9uXsiN25
   lJ6J1B2n3zenFC2BUQvHzBp4SnS/RC9C00sqAZqb/3uSnFPV0PGXUXeTw
   Q==;
X-CSE-ConnectionGUID: xnOysPkAQHWi/42nbjkoCw==
X-CSE-MsgGUID: 1ZcIDQrIRrKvzq2L4cCVUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6244486"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6244486"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 16:31:42 -0800
X-CSE-ConnectionGUID: icvqpB0ARTu4UQOGoOdwxw==
X-CSE-MsgGUID: dNKsoq4RSIWbZTjTOy5Bpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16425091"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 13 Dec 2026 16:31:41 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xctyc-00000000FhO-11FD;
	Mon, 14 Dec 2026 00:31:38 +0000
Date: Mon, 14 Dec 2026 08:31:34 +0800
From: kernel test robot <lkp@intel.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: [powerpc:next-test] BUILD SUCCESS WITH UNVERIFIED WARNING
 315f9a1cfc2b526fd48209ca7d1bea4cdc8e2398
Message-ID: <20261214083134.dl0dwr29-lkp@intel.com>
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
branch HEAD: 315f9a1cfc2b526fd48209ca7d1bea4cdc8e2398  powerpc: remove unused audit_32.h header

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261213000227.Z2aYPqkQ-lkp@intel.com

    arch/powerpc/boot/dts/mvme5100.dtb: isa (isa): Unevaluated properties are not allowed ('#address-cells', '#size-cells', 'device_type', 'interrupt-controller@20', 'interrupt-parent', 'ranges' were unexpected)

Warning ids grouped by kconfigs:

recent_errors
`-- powerpc-allnoconfig
    `-- arch-powerpc-boot-dts-mvme5100.dtb:isa-(isa):Unevaluated-properties-are-not-allowed-(-address-cells-size-cells-device_type-interrupt-controller-interrupt-parent-ranges-were-unexpected)

elapsed time: 1545m

configs tested: 530
configs skipped: 4

tested configs:
alpha                    alldefconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2000-20261213    gcc-15.3.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha        randconfig-2200-20261213    gcc-15.3.0 smatch
alpha       randconfig-r2102-20261212    gcc-13.5.0 cocci
alpha       randconfig-r2302-20261212    gcc-15.3.0 sparse
alpha       randconfig-r2303-20261212    gcc-9.5.0  sparse
alpha       randconfig-r2306-20261212    clang-17   sparse
alpha       randconfig-r2309-20261212    gcc-9.5.0  sparse
arc                  axs103_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc             nsimosci_hs_defconfig    gcc-16.2.0
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2006-20261212    gcc-8.5.0
arc          randconfig-2006-20261213    clang-24
arc          randconfig-2007-20261212    gcc-8.5.0
arc          randconfig-2007-20261213    clang-24
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc         randconfig-r2100-20261212    gcc-13.5.0 cocci
arc         randconfig-r2104-20261212    gcc-9.5.0  cocci
arc         randconfig-r2107-20261212    gcc-13.5.0 cocci
arc         randconfig-r2109-20261212    gcc-10.5.0 cocci
arc         randconfig-r2109-20261212    gcc-15.3.0 cocci
arc         randconfig-r2111-20261212    gcc-13.5.0 cocci
arc         randconfig-r2300-20261212    gcc-9.5.0  sparse
arc         randconfig-r2301-20261212    gcc-11.5.0 sparse
arc         randconfig-r2302-20261212    gcc-11.5.0 sparse
arc         randconfig-r2302-20261212    gcc-9.5.0  sparse
arc         randconfig-r2309-20261212    clang-17   sparse
arc         randconfig-r2311-20261213    gcc-13.5.0 sparse
arm               aspeed_g5_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm              footbridge_defconfig    gcc-16.2.0
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                   imxrt_defconfig    gcc-16.2.0
arm                  ixp4xx_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    gcc-16.2.0
arm                multi_v5_defconfig    gcc-16.2.0
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm                 orion5x_defconfig    gcc-16.2.0
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2000-20261213    gcc-12.5.0
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2001-20261213    gcc-12.5.0
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2002-20261213    gcc-12.5.0
arm          randconfig-2003-20261212    gcc-8.5.0
arm          randconfig-2003-20261213    clang-24
arm          randconfig-2004-20261212    gcc-8.5.0
arm          randconfig-2004-20261213    clang-24
arm          randconfig-2005-20261212    gcc-8.5.0
arm          randconfig-2005-20261213    clang-24
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2006-20261213    clang-24
arm          randconfig-2200-20261212    clang-24   smatch
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm         randconfig-r2105-20261212    gcc-9.5.0  cocci
arm         randconfig-r2305-20261212    gcc-15.3.0 sparse
arm         randconfig-r2306-20261212    clang-17   sparse
arm         randconfig-r2308-20261212    clang-17   sparse
arm                   sama5_defconfig    gcc-16.2.0
arm                shmobile_defconfig    gcc-16.2.0
arm                   spitz_defconfig    gcc-16.2.0
arm                vexpress_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2000-20261213    gcc-12.5.0
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2001-20261213    gcc-12.5.0
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2002-20261213    gcc-12.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2003-20261213    gcc-11.5.0
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2004-20261213    gcc-11.5.0
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2005-20261213    gcc-11.5.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2006-20261213    gcc-11.5.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64       randconfig-r2100-20261212    gcc-9.5.0  cocci
arm64       randconfig-r2101-20261212    clang-22   cocci
arm64       randconfig-r2102-20261212    clang-22   cocci
arm64       randconfig-r2102-20261212    gcc-14     cocci
arm64       randconfig-r2304-20261212    gcc-9.5.0  sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2001-20261213    gcc-13.5.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2002-20261213    gcc-11.5.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2003-20261213    gcc-11.5.0
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2104-20261213    gcc-13     cocci
csky        randconfig-r2106-20261212    clang-23   cocci
csky        randconfig-r2109-20261213    gcc-11.5.0 cocci
csky        randconfig-r2302-20261212    gcc-14     sparse
csky        randconfig-r2304-20261212    gcc-11.5.0 sparse
csky        randconfig-r2307-20261212    gcc-15.3.0 sparse
csky        randconfig-r2310-20261213    gcc-13.5.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2000-20261213    gcc-13.5.0
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261213    gcc-13.5.0
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2003-20261213    clang-17
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon      randconfig-2200-20261213    clang-24   smatch
hexagon     randconfig-r2102-20261212    clang-23   cocci
hexagon     randconfig-r2107-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2110-20261212    clang-23   cocci
hexagon     randconfig-r2110-20261212    gcc-8.5.0  cocci
hexagon     randconfig-r2111-20261212    clang-23   cocci
hexagon     randconfig-r2301-20261212    gcc-15.3.0 sparse
hexagon     randconfig-r2303-20261212    gcc-10.5.0 sparse
hexagon     randconfig-r2311-20261212    clang-17   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261212    clang-23
i386         randconfig-2001-20261212    clang-23
i386         randconfig-2002-20261212    clang-23
i386         randconfig-2003-20261212    clang-23
i386         randconfig-2004-20261212    clang-23
i386         randconfig-2005-20261212    clang-23
i386         randconfig-2006-20261212    clang-23
i386         randconfig-2007-20261212    clang-23
i386         randconfig-2008-20261212    clang-23
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2012-20261212    clang-23
i386         randconfig-2100-20261212    clang-23   cocci
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2103-20261212    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2104-20261212    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2300-20261212    clang-23   sparse
i386         randconfig-2301-20261212    clang-23   sparse
i386         randconfig-2302-20261212    clang-23   sparse
i386        randconfig-r2103-20261212    clang-23   cocci
i386        randconfig-r2103-20261213    gcc-13     cocci
i386        randconfig-r2106-20261212    gcc-10.5.0 cocci
i386        randconfig-r2308-20261212    gcc-11.5.0 sparse
loongarch                   defconfig    clang-22
loongarch        loongson32_defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2000-20261213    gcc-11.5.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261213    gcc-11.5.0
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2002-20261213    clang-17
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2003-20261213    clang-17
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch    randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch   randconfig-r2103-20261212    gcc-16.2.0 cocci
loongarch   randconfig-r2106-20261212    gcc-13.5.0 cocci
loongarch   randconfig-r2109-20261212    gcc-8.5.0  cocci
loongarch   randconfig-r2110-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2302-20261212    gcc-9.5.0  sparse
loongarch   randconfig-r2305-20261212    gcc-10.5.0 sparse
m68k                        defconfig    clang-22
m68k               m5235evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k                    q40_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2000-20261213    gcc-15.3.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2001-20261213    gcc-15.3.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2104-20261212    gcc-13.5.0 cocci
m68k        randconfig-r2107-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2108-20261212    clang-23   cocci
m68k        randconfig-r2108-20261212    gcc-13.5.0 cocci
m68k        randconfig-r2108-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2110-20261212    gcc-13.5.0 cocci
m68k        randconfig-r2111-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261213    gcc-11.5.0 cocci
m68k        randconfig-r2301-20261212    gcc-14     sparse
m68k        randconfig-r2307-20261212    clang-17   sparse
m68k        randconfig-r2308-20261212    clang-17   sparse
m68k        randconfig-r2309-20261213    gcc-13.5.0 sparse
m68k        randconfig-r2310-20261212    clang-17   sparse
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2000-20261213    gcc-15.3.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze  randconfig-r2107-20261212    gcc-10.5.0 cocci
microblaze  randconfig-r2109-20261212    gcc-13.5.0 cocci
microblaze  randconfig-r2304-20261212    gcc-10.5.0 sparse
microblaze  randconfig-r2307-20261212    clang-17   sparse
mips        econet_en751221_defconfig    gcc-16.2.0
mips                   ip30_defconfig    gcc-16.2.0
mips              loongson1_defconfig    gcc-16.2.0
mips             loongson2k_defconfig    gcc-16.2.0
mips                  malta_defconfig    gcc-16.2.0
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips         randconfig-2000-20261212    clang-24
mips         randconfig-2000-20261213    clang-24
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2001-20261213    clang-24
mips         randconfig-2002-20261212    clang-24
mips         randconfig-2002-20261213    clang-24
mips         randconfig-2200-20261212    clang-19   smatch
mips         randconfig-2200-20261214    clang-24   smatch
mips        randconfig-r2104-20261212    gcc-14     cocci
mips        randconfig-r2105-20261212    gcc-14     cocci
mips        randconfig-r2108-20261212    gcc-10.5.0 cocci
mips        randconfig-r2111-20261212    gcc-10.5.0 cocci
mips        randconfig-r2309-20261212    gcc-11.5.0 sparse
mips        randconfig-r2310-20261212    clang-17   sparse
mips        randconfig-r2311-20261212    gcc-11.5.0 sparse
mips        randconfig-r2311-20261212    gcc-9.5.0  sparse
mips                   rs90_defconfig    gcc-16.2.0
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2000-20261213    gcc-11.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2001-20261213    gcc-11.5.0
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2002-20261213    clang-17
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2003-20261213    clang-17
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2111-20261212    gcc-15.3.0 cocci
nios2       randconfig-r2304-20261212    gcc-15.3.0 sparse
nios2       randconfig-r2305-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2306-20261212    gcc-11.5.0 sparse
nios2       randconfig-r2308-20261212    clang-17   sparse
nios2       randconfig-r2309-20261212    gcc-15.3.0 sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    clang-24
openrisc     randconfig-2000-20261213    clang-24
openrisc     randconfig-2001-20261212    clang-24
openrisc     randconfig-2001-20261213    clang-24
openrisc     randconfig-2002-20261212    clang-24
openrisc     randconfig-2002-20261213    clang-24
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc    randconfig-r2101-20261212    gcc-13.5.0 cocci
openrisc    randconfig-r2101-20261212    gcc-9.5.0  cocci
openrisc    randconfig-r2102-20261213    gcc-13     cocci
openrisc    randconfig-r2103-20261212    gcc-9.5.0  cocci
openrisc    randconfig-r2104-20261212    clang-22   cocci
openrisc    randconfig-r2105-20261213    gcc-13     cocci
openrisc    randconfig-r2301-20261212    gcc-10.5.0 sparse
openrisc    randconfig-r2303-20261212    gcc-11.5.0 sparse
openrisc    randconfig-r2310-20261212    clang-17   sparse
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2000-20261213    gcc-11.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2001-20261213    gcc-11.5.0
parisc       randconfig-2002-20261212    clang-20
parisc       randconfig-2002-20261213    gcc-16.2.0
parisc       randconfig-2003-20261212    clang-20
parisc       randconfig-2003-20261213    gcc-16.2.0
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2101-20261213    gcc-13     cocci
parisc      randconfig-r2102-20261212    gcc-16.2.0 cocci
parisc      randconfig-r2103-20261212    gcc-13.5.0 cocci
parisc      randconfig-r2305-20261212    gcc-14     sparse
parisc      randconfig-r2308-20261212    gcc-15.3.0 sparse
parisc      randconfig-r2310-20261212    gcc-11.5.0 sparse
parisc64                    defconfig    clang-22
powerpc            adder875_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc                fsp2_defconfig    gcc-16.2.0
powerpc            gamecube_defconfig    gcc-16.2.0
powerpc         linkstation_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    gcc-16.2.0
powerpc           motionpro_defconfig    gcc-16.2.0
powerpc             mpc83xx_defconfig    gcc-16.2.0
powerpc              ppc6xx_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2000-20261213    clang-21
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261213    clang-21
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261213    clang-21
powerpc      randconfig-2003-20261212    clang-20
powerpc      randconfig-2003-20261213    gcc-16.2.0
powerpc      randconfig-2004-20261212    clang-20
powerpc      randconfig-2004-20261213    gcc-16.2.0
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc     randconfig-r2100-20261212    clang-22   cocci
powerpc     randconfig-r2301-20261212    gcc-9.5.0  sparse
powerpc     randconfig-r2307-20261212    clang-17   sparse
powerpc     randconfig-r2307-20261212    gcc-9.5.0  sparse
powerpc             redwood_defconfig    gcc-16.2.0
powerpc            sam440ep_defconfig    gcc-16.2.0
powerpc             tqm5200_defconfig    gcc-16.2.0
powerpc             tqm8555_defconfig    gcc-16.2.0
powerpc             tqm8560_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2000-20261213    clang-21
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261213    clang-21
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261213    clang-21
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2003-20261213    gcc-16.2.0
powerpc64    randconfig-2004-20261212    clang-20
powerpc64    randconfig-2004-20261213    gcc-16.2.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64   randconfig-r2100-20261212    gcc-16.2.0 cocci
powerpc64   randconfig-r2105-20261212    gcc-16.2.0 cocci
powerpc64   randconfig-r2307-20261212    gcc-11.5.0 sparse
powerpc64   randconfig-r2308-20261213    gcc-13.5.0 sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2000-20261213    gcc-8.5.0
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2001-20261213    gcc-8.5.0
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2002-20261213    gcc-8.5.0
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2003-20261213    gcc-8.5.0
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2004-20261213    gcc-8.5.0
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2005-20261213    gcc-8.5.0
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv        randconfig-2200-20261213    clang-24   smatch
riscv       randconfig-r2106-20261212    gcc-8.5.0  cocci
riscv       randconfig-r2108-20261213    gcc-11.5.0 cocci
riscv       randconfig-r2303-20261212    gcc-15.3.0 sparse
riscv       randconfig-r2305-20261212    gcc-11.5.0 sparse
riscv       randconfig-r2305-20261212    gcc-9.5.0  sparse
riscv       randconfig-r2310-20261212    gcc-15.3.0 sparse
s390                     alldefconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2200-20261212    clang-17   smatch
s390        randconfig-r2107-20261212    clang-23   cocci
s390        randconfig-r2107-20261212    gcc-15.3.0 cocci
s390        randconfig-r2304-20261212    gcc-14     sparse
s390        randconfig-r2306-20261212    gcc-9.5.0  sparse
s390        randconfig-r2307-20261213    gcc-13.5.0 sparse
s390        randconfig-r2310-20261212    gcc-9.5.0  sparse
sh                          defconfig    gcc-14
sh                dreamcast_defconfig    gcc-16.2.0
sh                       j2_defconfig    gcc-16.2.0
sh                  lboxre2_defconfig    gcc-16.2.0
sh                    migor_defconfig    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2001-20261213    gcc-13.5.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2002-20261213    gcc-13.5.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2003-20261213    gcc-13.5.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2005-20261213    gcc-13.5.0
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2100-20261212    clang-23   cocci
sh          randconfig-r2100-20261213    gcc-13     cocci
sh          randconfig-r2104-20261212    gcc-16.2.0 cocci
sh          randconfig-r2105-20261212    clang-23   cocci
sh          randconfig-r2106-20261213    gcc-11.5.0 cocci
sh          randconfig-r2300-20261212    gcc-11.5.0 sparse
sh          randconfig-r2302-20261212    gcc-10.5.0 sparse
sh          randconfig-r2309-20261212    clang-17   sparse
sh                  rsk7203_defconfig    gcc-16.2.0
sh              rts7751r2d1_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh                   se7780_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh             sh7710voipgw_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2000-20261213    clang-20
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2001-20261213    clang-20
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2002-20261213    gcc-14
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2003-20261213    gcc-14
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc       randconfig-r2100-20261212    gcc-14     cocci
sparc       randconfig-r2311-20261212    gcc-15.3.0 sparse
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2000-20261213    clang-20
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261213    clang-20
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2002-20261213    gcc-14
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2003-20261213    gcc-14
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64     randconfig-r2101-20261212    clang-23   cocci
sparc64     randconfig-r2101-20261212    gcc-16.2.0 cocci
sparc64     randconfig-r2102-20261212    gcc-9.5.0  cocci
sparc64     randconfig-r2110-20261212    gcc-10.5.0 cocci
sparc64     randconfig-r2110-20261213    gcc-11.5.0 cocci
sparc64     randconfig-r2303-20261212    gcc-9.5.0  sparse
sparc64     randconfig-r2304-20261212    gcc-9.5.0  sparse
sparc64     randconfig-r2306-20261213    gcc-13.5.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2000-20261213    clang-20
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2001-20261213    clang-20
um           randconfig-2002-20261212    clang-24
um           randconfig-2002-20261213    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2003-20261213    gcc-14
um           randconfig-2200-20261212    clang-24   smatch
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2103-20261212    clang-22   cocci
um          randconfig-r2103-20261212    gcc-14     cocci
um          randconfig-r2300-20261212    gcc-15.3.0 sparse
um          randconfig-r2309-20261212    clang-17   sparse
um          randconfig-r2311-20261212    clang-17   sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261212    clang-23
x86_64       randconfig-2001-20261212    clang-23
x86_64       randconfig-2002-20261212    clang-23
x86_64       randconfig-2003-20261212    clang-23
x86_64       randconfig-2004-20261212    clang-23
x86_64       randconfig-2005-20261212    clang-23
x86_64       randconfig-2006-20261212    clang-23
x86_64       randconfig-2007-20261212    clang-23
x86_64       randconfig-2008-20261212    clang-23
x86_64       randconfig-2009-20261212    clang-23
x86_64       randconfig-2010-20261212    clang-23
x86_64       randconfig-2011-20261212    clang-23
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2300-20261212    clang-23   sparse
x86_64       randconfig-2301-20261212    clang-23   sparse
x86_64       randconfig-2302-20261212    clang-23   sparse
x86_64      randconfig-r2101-20261212    gcc-14     cocci
x86_64      randconfig-r2104-20261212    clang-23   cocci
x86_64      randconfig-r2105-20261212    clang-22   cocci
x86_64      randconfig-r2108-20261212    gcc-15.3.0 cocci
x86_64      randconfig-r2109-20261212    clang-23   cocci
x86_64      randconfig-r2300-20261212    gcc-10.5.0 sparse
x86_64      randconfig-r2301-20261212    gcc-9.5.0  sparse
x86_64      randconfig-r2303-20261212    gcc-14     sparse
x86_64      randconfig-r2306-20261212    gcc-15.3.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa               common_defconfig    gcc-16.2.0
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2000-20261213    gcc-13.5.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2002-20261213    gcc-14
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2003-20261213    gcc-14
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa      randconfig-r2105-20261212    gcc-13.5.0 cocci
xtensa      randconfig-r2106-20261212    gcc-15.3.0 cocci
xtensa      randconfig-r2300-20261212    gcc-14     sparse
xtensa      randconfig-r2300-20261212    gcc-9.5.0  sparse
xtensa      randconfig-r2306-20261212    clang-17   sparse
xtensa      randconfig-r2308-20261212    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

